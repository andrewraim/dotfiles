DEST := $(HOME)/.config/bash

SOURCES := aliases apps bashrc binds functions prompt settings

.PHONY: install

install:
	mkdir -p $(DEST)
	cp $(SOURCES) $(DEST)/
	cp dot-bashrc $(HOME)/.bashrc
	cp dot-bash_profile $(HOME)/.bash_profile

