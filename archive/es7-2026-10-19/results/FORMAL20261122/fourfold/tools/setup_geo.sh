#!/bin/bash
# setup_geo.sh: prepare the ES8Geo part of olean/ (once): links to sevenfold's six oleans and a compile of the three
# verbatim ENCBLEAN geo modules (ModelBasic, ArcBridge, ModelOfLabelling); their sources are compared with the
# ENCBLEAN geo files before compiling.
set -e
W=/home/jay/research/data/formalize-20261122/fourfold
. "$W/tools/env.sh"
G=$R/archive/es7-2026-10-19/results/ENCBLEAN/geo/ES8Geo
mkdir -p "$W/olean/ES8Geo"
for m in ModelBasic ArcBridge ModelOfLabelling; do cmp "$W/src/ES8Geo/$m.lean" "$G/$m.lean"; done
for m in Capstone2 Interface KeyOrder Labelling Orbit OrbitConsistency; do
  ln -sf "$SV/olean/ES8Geo/$m.olean" "$W/olean/ES8Geo/$m.olean"
done
"$W/tools/lc.sh" geo ES8Geo.ModelBasic ES8Geo.ArcBridge ES8Geo.ModelOfLabelling
