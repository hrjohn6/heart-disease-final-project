# Start with an R environment
FROM rocker/r-ubuntu

# Install system dependencies and Pandoc

RUN apt-get update && apt-get install -y --no-install-recommends \
    pandoc \
    libcurl4 \
    libcurl4-openssl-dev \
    libssl-dev \
    libxml2-dev \
    libuv1 \
    libuv1-dev \
    libfontconfig1-dev \
    libfreetype6-dev \
    pkg-config \
    libharfbuzz-dev \
    libfribidi-dev \
    && rm -rf /var/lib/apt/lists/*


WORKDIR /project

# Install renv and restore the exact project packages
RUN R -e "install.packages('renv', repos='https://cloud.r-project.org')"

CMD ["Rscript", "-e", "renv::restore(prompt=FALSE); rmarkdown::render('report.Rmd', output_file='report.html', output_dir='/output', output_format='html_document', quiet=TRUE)"]