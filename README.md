
# Synthetic Seismic Shingling Dataset (M1)

[![DOI](https://zenodo.org/badge/DOI/10.5281/zenodo.25127739.svg)](https://doi.org/10.5281/zenodo.25127739)

A reference-labeled synthetic seismic dataset with a conventional binary Fuzzy C-Means (FCM) clustering baseline in MATLAB.

**Latest archived version:** v2.0.2 — December 12, 2026.

## 1. Overview

Seismic shingling is a characteristic first-arrival response associated with near-surface velocity structures. This repository provides a representative dataset for investigating seismic shingling detection and separability.

## 2. Dataset and reference labels

| Geological model | Non-shingled (0) | Shingled (1) | Total |
|---|---:|---:|---:|
| M1 | 25 | 20 | 45 |

The seismic data and binary reference labels are provided as MATLAB MAT files. The reference-label file contains shot identifiers (`shot_names`) and binary labels (`hard_labels`).

### Included files

| File | Description |
|---|---|
| `Shingling_Model_1.mat` | Synthetic seismic shot gathers |
| `Shingling_Labels_1.mat` | Binary reference labels |
| `FCM_Binary_M1.m` | MATLAB implementation of binary FCM clustering |
| `FCM_Binary_M1.png` | Visualization of clustering results |
| `README.md` | Repository documentation and usage instructions |
| `LICENSE.md` | Licensing terms |
| `CITATION.cff` | Citation metadata |

## 3. Binary FCM baseline

Each shot gather is normalized using `mat2gray`, resized to 300 × 300 pixels, and vectorized before conventional FCM clustering.

| Parameter | Value |
|---|---|
| Number of clusters | 2 |
| Fuzzification exponent | 2.0 |
| Maximum iterations | 100 |
| Minimum objective improvement | 1e-5 |
| Random initialization | `rng(42,'twister')` |

Reference class labels are not used to fit the clusters. After clustering, the two possible cluster-to-class mappings are compared against the reference labels, and the mapping with greater agreement is selected.

## 4. Requirements and execution

### Software requirements

- MATLAB R2024b
- Image Processing Toolbox
- Fuzzy Logic Toolbox

### Execution instructions

1. Download and extract the repository.
2. Open MATLAB and set the Current Folder to the directory containing the MATLAB script and both MAT files.
3. Open `FCM_Binary_M1.m`.
4. Click **Run**.

Ensure that the filenames in the script's `load` commands match the downloaded MAT files.

## 5. Results

The baseline obtained 60.00% within-model agreement (27 of 45 shot gathers). The generated figure contains two panels: mapped FCM class memberships and predicted versus reference labels.

Memberships are nearly uniform around 0.5, indicating weak separation under this baseline. Automatic axis scaling reveals small variations without changing the underlying membership values.

The reported agreement is based on post-clustering alignment on the same dataset and is not independent test accuracy.

![Binary FCM clustering results for geological model M1](FCM_Binary_M1.png)

**Figure 1.** FCM class memberships and comparison of predicted and reference binary labels for geological model M1.

## 6. Research scope

This release supports research and educational investigations in:

- Seismic signal processing.
- Seismic shingling detection.
- Unsupervised machine learning.
- Fuzzy C-Means clustering.
- Implications for seismic first-arrival picking.

This release provides geological model M1 and a representative binary FCM implementation. It does not contain the complete multi-model dataset, all classification methods, or the full experimental framework of the associated dissertation.

## 7. Access and citation

The dataset and MATLAB implementation are publicly available through GitHub and permanently archived on Zenodo.

- **Version:** v2.0.2
- **Publication date:** December 12, 2026
- **Zenodo DOI:** [10.5281/zenodo.25127739](https://doi.org/10.5281/zenodo.25127739)
- **GitHub repository:** https://github.com/MusabAlsheikh/Synthetic-Seismic-Shingling-Dataset

For reproducible scholarly use, download and cite the version-specific Zenodo archive.

## 8. License, reuse, and citation

- **Dataset, reference labels, figures, and documentation:** [Creative Commons Attribution 4.0 International (CC BY 4.0)](https://creativecommons.org/licenses/by/4.0/).
- **MATLAB source code:** [MIT License](https://opensource.org/license/mit).

See [LICENSE.md](LICENSE.md) for the applicable licensing terms.

### Academic citation

If you use this dataset, reference labels, MATLAB implementation, or associated materials in academic research, publications, theses, or derivative studies, please cite the corresponding Zenodo release using its DOI and acknowledge the original author, Musab Alsheikh.

**Recommended citation (APA):**

Alsheikh, M. (2026). *Synthetic Seismic Shingling Dataset (M1) with Binary Fuzzy C-Means Clustering* (Version v2.0.2) [Computer software]. Zenodo. https://doi.org/10.5281/zenodo.25127739

**BibTeX:**

```bibtex
@software{Alsheikh2026Shingling,
  author    = {Alsheikh, Musab},
  title     = {Synthetic Seismic Shingling Dataset (M1)
               with Binary Fuzzy C-Means Clustering},
  year      = {2026},
  version   = {v2.0.2},
  publisher = {Zenodo},
  doi       = {10.5281/zenodo.25127739},
  url       = {https://doi.org/10.5281/zenodo.25127739}
}
```

Standardized citation metadata is provided in [CITATION.cff](CITATION.cff).

## 9. Author and contact

**Musab Alsheikh**  
King Fahd University of Petroleum and Minerals (KFUPM)  
ORCID: https://orcid.org/0009-0004-1452-0637  
GitHub: https://github.com/MusabAlsheikh

---

**Keywords:** Seismic shingling; synthetic seismic data; Fuzzy C-Means; unsupervised learning; machine learning; seismic signal processing; first-arrival picking; MATLAB.
