# Om te runnen, voer uit in pymol shell:
# run WT-script.pml

# Inladen:
load data/WT/WT-prot.pdb, WT
load_traj data/WT/WT-prot.prot-fit.xtc, WT

# Mutatie anderws kleuren
select mutatie, resi 68
show sticks, mutatie and not name N+C+O
color green, mutatie and elem C

# Orient
orient mutatie
zoom mutatie, 18