"""Compile complete LRAT lines into small Lean modules and check them in sequence."""
import hashlib
import os
from pathlib import Path
import shutil

HERE = Path(__file__).resolve().parent
AUTO_THRESHOLD = 128 << 20
PAGE_BYTES = 4 << 20
MODULE_BYTES = 16 << 20

def setup(lean, env, work, central):
    expected = {
        "PagedFormula": {"ArchivedResearchCNF.unsat_of_checked_blocks"},
        "ArchivedLRATPages": {"ArchivedLRATPages.check_sound"},
        "ArchivePageSelection": {"ArchivedResearchCNF.unsat_of_direct_pages",
                                 "ArchivedResearchCNF.unsat_of_selected_pages"},
    }
    for name, declarations in expected.items():
        source = work / (name + ".lean")
        shutil.copyfile(HERE / source.name, source)
        assumptions = central.engine.run_lean(lean, env, central.PROJECT, work, source)
        if set(assumptions) != declarations or any(set(v) - central.STANDARD for v in assumptions.values()):
            raise ValueError("Unexpected assumptions in " + name)

def prepare(core, lean, env, central, size=-1):
    if size == 0 or (size == -1 and core.stat().st_size < AUTO_THRESHOLD):
        return None
    if size == -1:
        size = PAGE_BYTES
    if size < 1:
        raise ValueError("Invalid LRAT page length")
    folder = core.parent
    library = dict(env, LEAN_PATH=os.pathsep.join([str(folder), env["LEAN_PATH"]]))
    parts = []
    pages = []
    objects = {}
    generated = {}
    digests = []
    reassembled = hashlib.sha256()
    module_bytes = 0

    def compile_module():
        nonlocal module_bytes
        name = "ArchivedProofText" + str(len(parts))
        src = folder / (name + ".lean")
        values = ",\n".join('(include_str "' + entry.name + '")' for entry in pages)
        src.write_text("import Init\nnamespace " + name + "\ndef pages : List String := [\n" +
                       values + "\n]\nend " + name + "\n")
        central.engine.run_lean(lean, library, central.PROJECT, folder, src)
        generated[name] = central.sha(src)
        objects[name] = central.sha(src.with_suffix(".olean"))
        parts.append(name)
        for entry in pages:
            entry.unlink()
        pages.clear()
        module_bytes = 0

    def add_page(content):
        nonlocal module_bytes
        path = folder / ("ArchivedProofPage" + str(len(digests)) + ".txt")
        path.write_bytes(content)
        verified = path.read_bytes()
        if verified != content:
            raise ValueError("LRAT page readback differs")
        reassembled.update(verified)
        digests.append(hashlib.sha256(verified).hexdigest())
        pages.append(path)
        module_bytes += len(verified)
        if module_bytes >= MODULE_BYTES:
            compile_module()

    buf = bytearray()
    with core.open("rb") as stream:
        for line in stream:
            if buf and len(buf) + len(line) > size:
                add_page(buf)
                buf.clear()
            buf.extend(line)
    if buf:
        add_page(buf)
    if pages:
        compile_module()
    if not parts or reassembled.hexdigest() != central.sha(core):
        raise ValueError("Reassembled pages differ from the selected LRAT")
    names = ["Proof pages.py", "ArchivedLRATPages.lean", "ArchivePageSelection.lean", "PagedFormula.lean"]
    return dict(
        imports="import ArchivePageSelection\n" + "".join("import " + name + "\n" for name in parts),
        definition="private def proofPages : List String := " + " ++ ".join(name + ".pages" for name in parts) + "\n",
        env=library,
        fields=dict(lrat_page_bytes=size, lrat_page_sha256=digests, lrat_module_sources=generated,
                    lrat_module_objects=objects, lrat_paging_sources={name:central.sha(HERE / name) for name in names}),
    )
