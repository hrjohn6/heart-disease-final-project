# Build the HTML report with: make
.PHONY: all report clean install

all: report

report: report.html

report.html: report.Rmd R/01_load_data.R R/02_table.R R/03_figure.R data/processed.cleveland.data
	Rscript -e "rmarkdown::render('report.Rmd', output_format = 'html_document')"

clean:
	rm -f report.html
install:
	Rscript -e 'renv::restore(prompt = FALSE)'