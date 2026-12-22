PY ?= python

all: data audit report phase2 report2 phase3 report3

data:
	$(PY) -m taxidemand.fetch

audit:
	$(PY) -m taxidemand.run_all

report:
	$(PY) tools/render_pdf.py writeup/phase1_fa.md reports/phase1.pdf

phase2:
	$(PY) -m taxidemand.phase2

report2:
	$(PY) tools/render_pdf.py writeup/phase2_fa.md reports/phase2.pdf

phase3:
	$(PY) -m taxidemand.phase3

report3:
	$(PY) tools/render_pdf.py writeup/phase3_fa.md reports/phase3.pdf

.PHONY: all data audit report phase2 report2 phase3 report3
