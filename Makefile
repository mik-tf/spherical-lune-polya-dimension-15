PYTHON ?= python3
MDTEXPDF ?= mdtexpdf
PAPER_PDF := spherical-lune-polya-dimension-15.pdf
PUBLIC_INPUTS := README.md Makefile PROVENANCE.md paper.md $(PAPER_PDF) \
	intro/intro.md intro/intro.pdf intro/figures/fig1_lune_geometry_and_threshold.pdf \
	figures/make_figures.py figures/fig1_lune_phase_diagram.pdf figures/fig2_dirichlet_vs_neumann.pdf \
	code/requirements.txt code/verify_lunes.py \
	lean/AxiomsCheck.lean lean/SphericalLunes.lean lean/lakefile.toml lean/lean-toolchain lean/lake-manifest.json \
	lean/SphericalLunes/Assembly.lean lean/SphericalLunes/Basic.lean lean/SphericalLunes/DimensionBreak.lean \
	lean/SphericalLunes/DirichletCertificates.lean lean/SphericalLunes/Neumann.lean \
	results/verify_lunes.txt results/verify_mpmath.txt results/verify_sabotage.txt results/lean_check.txt results/boundary_scan.txt

.PHONY: all check mpmath sabotage figures pdf lean sums verify-sums clean

all: check mpmath sabotage figures pdf

check:
	@mkdir -p results
	$(PYTHON) -I code/verify_lunes.py --exact > results/verify_lunes.txt || { rm -f results/verify_lunes.txt; exit 1; }
	@tail -n 5 results/verify_lunes.txt

mpmath:
	@mkdir -p results
	$(PYTHON) -I code/verify_lunes.py --mpmath > results/verify_mpmath.txt || { rm -f results/verify_mpmath.txt; exit 1; }
	@tail -n 5 results/verify_mpmath.txt

sabotage:
	@mkdir -p results
	$(PYTHON) -I code/verify_lunes.py --sabotage > results/verify_sabotage.txt || { rm -f results/verify_sabotage.txt; exit 1; }
	@tail -n 3 results/verify_sabotage.txt

figures:
	$(PYTHON) -I figures/make_figures.py

pdf: $(PAPER_PDF) intro/intro.pdf

$(PAPER_PDF): paper.md $(wildcard figures/*.pdf)
	$(MDTEXPDF) convert --read-metadata $< $@

intro/intro.pdf: intro/intro.md $(wildcard intro/figures/*.pdf)
	cd intro && $(MDTEXPDF) convert --read-metadata intro.md intro.pdf

lean:
	cd lean && lake build && lake env lean AxiomsCheck.lean && lake env leanchecker SphericalLunes

sums:
	printf '%s\n' $(PUBLIC_INPUTS) | LC_ALL=C sort | xargs sha256sum > results/SHA256SUMS

verify-sums:
	sha256sum -c --quiet results/SHA256SUMS

clean:
	rm -f $(PAPER_PDF) intro/intro.pdf
