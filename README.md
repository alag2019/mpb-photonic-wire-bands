# MPB bands of strip and photonic-wire waveguides

Compute the guided modes of a strip waveguide, plain or with a row of holes, with the program MPB.

![Output of the example](example.png)

## Background

A row of holes in a strip gives a photonic wire: a compact waveguide with a mode gap and slow light. Bands below the light line are guided. A stored 2021 result is included, so the MATLAB part works without MPB.

## Requirements

- MPB with the Scheme interface (https://github.com/NanoComp/mpb) on Linux, macOS or WSL to compute new bands. MATLAB for the plots.
- Tested with MATLAB R2024b (24.2) on Windows 11. No toolbox is needed.

## How to run

1. Download this repository and open it as the current folder in MATLAB.
2. Type:

```matlab
test_tool      % checks the installation, prints PASS
run_example    % runs the example and draws the figure
```

On Linux or WSL: `./run_mpb.sh chan_wg` or `./run_mpb.sh strip_holes rc=0.3`, then read the file with `read_mpb`. In MATLAB, `run_example` plots the stored result.

## Files

| File | Content |
|---|---|
| `chan_wg.ctl` | Modes of a uniform rectangular strip waveguide (MPB). Lengths in units of a. |
| `example.png` | figure made by the example |
| `guided_modes.m` | Effective index, group index and wavelength of the guided bands. |
| `read_mpb.m` | Read the "freqs:", "tefreqs:" or "tmfreqs:" lines of an MPB output file. |
| `run_example.m` | example |
| `run_mpb.sh` | Usage: ./run_mpb.sh chan_wg|strip_holes [param=value ...] |
| `stored_strip_holes_2021.dat` | stored MPB output |
| `strip_holes.ctl` | Photonic wire: strip waveguide with one row of holes, period 1 along x (MPB). |
| `test_tool.m` | automatic checks |
| `original/` | original scripts, kept unchanged for reference |

## Functions: inputs and outputs

```text
[neff,ng,lambda] = guided_modes(w,kmag,nclad,a)
  GUIDED_MODES  Effective index, group index and wavelength of the guided bands.
     w bands x k (MPB units), kmag k points, nclad cladding index, a unit length (um)
     Entries above the light line are NaN.

[w,k,kmag] = read_mpb(file)
  READ_MPB  Read the "freqs:", "tefreqs:" or "tmfreqs:" lines of an MPB output file.
     w bands x k points (units 2*pi*c/a), k n x 3 (reciprocal-lattice basis), kmag
```

## Checks

The stored data are read correctly; effective and group index of a known linear band; bracket balance. MPB itself was not run here.

## Limits

Lengths are in units of the hole spacing a. Enlarge the supercell for modes close to the light line.

## Origin

- Author: G. Alagappan
- Original codes: 2021-03-05 and 2021-06-04
- Cleaned, documented and tested as far as stated above in December 2026.

## Authors and dates

Author: G. Alagappan. Original codes 2021-03-05 and 2021-06-04; rewritten or packaged in December 2026.

## Please cite

No paper was found that describes exactly this code. If you use it, please cite this repository and, where it fits, the related work:

- G. Alagappan and C. E. Png, "Dense and Sharp Resonance Peaks in Stretched Moiré Waveguides", Phys. Rev. A 110, 033516 (2024). https://doi.org/10.1103/PhysRevA.110.033516

## Licence

No licence has been chosen yet. Please ask the author before you reuse or redistribute this code.
