VENV_DIR := .venv

.PHONY: venv clean

venv:
	python3 -m venv $(VENV_DIR)

clean:
	rm -rf $(VENV_DIR)

update:
	$(VENV_DIR)/bin/pip install -r requirements.txt