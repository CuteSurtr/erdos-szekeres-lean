"""Embed one checked LRAT derivation in uniquely named, clause-aligned Lean modules."""

import hashlib
import mmap
import os
from pathlib import Path
import shutil
import subprocess
import sys


def compress_object(path, expected):
    if sys.platform != "darwin" or path.stat().st_size < 1 << 20:
        return
    candidate = path.with_suffix(".compressed")
    try:
        subprocess.run(["/usr/bin/ditto", "--hfsCompression", path, candidate], check=True, capture_output=True)
        if candidate.stat().st_size == 0 and hasattr(os, "chflags"):
            os.chflags(candidate, 0x20)
        if candidate.stat().st_size != path.stat().st_size:
            raise ValueError("Compressed proof module has a different length")
        with candidate.open("rb") as stream, mmap.mmap(stream.fileno(), 0, access=mmap.ACCESS_READ) as mapped:
            if hashlib.sha256(mapped).hexdigest() != expected:
                raise ValueError("Compressed proof module differs")
        if candidate.stat().st_blocks < path.stat().st_blocks:
            os.replace(candidate, path)
    finally:
        candidate.unlink(missing_ok=True)


def compile_pages(core, folder, name, lean, library, archive):
    central = archive.central
    chunk_size = archive.proof_pages.PAGE_BYTES
    group_size = archive.proof_pages.MODULE_BYTES
    names = []
    chunks = []
    data = bytearray()
    hashes = []
    sources = {}
    objects = {}
    combined = hashlib.sha256()
    amount = 0

    def build():
        nonlocal amount
        module = name + "Part" + str(len(names))
        path = folder / (module + ".lean")
        values = ",\n".join('(include_str "' + chunk.name + '")' for chunk in chunks)
        path.write_text("import Init\nnamespace " + module + "\ndef pages : List String := [\n" +
                        values + "\n]\nend " + module + "\n")
        central.engine.run_lean(lean, library, central.PROJECT, folder, path)
        obj = path.with_suffix(".olean")
        objects[module] = central.sha(obj)
        sources[module] = central.sha(path)
        compress_object(obj, objects[module])
        names.append(module)
        for chunk in chunks:
            chunk.unlink()
        chunks.clear()
        amount = 0

    def flush():
        nonlocal amount
        path = folder / (name + "Page" + str(len(hashes)) + ".txt")
        path.write_bytes(data)
        stored = path.read_bytes()
        if stored != data or not stored.endswith(b"\n"):
            raise ValueError("Historical LRAT page readback failed")
        combined.update(stored)
        hashes.append(hashlib.sha256(stored).hexdigest())
        chunks.append(path)
        amount += len(stored)
        data.clear()
        if amount >= group_size:
            build()

    with core.open("rb") as reader:
        for line in reader:
            if data and len(data) + len(line) > chunk_size:
                flush()
            data.extend(line)
    if data:
        flush()
    if chunks:
        build()
    if not names or combined.hexdigest() != central.sha(core):
        raise ValueError("Reassembled proof pages differ from the accepted LRAT")
    return names, dict(pages=hashes, compiler_inputs=sources, objects=objects,
                       core_sha256=combined.hexdigest(), page_bytes=chunk_size)

