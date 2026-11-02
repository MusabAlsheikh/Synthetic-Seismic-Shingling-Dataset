# Synthetic Seismic Shingling Dataset (M1–M2)

[![DOI](https://zenodo.org/badge/DOI/10.5281/zenodo.23883220.svg)](https://doi.org/10.5281/zenodo.23883220)

**A reference-labeled synthetic seismic dataset for shingling detection and classification.**

## 1. Overview

Seismic shingling is a characteristic first-arrival response associated with complex near-surface velocity structures. The presence of shingling can complicate seismic first-arrival interpretation and affect subsequent seismic data processing.

This repository provides **89 synthetic seismic shot gathers generated from two geological models (M1 and M2)**. Each shot gather is assigned a reference label identifying the presence or absence of seismic shingling.

The dataset is intended to support research on seismic shingling detection and classification using signal processing, machine learning, and deep learning methodologies.

## 2. Dataset Description

The dataset consists of 89 reference-labeled synthetic seismic shot gathers distributed across two geological models.

| Geological Model | Non-Shingled | Shingled | Total |
|:---:|---:|---:|---:|
| M1 | 25 | 20 | 45 |
| M2 | 29 | 15 | 44 |
| **Total** | **54** | **35** | **89** |

The two geological models provide different near-surface seismic responses, allowing researchers to investigate the identification and classification of shingling characteristics under varying geological conditions.

## 3. Reference Labels

Each seismic shot gather is assigned one of two reference classes.

| Class | Description |
|---|---|
| Non-Shingled | A seismic shot gather without the characteristic shingling response. |
| Shingled | A seismic shot gather exhibiting the characteristic shingling response in the first-arrival region. |

The reference labels can be used to train and evaluate supervised classification methods and to assess the separability of shingled and non-shingled seismic responses.

## 4. Potential Research Applications

The dataset can support research involving:

- Automatic seismic shingling detection and classification.
- Seismic first-arrival response analysis.
- Signal processing and seismic image analysis.
- Machine learning and deep learning classification.
- Evaluation of classification methods across two geological models.
- Investigation of classification generalization under different near-surface conditions.

## 5. Dataset Access

The dataset is publicly available through GitHub and Zenodo.

**GitHub Repository:**  
https://github.com/MusabAlsheikh/Synthetic-Seismic-Shingling-Dataset

**Zenodo Record:**  
https://zenodo.org/records/23883220

**DOI:**  
https://doi.org/10.5281/zenodo.23883220

**GitHub Releases:**  
https://github.com/MusabAlsheikh/Synthetic-Seismic-Shingling-Dataset/releases

For reproducibility, researchers are encouraged to download the archived dataset version from Zenodo.

## 6. How to Cite

If you use this dataset in a journal article, conference paper, thesis, dissertation, or other scholarly publication, please cite its Zenodo record.

### Recommended Citation

Alsheikh, M. (2026). *Synthetic Seismic Shingling Dataset (M1–M2)* [Data set]. Zenodo. https://doi.org/10.5281/zenodo.23883220

**Note:** Confirm the creator names and registered title against the official Zenodo citation before using this reference in a publication.

### BibTeX Citation

Copy the following entry into your LaTeX bibliography file (`.bib`):

```bibtex
@dataset{Alsheikh2026SeismicShingling,
  author    = {Alsheikh, Musab},
  title     = {Synthetic Seismic Shingling Dataset (M1--M2)},
  year      = {2026},
  publisher = {Zenodo},
  doi       = {10.5281/zenodo.23883220},
  url       = {https://doi.org/10.5281/zenodo.23883220},
  note      = {89 reference-labeled synthetic seismic shot gathers from two geological models}
}
```

### LaTeX Citation

To cite this dataset in a LaTeX manuscript, use:

```latex
\cite{Alsheikh2026SeismicShingling}
```

### DOI Badge

To display the DOI badge in another Markdown document, use:

```markdown
[![DOI](https://zenodo.org/badge/DOI/10.5281/zenodo.23883220.svg)](https://doi.org/10.5281/zenodo.23883220)
```

For additional citation formats, visit the Zenodo record and use its citation export options.

## 7. Versioning

The dataset is maintained through versioned GitHub releases archived by Zenodo.

Each release represents a specific version of the publicly available M1–M2 dataset and its associated documentation.

Researchers should cite the archived version used in their experiments to support reproducibility.

## 8. License and Reuse

The dataset is distributed under the license specified in the repository and associated Zenodo record.

Users should review the applicable license terms before reusing, modifying, or redistributing the dataset.

Academic users are encouraged to cite the dataset DOI in publications that use the seismic data or reference labels.

## 9. Contact

**Repository Maintainer:** Musab Alsheikh

**GitHub:** https://github.com/MusabAlsheikh

For questions concerning the dataset, reference labels, or potential research applications, please contact the repository maintainer through GitHub.

---

**Keywords:** Seismic shingling; synthetic seismic data; first arrivals; near-surface geology; seismic classification; machine learning; deep learning; geophysical signal processing.
