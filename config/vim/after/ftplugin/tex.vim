" Compile with latexmk (runs asynchronously in the background)
"function! s:CompileTex() abort
"	write
"	let l:tex = expand('%:p')
"	echom 'Compiling ' . expand('%:t') . '...'
"	call job_start(['latexmk', '-pdf', '-synctex=1', '-interaction=nonstopmode', l:tex], {
"				\ 'exit_cb': {job, status -> execute(status == 0 ? 'echom "Compile finished."' : 'echohl ErrorMsg | echom "Compile failed!" | echohl None')}
"				\ })
"endfunction

"function! s:CompileTex() abort
"	write
"	let l:tex = expand('%:p')
"	let l:cmd = ['latexmk', '-pdf', '-synctex=1', '-interaction=nonstopmode', l:tex]
"
"	" Reuse the existing compile terminal buffer if it is still open
"	let l:buf = bufnr('latexmk-build')
"	if l:buf != -1
"		execute 'silent! bwipeout! ' . l:buf
"	endif
"
"	" Open a 12-line bottom terminal split and return cursor to the .tex file
"	belowright term ++rows=12
"	call term_start(l:cmd, #{curwin: 1, term_name: 'latexmk-build'})
"	wincmd p
"endfunction

function! s:CompileTex() abort
	write
	let l:tex = expand('%:p')
	let l:cmd = ['latexmk', '-pdf', '-synctex=1', '-interaction=nonstopmode', l:tex]

	" Close any previous build terminal buffer (even if a job was still running)
	let l:buf = bufnr('latexmk-build')
	if l:buf != -1
		if term_getstatus(l:buf) ==# 'running'
			call job_stop(term_getjob(l:buf))
		endif
		execute 'silent! bwipeout! ' . l:buf
	endif

	" Open an empty 12-line bottom split and run latexmk inside it
	belowright 12new
	call term_start(l:cmd, #{curwin: 1, term_name: 'latexmk-build'})

	" Return focus to the tex file
	" wincmd p
endfunction

" View PDF in qpdfview
function! s:ViewQpdfview() abort
	let l:pdf = expand('%:p:r') . '.pdf'
	call job_start(['qpdfview', '--unique', l:pdf])
endfunction

" Forward search in qpdfview
function! s:ForwardSearchQpdfview() abort
	let l:pdf = expand('%:p:r') . '.pdf'
	let l:tex = expand('%:p')
	let l:line = line('.')
	let l:col = col('.')
	let l:target = l:pdf . '#src:' . l:tex . ':' . l:line . ':' . l:col
	call job_start(['qpdfview', '--unique', l:target])
endfunction

" Popup Menu Callback & Launcher
function! s:TexMenuCallback(id, result) abort
	if a:result == 1
		call s:CompileTex()
	elseif a:result == 2
		call s:ViewQpdfview()
	elseif a:result == 3
		call s:ForwardSearchQpdfview()
	endif
endfunction

function! s:TexPopupMenu() abort
	let l:items = [
		\ '1. Compile (latexmk)',
		\ '2. View PDF (qpdfview)',
		\ '3. Forward Search (qpdfview)',
		\ ]
	call popup_menu(l:items, #{
		\ title: ' LaTeX Actions ',
		\ callback: function('s:TexMenuCallback'),
		\ border: [],
		\ padding: [0,0,0,0],
		\ })
endfunction

" Map to <leader>l in .tex buffers
nnoremap <buffer> <silent> <leader>l :call <sid>TexPopupMenu()<cr>

