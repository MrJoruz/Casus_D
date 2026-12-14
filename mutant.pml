# alles opnieuw laden
reinitialize

# model en beweging inladen
load mutant.pdb
load mutant.xtc

# TODO align mutant met wildtype

# zorgt dat het model op 1 plek blijft bij met de beweging
intra_fit mutant

# Color By Secondary Structure
# selectie, helix, sheet, loop.
util.cbss("mutant","red","yellow","green")

# TODO geschikte kijkhoek instellen om de verschillen tussen wildtype en mutant goed te laten zien 
# (get_view en set_view)

# plaatje (.png) maken
# https://pymolwiki.org/Png
set ray_opaque_background, 0
png mutant.png, width=1200, height=1200, dpi=300, ray=1

# filmpje (.mp4) maken
# TODO
