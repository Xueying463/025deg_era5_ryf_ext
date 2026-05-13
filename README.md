# 025deg_era5_ryf
Standard configuration for 0.25 degree [ACCESS-OM2](https://github.com/COSIMA/access-om2) experiment (ACCESS-OM2-025) with ERA-5 1 May 1990 - 30 April 1991 repeat-year forcing (RYF9091).

For usage instructions, see the [ACCESS-OM2 wiki](https://github.com/COSIMA/access-om2/wiki).

Run length and timestep are set in `accessom2.nml`. The default timestep for this configuration is 1350 seconds, and the model is stable with this timestep right from the start. After the first year or two of model equilibration you may be able to run with a 1800s timestep for faster throughput.

**NOTE:** All ACCESS-OM2 model components and configurations are undergoing continual improvement. We strongly recommend that you "watch" this repo (see button at top of screen; ask to be notified of all conversations) and also watch [ACCESS-OM2](https://github.com/COSIMA/access-om2), all the [component models](https://github.com/COSIMA/access-om2/tree/master/src), and [payu](https://github.com/payu-org/payu) to be kept informed of updates, problems and bug fixes as they arise.

## Conditions of use

We request that users of this or other ACCESS-OM2 model code:
1. consider citing Kiss et al. (2020) ([http://doi.org/10.5194/gmd-13-401-2020](http://doi.org/10.5194/gmd-13-401-2020))
2. include an acknowledgement such as the following:
*The authors thank the Consortium for Ocean-Sea Ice Modelling in Australia (COSIMA; [http://www.cosima.org.au](http://www.cosima.org.au)) for making the ACCESS-OM2 suite of models available at [https://github.com/COSIMA/access-om2](https://github.com/COSIMA/access-om2).*
3. let us know of any publications which use these models or data so we can add them to [our list](https://scholar.google.com/citations?hl=en&user=inVqu_4AAAAJ).


# Experiment History & Data Lineage
This dataset is a direct continuation of the ERA5-RYF spin-up run initially conducted by Ryan Holmes.

Previous Data (Years 0–32): The outputs for the first 33 years are stored at: 
  `/g/data/ik11/outputs/access-om2-025/025deg_era5_ryf/`
Current Data (Years 33–499): This directory contains the spin-up extension for Years 33 through 499, which is initialized from the final restart file (`/g/data/ik11/outputs/access-om2-025/025deg_era5_ryf/restart032`) of the previous run.


# Folder Naming & Internal Metadata
To maintain chronological consistency with the original run, the `output` and `restart` folders in this directory were intentionally offset post-execution. They start from `output033` (Year 33) and end at `output499` (Year 499).

Because this renaming was applied after the model execution, the internal Payu metadata and log files retain their original execution sequence (Runs 0 to 466). Please be aware of the following indexing offsets when parsing the data:
1. Files within the `pbs_logs` and `payu_jobs` directories use the internal execution indices `0` to `466`.
2. Internal manifests (e.g., `output*/manifests/restart.yaml`) also reference the original indices. For example, the physical folder `output034` corresponds to internal execution `run 1`, and its manifest points to a restart state originally named `restart000` (now `restart033`).
