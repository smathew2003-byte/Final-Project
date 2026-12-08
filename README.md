## Project Overview

This project generates an automated HTML report summarizing information regarding bacterial coinfections among patients with viral respiratory illness.
The report includes descriptive tables and figures examining the prevalence of bacterial coinfections among viral and bacterial pathogens.

## Repository Structure

| File/Directory | Description |
|---|---|
| `Data/` | Contains the raw dataset |
| `Code/make_table.R` | Generates the  table |
| `Code/make_figure.R` | Generates the figure |
| `Code/render_report.R` | Renders the final HTML report |
| `Output/` | Stores generated tables and figures |
| `Makefile` | Defines the workflow for generating the report |
| `report.Rmd` | R Markdown source file for the report |
| `renv.lock` | Records R package dependencies |
| `Dockerfile` | Contains instructions for building a Docker image |

## Cloning Repository and Navigating to Project DirectoryEnvironment
To clone the repository and navigate to the project director run `git clone smathew2003-byte/Final-Project`.

Navigate to the correct project directoy using `cd <...Final-Project>`.

## Restoring R Package Environment for Project 
To restore the project's R package environment, run `make install` in the terminal. This will install the package versions specified in `renv.lock`.

## Building the Report
To build the report, open a terminal in the main project directory and run `make`.

- The completed report will be saved as `report.html` in the report folder.
- To remove generated outputs, run `make clean` in the terminal.

## Building Docker Image and Running Docker Container
To build a Docker image, run `make project_image` in the terminal.

To run the container and generate the report, run `make docker-run` in the terminal. This will compile the generated report in the `report` directory.

The DockerHub image is publicly available on DockerHub: 
https://hub.docker.com/repository/docker/smathew2003/bacterial-coinfection/general



