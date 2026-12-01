
# Build the HTML report with: make
.PHONY: all report clean install docker-run

all: report

report: report.html

report.html: report.Rmd R/01_load_data.R R/02_table.R R/03_figure.R data/processed.cleveland.data
	Rscript -e "rmarkdown::render('report.Rmd', output_format = 'html_document')"

clean:
	rm -f report.html
	rm -f report/report.html

install:
	Rscript -e 'renv::restore(prompt = FALSE)'

# Run Docker and save the report locally
docker-run:
	mkdir -p report
	rm -f report/report.html
	docker run --rm -v "$(PWD):/project" -v "$(PWD)/report:/output" hrjohn6docker/heart-disease-final-project:latest
