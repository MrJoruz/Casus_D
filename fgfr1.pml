import os

# Om te runnen, voer uit in pymol shell:
# run fgfr1.pml

# alles opnieuw laden
reinitialize

# model en beweging inladen
load data/WT/WT-prot.pdb, WT
load_traj data/WT/WT-prot.prot-fit.xtc, WT
load data/MUT/MUT.pdb, MUT
load_traj data/MUT/MUT.xtc, MUT

# align mutant met wildtype
align WT, MUT, target_state=1

# zorgt dat het model op 1 plek blijft bij met de beweging
intra_fit WT
intra_fit MUT

# Color By Secondary Structure
# selectie, helix, sheet, loop.
# util.cbss("all","red","yellow","green")

# Mutatie anders kleuren
select mutatie, resi 68
show sticks, mutatie and not name N+C+O
color green, mutatie and elem C

# Orient
orient mutatie
zoom mutatie, 18

# mapje voor visualisaties maken
os.makedirs("visualisaties", exist_ok=True)

# plaatje (.png) maken
# https://pymolwiki.org/Png
set ray_opaque_background, 0
png visualisaties/fgfr1.png, width=1200, height=1200, dpi=300, ray=1

# filmpje (.mp4) maken
# TODO
