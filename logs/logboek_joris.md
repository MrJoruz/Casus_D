# Logboek Joris Deelstra

j.deelstra.2@st.hanze.nl

---

## 14 dec 2026

### Wat er vooraf is gebeurd

---

### Gromit output bewerken

Nadat ik het WT eiwit heb gesimuleerd met alphafold en Gromit heb ik het water en ionen eruit gehaald uit de output bestanden met de onderstaande commandos.

* Gromacs inladen in shell
```bash
source /usr/local/gromacs-2026.0/bin/GMXRC
```

* Trajectorie met alleen het eiwit, geen PBC-sprongen
```bash
echo "Protein Protein" | gmx trjconv -s WT-MD.tpr -f WT-MD.part0001.xtc -n WT-sol.ndx \
    -pbc mol -center -o WT-prot.xtc
```

* TPR met alleen het eiwit
```bash
echo "Protein" | gmx convert-tpr -s WT-MD.tpr -n WT-sol.ndx -o WT-prot.tpr
```

* Rotatie en translatie wegfitten
```bash
echo "Backbone Protein" | gmx trjconv -s WT-prot.tpr -f WT-prot.xtc -fit rot+trans -o WT-prot-fit.xtc
```

* Referenctie structuur met alleen het eiwit
```bash
echo "Protein Protein" | gmx trjconv -s WT-MD.tpr -f WT-MD.part0001.gro -n WT-sol.ndx \
    -pbc mol -center -o WT-prot.pdb
```

Het inladen van het eiwit in pymol ging goed, het eiwit ziet er goed uit en de trajectorie werkt;

```bash
cd data/WT
load WT-prot.pdb, WT
load_traj WT-prot-fit.xtc, WT
```

---

### PyMol scripting


