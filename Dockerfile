
FROM rocker/tidyverse:4.5.1 AS base

# Create project directory
RUN mkdir -p /home/rstudio/project
WORKDIR /home/rstudio/project

# Install required Linux system dependencies
RUN apt-get update && apt-get install -y --no-install-recommends \
    cmake \
    libnode-dev \
    libuv1-dev \
    && rm -rf /var/lib/apt/lists/*

# Copy renv configuration files
COPY renv.lock renv.lock
COPY .Rprofile .Rprofile
COPY renv/ renv/

# Restore project dependencies
RUN Rscript -e "renv::restore(prompt = FALSE)"

# Copy the remaining project files
COPY . .

# Run the report
CMD ["make", "report.html"]
