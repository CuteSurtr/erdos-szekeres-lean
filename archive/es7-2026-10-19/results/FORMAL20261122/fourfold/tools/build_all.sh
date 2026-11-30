#!/bin/bash
# build_all.sh: compile the std part (EncB4) and the geometric part (RealCut, CutSound, Main4) in dependency order.
# The ES8Geo modules (Capstone2, Interface, KeyOrder, Labelling, Orbit, OrbitConsistency: links to sevenfold's oleans;
# ModelBasic, ArcBridge, ModelOfLabelling: compiled here from verbatim ENCBLEAN sources) must be built first (once).
set -e
W=/home/jay/research/data/formalize-20261122/fourfold
cd "$W"
tools/lc.sh std EncB4.CutDefs EncB4.OlitSome EncB4.CutData EncB4.CutOk EncB4.CutCompose EncB4.CutSat
tools/lc.sh geo Geo4.RealCut Geo4.CutSound Geo4.Main4
