# Logboek Joris Deelstra

j.deelstra.2@st.hanze.nl

---

## 14 dec 2026

### Wat er vooraf is gebeurd

We gaan deze casus ons focussen op FGFR1, een groei receptor.
De data hebben we gehaald van [uniprot](https://www.uniprot.org/uniprotkb/P11362/entry#function).

Ik doe het wildtype, Sven doet de mutatie.

Van uniprot heb ik de hele sequentie. Daarna heb ik met een klein scriptje het kinase gedeelte eruit gehaald:

```python
with open("P11362.fasta.txt", "r") as f:
    lines = f.readlines()

sequence = "".join(
    line.strip() for line in lines
    if not line.startswith(">")
)

kinase = sequence[477:767]

print("Length:", len(kinase))
print(kinase)
```

Het kinase gedeelte heb ik door [alphafold 3](https://alphafoldserver.com/) gehaald, met de standaard instellingen.

De output hiervan heb ik met gesimuleerd d.m.v. [gromit](atomistic simulations). Ook hiervoor heb ik de standaard instellingen gebruikt.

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

Ik ben begonnen met de pymol scripting, zie commit `2e05146`.
Ik heb paar basis dingen geschreven, zoals het eiwit en trajectory in te laden in de mutatie te highlighten.
