# KKPKKE (coreNLS) Binding Impα

This directory contains supplemental data files associated with our publication:
> Alchemical Transfer Free Energy Perturbation Simulations Reveal Entropic Mechanism Governing the Binding of a Charged Peptide to a Protein Target <br>
>  *J. Chem. Theory Comput.* (2026) -- [Open Access](https://doi.org/10.1021/acs.jctc.6c01598)


## Directory Contents
 
```text
JCTC_26/
├── README.md
├── AlchemicalTransfer/
│   ├── README.md
│   └── traj{0..2}/                               # Simulation trajectories
│       ├── do.sh                                 
│       ├── {*.conf,*.namd}                       # NAMD configs
│       ├── {*.fep,*.in,*.spt.pdb}                # FEP, Colvars, REST configs
│       ├── {*.pdb,*.psf}                         # Topology & structure files
│       ├── traj{0..2}_initial_structures.tar.gz  # Initial structures (64 dirs)
│       └── initial_structures_example/
│           └── 0/                                # Example 0th replica directory
│               └── {*.coor,*.vel,*.xsc}          # NAMD binary files
│
└── RestraintRelease/
    ├── README.md
    └── traj{0..2}/                               # Simulation trajectories
        ├── do.sh                                
        ├── {*.conf,*.namd}                       # NAMD configs
        ├── {*.in,*.spt.pdb}                      # Colvars & REST configs
        ├── {*.pdb,*.psf}                         # Topology & structure files
        ├── traj{0..2}_initial_structures.tar.gz  # Initial structures (15 dirs)
        └── initial_structures/
            └── {0..14}/                          # The 15 replica dirs
                └── {*.coor,*.vel,*.xsc}          # NAMD binary files

```

## Versions and Details
- NAMD 3.0.1 (`Linux-x86_64-netlrts-smp-CUDA`) ( [Download](https://www.ks.uiuc.edu/Development/Download/download.cgi?PackageName=NAMD) )
- VMD 2.0.0a7 (`Windows 64-bit, CUDA (64-bit Intel x86_64)`) ( [Download](https://www.ks.uiuc.edu/Development/Download/download.cgi?PackageName=VMD) )
- CHARMM36m and TIP3P waters
- Python `3.9` (`numpy`, `pandas`, `pymbar`)



