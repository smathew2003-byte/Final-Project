
.PHONY: install clean project_image docker-run

report.html: Report.Rmd Code/render_report.R Output/table.rds Output/figure.rds
	Rscript Code/render_report.R

Output/table.rds: Code/make_table.R Data/Bacterial_Coinfection_Dataset.csv
	Rscript Code/make_table.R

Output/figure.rds: Code/make_figure.R Data/Bacterial_Coinfection_Dataset.csv
	Rscript Code/make_figure.R

install:
	Rscript -e "renv::restore(prompt=FALSE)"

clean:
	rm -f Output/*.rds
	rm -f Output/*.png
	rm -f Output/*.html
	rm -f Report.html
	rm -f .R
	rm -rf Report

# Rule to build Docker image
#project_image:
#	docker build -t smathew2003/bacterial-coinfection:latest .

project_image:	
	DOCKER_BUILDKIT=0 docker build -t smathew2003/bacterial-coinfection:latest .

# Rule to run Docker container and generate report
docker-run:
	mkdir -p report
	docker run --rm -v "/$(pwd)/report:/home/rstudio/project/report" smathew2003/bacterial-coinfection:latest
	
