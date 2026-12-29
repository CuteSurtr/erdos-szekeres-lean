#!/bin/bash
# full.sh I: sha256 of the whole text of leaf I printed by the Lean program
cd /home/jay/research/data/es8-cap53-20261228/lean; build/bin/l16print full $1 2>log/full$1.err | sha256sum > log/full$1.sha
