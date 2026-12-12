# Synthetic Seismic Shingling Dataset (M1)

A reference-labeled synthetic seismic dataset with a conventional binary Fuzzy C-Means (FCM) clustering implementation in MATLAB.

## 1. Overview

Seismic shingling is a characteristic first-arrival response associated with near-surface velocity structures that can complicate seismic first-arrival interpretation. This repository provides a representative synthetic dataset from geological model M1 and a baseline implementation for investigating shingling separability using unsupervised clustering.

## 2. Dataset

| Geological model | Non-Shingled (0) | Shingled (1) | Total |
|---|---:|---:|---:|
| M1 | 25 | 20 | 45 |

The binary reference labels are based on visual inspection of the seismic shot gathers.

## 3. Repository contents

| File | Description |
|---|---|
| `Shingling_Model_1.mat` | Synthetic seismic shot gathers from M1. |
| `Shingling_Labels_Eye_1.mat` | Shot identifiers and binary reference labels (`shot_names` and `hard_labels`). |
| `FCM_Binary_M1.m` | Conventional binary FCM implementation. |
| `FCM_Binary_M1.png` | FCM memberships and predicted-versus-reference labels. |
| `README.md` | Dataset documentation and execution instructions. |

## 4. Methodology

Each shot gather is normalized using `mat2gray`, resized to 300 × 300 pixels using `imresize`, and vectorized. Conventional FCM is then applied to the resulting feature matrix.

| Parameter | Value |
|---|---|
| Number of clusters | 2 |
| Fuzzification exponent | 2.0 |
| Maximum iterations | 100 |
| Minimum objective improvement | 10⁻⁵ |
| Random seed | 42 (Twister) |

Reference class labels are not used to fit the clusters. After clustering, the two possible mappings between cluster identities and reference classes are compared, and the mapping with higher agreement is selected. The reported agreement is therefore a within-model, post-alignment measure, not independent test accuracy.

## 5. Requirements and execution

- MATLAB R2024b
- Image Processing Toolbox
- Fuzzy Logic Toolbox

Download the repository, place all files in the same directory, and set that directory as the MATLAB Current Folder. Run:

```matlab
FCM_Binary_M1
```

The script reports within-model agreement and generates one figure containing two subplots: fuzzy class memberships and predicted versus reference labels.

## 6. Representative results

The reported run achieved 60.00% agreement (27 of 45 shot gathers). The memberships are nearly uniform around 0.5, indicating weak class separability for this model under the selected FCM configuration. The membership axis is automatically scaled to reveal small numerical variations; these variations should not be interpreted as strong separation.

![Binary FCM memberships and predicted versus reference labels for M1](FCM_Binary_M1.png)

## 7. Data availability and citation

This release provides M1 and a representative binary FCM baseline only. It does not include the complete multi-model dataset or all implementations used in the associated research.

- GitHub: https://github.com/MusabAlsheikh/Synthetic-Seismic-Shingling-Dataset
- Earlier M1–M2 Zenodo archive: https://doi.org/10.5281/zenodo.23883220

For scholarly use, cite the specific archived version used in your experiments. The DOI above identifies the earlier archive as described in the previous repository documentation; the DOI for this M1 baseline should be added once the new Zenodo version is published.

## 8. License and reuse

Consult the applicable license in the corresponding archived release before reuse or redistribution. Academic users are encouraged to cite the dataset and implementation used in their work.

## 9. Contact

**Musab Alsheikh**

GitHub: https://github.com/MusabAlsheikh

**Keywords:** Seismic shingling, synthetic seismic data, fuzzy c-means, unsupervised clustering, first arrivals, geophysical signal processing, MATLAB.
