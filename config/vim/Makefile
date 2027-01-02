VIM := $(HOME)/.vim

SOURCES := vimrc completion.vim editor.vim keybinds.vim status.vim st.vim \
	theme.vim send.vim plugin.vim outline.vim

.PHONY: install

install:
	mkdir -p $(VIM)
	cp $(SOURCES) $(VIM)/
	cp -r $(SOURCES)/after $(VIM)/


