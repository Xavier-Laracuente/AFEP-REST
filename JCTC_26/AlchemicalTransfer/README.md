# Alchemical Transfer Simulation

Contains the three alchemical transfer trajectories.

Each trajectory's directory (`traj[0-2]/`) contains:<br>
&nbsp;&nbsp;&nbsp;&nbsp;&bull; An _example_ initial structures directory (`initial_structures_example/0/*`)<br>
&nbsp;&nbsp;&nbsp;&nbsp;&bull; Initial structures directory as compressed tar file (`traj[0-2]_initial_structures.tar.gz`)<br>
&nbsp;&nbsp;&nbsp;&nbsp;&bull; Topology file (`*.psf`)<br>
&nbsp;&nbsp;&nbsp;&nbsp;&bull; FEP and REST scaling files (`*.fep`, `*.spt.pdb`)<br>
&nbsp;&nbsp;&nbsp;&nbsp;&bull; Colvars Restraint file (`*.in`)<br>
&nbsp;&nbsp;&nbsp;&nbsp;&bull; NAMD configuration files (`do.sh`, `rex.conf`, `template.namd `)<br>
<br>
## Compressed Initial Structures Directory
These are the `traj[0-2]_initial_structures.tar.gz` files.

Alchemical Transfer ran as FEP-REST simulations with 64 replicas so there are 64 subdirectories.

Each replica's directory (`[0-64]/`) contains the NAMD binary coordinates (`*.coor`), extended system configuration (`*.xsc`), and velocity (`*.vel`) files.
<br><br>

### NAMD FEP-REST
s
