if exists("g:loaded_claude_vim")
    finish
endif
let g:loaded_claude_vim = 1

nnoremap <silent> <leader>c <cmd>lua require("claude").toggle()<cr>
