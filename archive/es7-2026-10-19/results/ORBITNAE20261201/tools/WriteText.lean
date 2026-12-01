import OrbitNAE.Text

/-! Writes the text stored in the compiled module (`OrbitNAE.clauseFile`) to a file, so that its SHA-256 can be checked.
`lean --run WriteText.lean OUT` with the object files on `LEAN_PATH`. -/

def main (args : List String) : IO Unit := IO.FS.writeFile args.head! OrbitNAE.clauseFile
