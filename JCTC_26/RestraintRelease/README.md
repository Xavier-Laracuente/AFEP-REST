# Restraint Release Simulations

Contains the three restraint release trajectories. 

Each trajectory's (`traj[0-2]/`) directory contains:<br>
&nbsp;&nbsp;&nbsp;&nbsp;&bull; Initial structures directory (`initial_structures/0/*`)<br>
&nbsp;&nbsp;&nbsp;&nbsp;&bull; Initial structures directory as compressed tar file (`traj[0-2]_initial_structures.tar.gz`)<br>
&nbsp;&nbsp;&nbsp;&nbsp;&bull; Topology file (`*.psf`)<br>
&nbsp;&nbsp;&nbsp;&nbsp;&bull; REST scaling files (`*.spt.pdb`)<br>
&nbsp;&nbsp;&nbsp;&nbsp;&bull; Colvars Restraint file (`*.in`)<br>
&nbsp;&nbsp;&nbsp;&nbsp;&bull; NAMD configuration files (`do.sh`, `rex.conf`, `template.namd `)<br>
<br>
## Compressed Initial Structures Directory
These are the `traj[0-2]_initial_structures.tar.gz` files.

These are FEP-REST simulations with 15 replicas so there are 15 subdirectories. 

Each replica's directory contains the NAMD binary coordinates (`*.coor`), extended system configuration (`*.xsc`), and velocity (`*.vel`) files.
<br><br>

### NAMD FEP-REST

