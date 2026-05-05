#!/usr/bin/env python3
import os

FOLDER = "."

# Order matters: this defines numbering
consonants = [ #al, (air) el, (ee) il, (oh) ol, (oo) ul
    "b","c","d","f","g","h","j","k","l","m",
    "n","p","r","s","t","v","w","y","z"
]
vowels = ["a","e","i","o","u"]

# Build syllables: bal, bel, bil, bol, bul, ..., zul
syllables = []
for c in consonants:
    for v in vowels:
        syllables.append(f"{c}{v}l")

for index, syllable in enumerate(syllables, start=1):
    old_name = f"{str(index).zfill(4)}.wav"   # 0001.wav
    new_name = f"{syllable}.wav"              # bal.wav

    old_path = os.path.join(FOLDER, old_name)
    new_path = os.path.join(FOLDER, new_name)

    # Skip if numbered file doesn't exist
    if not os.path.exists(old_path):
        print(f"SKIP (missing): {old_name}")
        continue

    # Skip if already renamed
    if os.path.exists(new_path):
        print(f"SKIP (exists): {new_name}")
        continue

    os.rename(old_path, new_path)
    print(f"RENAMED: {old_name} → {new_name}")

print("Done.")
