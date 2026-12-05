" The st terminal sends a certain set of Ctrl-arrow sequences which
" seem to work as expected with other applications, but not Vim. The following
" helps to fix it here. See: <https://unix.stackexchange.com/q/1709>.
map <esc>[1;5A <c-up>
map <esc>[1;5B <c-down>
map <esc>[1;5D <c-left>
map <esc>[1;5C <c-right>
map! <esc>[1;5A <c-Up>
map! <esc>[1;5B <c-Down>
map! <esc>[1;5D <c-Left>
map! <esc>[1;5C <c-Right>

