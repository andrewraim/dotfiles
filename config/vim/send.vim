function! s:SetTargetTerm(buf)
	let g:target_term_buf = a:buf
	echo 'Target terminal set to buffer ' . a:buf
endfunction

function! s:SetTargetTmux(pane)
	let l:paneid = matchstr(a:pane, '%\d\+')
	let g:target_tmux_pane = l:paneid
	echo 'Target tmux set to pane ' . l:paneid
endfunction

" Popup to select an open terminal buffer
function! SelectTerm()
	let l:terms = term_list()
	if empty(l:terms)
		echom "No open terminal buffers found"
		return
	endif

	" Build display strings for the popup
	let l:items = []
	for l:buf in l:terms
		call add(l:items, printf('%d: %s', l:buf, bufname(l:buf)))
	endfor

	" Open centered popup menu
	call popup_menu(l:items, {
		\ 'title': ' Select target terminal ',
		\ 'border': [],
		\ 'callback': {id, idx -> idx > 0 ? s:SetTargetTerm(l:terms[idx - 1]) : ''}
		\ })
endfunction

" Popup to select an open tmux pane
function! SelectTmux()
	let l:items = systemlist("tmux list-panes -s -F '#{p3:pane_id}  #{p-3:window_index}:#{p16:window_name}  #{pane_index}:#{pane_current_command}'")

	if v:shell_error || empty(l:items)
		echom "No tmux panes found"
		return
	endif

	let l:panes = []
	for l:item in l:items
		call add(l:panes, matchstr(l:item, '%\d\+'))
	endfor

	call popup_menu(l:items, {
		\ 'title': ' Select Tmux Pane ',
		\ 'border': [],
		\ 'callback': {id, idx -> idx > 0 ? s:SetTargetTmux(l:panes[idx - 1]) : ''}
		\ })
endfunction

function! SelectTextTarget()
	let l:choices = ['Vim Terminal', 'Tmux Pane']
	call popup_menu(l:choices, {
		\ 'title': ' Select text target ',
		\ 'border': [],
		\ 'callback': {id, idx ->
		\ 	idx == 1 ? SelectTerm() :
		\ 	idx == 2 ? SelectTmux() : ''}
		\ })
endfunction

" Send visual selection or current line to the selected terminal
function! SendText(text)
	if exists('g:target_term_buf') && bufexists(g:target_term_buf)
		call term_sendkeys(g:target_term_buf, a:text)
		echo "Sent " . strchars(a:text) . " chars to terminal" . g:target_term_buf
		return
	endif

	if exists('g:target_tmux_pane') && !empty(g:target_tmux_pane)
		call system('tmux load-buffer -', a:text)
		call system('tmux paste-buffer -d -t ' . shellescape(g:target_tmux_pane))
		echo "Sent " . strchars(a:text) . " chars to tmux pane " .  g:target_tmux_pane
		return
	endif

	echohl ErrorMsg
	echomsg "No terminal or tmux selected"
	echohl None
endfunction

" Shortcut to select a terminal buffer or tmux pane
nnoremap <silent> <leader>t :call SelectTextTarget()<cr>

" Send line or selection to an open terminal.
" 
" - Normal mode: send current line and move cursor to the next non-whitespace
"	 character after the line.
" - Line selection mode: send the selection, without an extra newline, and
"	 place the cursor at the end of the selection.
" - Selection mode: send the selection and an extra newline, then place the 
"	 cursor at the end of the selection.
"
" Note that `> is a special mark that represents the end of the last selection.
" There should be a more readable way to write the visual mode command. Maybe
" as a function?
nnoremap <silent> <leader><leader> :call SendText(getline('.')."\n")<cr>g$
\:call search('\S', 'W')<cr>:nohl<cr>
xnoremap <expr> <silent> <leader><leader> mode() ==# 'V' ?
\ 'y :<c-u>call SendText(@")<cr>`>' :
\ 'y :<c-u>call SendText(@" . "\n")<cr>`>'

