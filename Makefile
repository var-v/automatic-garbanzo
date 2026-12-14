# Build the project. Run from the project root.

.PHONY: all data test notebooks site clean

all: data test notebooks site

# Unzip the raw data (never overwrites existing files) and make it read-only
data:
	mkdir -p data/raw
	unzip -n data/data.zip -d data/raw
	chmod a-w data/raw/*.csv

# Run the function tests
test:
	Rscript scripts/r/test_functions.R

# Run the notebooks in order; each saves results for the next
notebooks:
	mkdir -p output/data output/figures
	quarto render quarto_docs/clean.qmd
	quarto render quarto_docs/aggregate.qmd
	quarto render quarto_docs/plot.qmd
	quarto render quarto_docs/analyze.qmd

# Build the website into _site/ (nothing is published)
site:
	quarto render

# Remove generated outputs; raw data is left alone
clean:
	rm -rf _site output/data/*.rds output/figures/*.png
