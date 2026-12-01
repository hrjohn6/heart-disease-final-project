# UCI Heart Disease Analysis

## Project overview

This repository contains an R Markdown analysis of the Cleveland subset of
the UCI Heart Disease dataset. The report summarizes the number and percentage
of patients with and without heart disease and compares age distributions
between the two groups.

## Repository contents

- `data/processed.cleveland.data`: Cleveland heart disease data file.
- `R/01_load_data.R`: imports the data, assigns variable names, and creates
  the Yes/No heart disease outcome.
- `R/02_table.R`: contains the function that creates the heart disease
  count-and-percentage table.
- `R/03_figure.R`: contains the function that creates the age boxplot.
- `report.Rmd`: report text and code chunks that call the analysis functions.
- `Makefile`: provides a rule to build the HTML report.

## Data setup

Download the Heart Disease dataset from the
[UCI Machine Learning Repository](https://archive.ics.uci.edu/dataset/45/heart+disease).
Unzip the download and copy `processed.cleveland.data` into the repository's
`data/` folder. The data file should be located at
`data/processed.cleveland.data`.

## How to generate the report

Open this project in RStudio, then install the required packages if needed:

```r
install.packages(c("rmarkdown", "knitr", "ggplot2"))
```

From the project directory, run this in the RStudio Terminal:

```sh
make
```

This runs the `report` rule in the `Makefile` and creates `report.html`.
You can also build the report from the R console with:

```r
rmarkdown::render("report.Rmd")
```

## Where the table and figure are created

- **Table:** the `make_heart_table()` function is in `R/02_table.R`.
  It is called in the `table` code chunk in `report.Rmd`.
- **Figure:** the `plot_age_by_disease()` function is in `R/03_figure.R`.
  It is called in the `figure` code chunk in `report.Rmd`.

## Data source

Dua, D. and Graff, C. (2019). UCI Machine Learning Repository:
Heart Disease. https://doi.org/10.24432/C52P4X

The report uses the Cleveland subset. The data are included in this repository
after you add the downloaded `processed.cleveland.data` file to `data/`.

## Package Management

This project uses `renv` to manage R packages and keep the project reproducible.
To install the required packages, run:
```bash
make install
```
To update the package lockfile after adding or updating packages, run:
```r
renv::snapshot()
```
To check that packages are synchronized, run:
```r
renv::status()
```
The `renv.lock` file stores the package information needed to recreate the project environment.

## Docker Instructions

The Docker image is available on DockerHub:

[hrjohn6docker/heart-disease-final-project](https://hub.docker.com/r/hrjohn6docker/heart-disease-final-project)

##Building the Docker Image

To build the image locally, run this command from the project directory:

docker build -t hrjohn6docker/heart-disease-final-project .

Make sure Docker Desktop is running. From the project directory, run:

**Mac/Linux:**
```bash
make docker-run
```

**Windows (Git Bash):**

Windows users may need an extra `/` at the beginning of the mounted file paths in the Makefile.

The command runs the Docker container and saves the compiled HTML report in the local `report` folder as `report.html`.
