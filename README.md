# BBC News Entity Analyzer

A text mining and named entity recognition (NER) pipeline for BBC news articles, built in **R** with **spaCy** (Python backend). This project was developed as a capstone/final project for a data science / NLP course.

## Features

- **Data Ingestion** – Automatically downloads the BBC news dataset from Google Cloud Storage.
- **Text Preprocessing** – Tokenization, stop word removal, number filtering, and stemming (Snowball).
- **Sentiment Analysis** – Evaluates positive vs. negative tone in technology news using the Bing sentiment lexicon.
- **Category Distribution** – Visualizes the number of articles across all news categories.
- **Word Frequency & Word Cloud** – Top 20 most frequent words + a word cloud of the top 100 words.
- **TF-IDF Analysis** – Identifies the most uniquely important words per news category.
- **Named Entity Recognition (NER)** – Extracts and ranks **People (PERSON)**, **Organizations (ORG)**, and **Geopolitical Entities (GPE)** using spaCy's `en_core_web_sm` model.

## Visualizations

All plots are generated with `ggplot2`:

1. Sentiment analysis bar chart (tech articles only)
2. Article count per category (horizontal bar chart)
3. Top 20 most frequent words (horizontal bar chart)
4. Word cloud (top 100 words)
5. TF-IDF top keywords faceted by category
6. Top 10 mentioned people
7. Top 10 mentioned organizations
8. Top 10 mentioned locations

## Tech Stack

| Component | Technology |
|-----------|------------|
| Language | R (3.x / 4.x) |
| Data manipulation | `dplyr`, `readr`, `stringr` |
| Text mining | `tidytext`, `tm`, `SnowballC` |
| Visualization | `ggplot2`, `wordcloud`, `RColorBrewer` |
| NLP / NER | `spacyr` (R wrapper) + **Python spaCy** (`en_core_web_sm`) |
| Dataset | [BBC News Dataset](http://mlg.ucd.ie/datasets/bbc.html) (CSV) |

## Requirements

- **R** (>= 3.5)
- **Python** (>= 3.6) with `pip` – required by `spacyr` for the NER engine
- Internet connection (for downloading the dataset and installing packages)

## Installation & Usage

1. **Clone the repository**

   ```bash
   git clone https://github.com/tk-ghosh/BBC_News_Entity_Analyzer.git
   cd BBC_News_Entity_Analyzer
   ```

2. **Run the script**

   The script is fully self-contained. It installs all required R packages and the spaCy Python model automatically on first run.

   ```bash
   Rscript G08__final--project.r
   ```

   Or open `G08__final--project.r` in RStudio and run it interactively.

## What Happens at Runtime

1. Required R packages are installed from CRAN (if missing).
2. The Python spaCy engine and `en_core_web_sm` model are installed via `spacy_install()`.
3. The BBC dataset (`bbc-text.csv`) is downloaded from `storage.googleapis.com`.
4. All 7+ analyses run sequentially, generating ggplot2 plots and a word cloud in the R graphics device.
5. The spaCy backend is finalized with `spacy_finalize()`.

## Project Structure

```
BBC_News_Entity_Analyzer/
├── G08__final--project.r      # Main R script (all analysis)
├── G08-final-project-report.pdf  # Final project report (PDF)
└── README.md                  # This file
```

## Dataset

The BBC News dataset consists of 2,225 articles from the BBC News website, categorized into 5 topics:

- **business**
- **entertainment**
- **politics**
- **sport**
- **tech**

Original source: [D. Greene and P. Cunningham. "Practical Solutions to the Problem of Diagonal Dominance in Kernel Document Clustering." ICML 2006.](http://mlg.ucd.ie/datasets/bbc.html)

## Results Summary

- **Sentiment**: Technology news shows a measurable distribution of positive vs. negative words.
- **TF-IDF**: Each category has distinct high-TF-IDF keywords (e.g., "google", "microsoft", "apple" in tech; "goal", "match" in sport).
- **NER**: The most frequently mentioned people, organizations, and locations are extracted across the dataset, providing a high-level view of the entities driving BBC coverage.

## License

This project is provided for academic and educational purposes.
