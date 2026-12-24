" This doesn't quite work yet, but it should make a popup menu to select the
" type of code block to make
"vnoremap <leader>mc :call MarkdownBlockType()<cr>
function! MarkdownBlockType() abort
	function! MenuHandler(id, idx)
		if a:idx < 0
			return
		endif

		let value = ""
		if a:idx > 1
			let value = getbufline(winbufnr(a:id), a:idx)[0]
		endif

		execute "c[\<c-r>\"]\<esc>"

		"execute "c" . '```'
		"execute "normal! c" . '\`\`\`'
		"execute "normal! c"
		"execute "echo \`\`\`\n"
		"execute "echo \`\`\`\n"

		"echom 'idx is '.a:idx
		"execute printf("c ```%s\<cr><c-r>\"\<cr>```\<cr>", value)
		"execute printf("c %s%s", '```', '<esc>')
		"execute printf("command! echom 'Good Job %s", '<cr>')
		"echom 'Good Job'
		"execute 'c```\<cr>\<c-r>\"```\<cr>\<esc>'

		"echom getreg('""')
		"execute '<esc>'
		"execute "normal! c " . '```'. expand('<cr>').getreg('""').expand('<cr>').'```'.expand('<cr>')
	endfunction

	let items = ['<None>', '{}', '{r}', '{python}', '{julia}', '{latex}']

	let args = #{
	\ title: 'Code Block Type',
	\ callback: 'MenuHandler'
	\}

	call popup_menu(items, args)
	return "abcdef"
endfunction

