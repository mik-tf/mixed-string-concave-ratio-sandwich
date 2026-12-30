PYTHON ?= python3
MDTEXPDF ?= mdtexpdf
PAPER_PDF := mixed-string-concave-ratio-sandwich.pdf

.PHONY: all check verify figures pdf lean lean-audit sums verify-sums clean

all: check figures pdf

check:
	@mkdir -p results
	$(PYTHON) -B code/verify_sandwich_and_identities.py > results/verify_sandwich_and_identities.txt
	@tail -n 1 results/verify_sandwich_and_identities.txt
	$(PYTHON) -B code/verify_boundary_scan.py > results/boundary_scan.txt
	@tail -n 1 results/boundary_scan.txt

verify: check

figures:
	$(PYTHON) -B code/generate_figures.py

pdf: $(PAPER_PDF) intro/intro.pdf

$(PAPER_PDF): paper.md $(wildcard figures/*.png)
	$(MDTEXPDF) convert --read-metadata $< $@

intro/intro.pdf: intro/intro.md $(wildcard figures/*.png)
	cd intro && $(MDTEXPDF) convert --read-metadata intro.md intro.pdf

# Needs elan. Fetches the Mathlib cache, then builds and audits the project.
lean:
	cd lean && lake exe cache get && lake build

lean-audit:
	cd lean && lake build && lake env lean AxiomsCheck.lean && lake env leanchecker MixedStringConcaveRatioSandwich.Core && lake env leanchecker MixedStringConcaveRatioSandwich.EnergyAndGreen

sums:
	find README.md paper.md $(PAPER_PDF) intro code figures lean/MixedStringConcaveRatioSandwich lean/MixedStringConcaveRatioSandwich.lean lean/Challenge.lean lean/AxiomsCheck.lean lean/lakefile.lean lean/lean-toolchain lean/lake-manifest.json lean/README.md results PROVENANCE.md CITATION.cff LICENSE LICENSE-paper.md Makefile -maxdepth 2 -type f ! -name SHA256SUMS ! -name '*.pyc' | LC_ALL=C sort | xargs sha256sum > results/SHA256SUMS

verify-sums:
	sha256sum -c --quiet results/SHA256SUMS

clean:
	rm -f $(PAPER_PDF) intro/intro.pdf
