# Build the project. Run from the project root.

ENV_NAME = proj_03-environment

.PHONY: all env data test site clean

all: data test site

# Create the conda environment, or update it if it already exists
env:
	conda env update -n $(ENV_NAME) -f environment.yml --prune || conda env create -f environment.yml

# Check the zip, unzip the raw data (never overwrites existing files) and make it read-only
data:
	mkdir -p data/raw
	unzip -t data/data.zip
	unzip -n data/data.zip -d data/raw
	chmod a-w data/raw/*.csv

# Run the function tests
test:
	Rscript scripts/r/test_functions.R

# Run all notebooks in the order set in _quarto.yml, and build the site into _site/
# (nothing is published)
site:
	mkdir -p output/data output/figures
	quarto render

# Remove generated outputs; raw data is left alone
clean:
	rm -rf _site output/data/*.rds output/figures/*.png