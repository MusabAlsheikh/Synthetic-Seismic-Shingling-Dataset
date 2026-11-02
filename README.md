# Synthetic Seismic Shingling Dataset

[![DOI](https://zenodo.org/badge/DOI/10.5281/zenodo.23883220.svg)](https://doi.org/10.5281/zenodo.23883220)

**A reference-labeled synthetic seismic dataset for shingling detection, classification, and cross-geological evaluation.**

## 1. Overview

Seismic shingling is a characteristic first-arrival response associated with complex near-surface velocity structures. Its presence can complicate seismic first-arrival interpretation and affect subsequent seismic data processing.

This repository provides synthetic seismic shot gathers developed to support the investigation of seismic shingling and the evaluation of automated classification methodologies.

The complete research dataset comprises **311 reference-labeled synthetic seismic shot gathers from seven geological models (M1–M7)**. The initial public release contains **89 shot gathers from models M1 and M2**, together with their corresponding reference labels.

Additional geological models may be made available in future releases.

## 2. Dataset Composition

The complete research dataset consists of 165 non-shingled and 146 shingled shot gathers.

| Geological Model | Non-Shingled | Shingled | Total |
|:---:|---:|---:|---:|
| M1 | 25 | 20 | 45 |
| M2 | 29 | 15 | 44 |
| M3 | 29 | 15 | 44 |
| M4 | 25 | 20 | 45 |
| M5 | 16 | 28 | 44 |
| M6 | 16 | 28 | 44 |
| M7 | 25 | 20 | 45 |
| **Total** | **165** | **146** | **311** |

**Important:** The table describes the complete research dataset. The current public release contains M1 and M2 only.

### Currently Available Data

| Model | Non-Shingled | Shingled | Total |
|:---:|---:|---:|---:|
| M1 | 25 | 20 | 45 |
| M2 | 29 | 15 | 44 |
| **Total** | **54** | **35** | **89** |

## 3. Reference Labels

Each seismic shot gather is assigned a reference classification identifying the presence or absence of seismic shingling.

| Class | Description |
|---|---|
| Non-Shingled | A shot gather without the characteristic shingling response. |
| Shingled | A shot gather exhibiting a characteristic shingling response in the first-arrival region. |

The labels are intended to support supervised classification, independent evaluation, and comparisons of different signal processing and learning-based approaches.

## 4. Research Applications

Potential applications include:

- Seismic shingling detection and classification.
- Seismic first-arrival response analysis.
- Machine learning and deep learning.
- Seismic image and texture analysis.
- Evaluation across different geological models.
- Cross-geological generalization and transferability.
- Benchmarking of automated classification methodologies.

## 5. Download and Access

The publicly available files can be accessed through GitHub or the archived Zenodo release.

**GitHub repository**

https://github.com/MusabAlsheikh/Synthetic-Seismic-Shingling-Dataset

**Zenodo dataset record**

https://zenodo.org/records/23883220

**Dataset DOI**

https://doi.org/10.5281/zenodo.23883220

**GitHub releases**

https://github.com/MusabAlsheikh/Synthetic-Seismic-Shingling-Dataset/releases

For reproducibility, researchers should identify the specific archived version used in their experiments.

## 6. Citation

If you use this dataset in a journal article, conference paper, thesis, dissertation, or other scholarly publication, please cite the archived Zenodo record.

### 6.1 Recommended Citation

Alsheikh, M. (2026). *Synthetic Seismic Shingling Dataset* [Data set]. Zenodo. https://doi.org/10.5281/zenodo.23883220

**Note:** This reference uses the repository maintainer as the provisional creator. The final citation should reproduce the complete creator list and exact title registered in Zenodo.

### 6.2 BibTeX Citation

For LaTeX manuscripts, copy the following entry into your `.bib` bibliography file:

```bibtex
@dataset{Alsheikh2026SeismicShingling,
  author    = {Alsheikh, Musab},
  title     = {Synthetic Seismic Shingling Dataset},
  year      = {2026},
  publisher = {Zenodo},
  doi       = {10.5281/zenodo.23883220},
  url       = {https://doi.org/10.5281/zenodo.23883220},
  note      = {Synthetic seismic shot gathers and reference labels}
}
```

**Metadata verification:** Before using this entry in a publication, check the Zenodo record's exported BibTeX and update the author list, title, and version to match the official record.

### 6.3 LaTeX Citation

After adding the BibTeX entry to your bibliography database, cite the dataset using:

```latex
\cite{Alsheikh2026SeismicShingling}
```

Example manuscript statement:

> The synthetic seismic dataset used in this study is available through Zenodo (Alsheikh, 2026).

The exact in-text formatting depends on the journal's bibliography style.

### 6.4 DOI Badge

To display the dataset DOI in another GitHub repository or Markdown document, use:

```markdown
[![DOI](https://zenodo.org/badge/DOI/10.5281/zenodo.23883220.svg)](https://doi.org/10.5281/zenodo.23883220)
```

### 6.5 Citation Exports

Additional citation formats, including BibTeX, APA, IEEE, and other supported styles, can be obtained from the Zenodo record:

https://zenodo.org/records/23883220

Researchers are encouraged to cite the dataset whenever its files or reference labels contribute to published results.

## 7. Versioning and Updates

The dataset is maintained using GitHub releases and archived through Zenodo.

The initial public dataset includes M1 and M2. Future versions may include additional geological models, updated documentation, and supporting research materials.

Each Zenodo release provides an archived snapshot that can be referenced independently for reproducibility.

Users should cite the version actually used in their experiments when exact reproducibility is required.

## 8. License and Reuse

The dataset is subject to the license identified in the GitHub repository and associated Zenodo record.

Please review the applicable license before redistribution, modification, or reuse.

Academic users are encouraged to acknowledge the dataset and cite its DOI in research publications.

## 9. Contact

**Repository maintainer:** Musab Alsheikh

**GitHub profile:** https://github.com/MusabAlsheikh

For questions about the dataset, its reference labels, or scientific applications, please contact the repository maintainer through GitHub.

---

**Keywords:** Seismic shingling; synthetic seismic data; seismic first arrivals; near-surface geology; seismic classification; machine learning; deep learning; geophysical signal processing.
