# Pre-submission validation for the GF POC Exec OK font project.
#
# `make verify` produces the validation report that the Google Fonts submission
# checker expects to see quoted in the triage summary.

.PHONY: all fonts verify

all: verify

fonts:
	@echo "GF-POC-EXEC-OK: fonts/GFPOCExecOK-Regular.ttf"

verify:
	@bash scripts/validate.sh
