" FROM: https://github.com/michaeljsmith/vim-colours-dark-lord/

hi clear
set background=dark 

if exists("syntax_on")
  syntax reset
endif

let g:colors_name = "dark-lord"

hi Normal		guibg=NONE   	 	guifg=grey85
hi NonText		guibg=NONE	    	guifg=yellow3
hi Cursor		guibg=green2	 	guifg=black

hi Statement  						guifg=#a5d6a7			gui=none
hi Constant   						guifg=#fff2a5
hi String     						guifg=#ffa0a0
hi Character  						guifg=#ffa0a0
hi Comment    						guifg=#ffd65a
hi PreProc    						guifg=#ff7171
hi Special    						guifg=#ff9d23
hi Identifier 						guifg=#ea5252
hi Type								guifg=#ecceab			gui=none

hi link Function Identifier
hi link SpecialKey Comment
hi link Directory  Comment

hi Folded	 	guibg=grey45		guifg=grey90
hi Visual	 	guibg=fg			guifg=#d5e8e6			gui=reverse
hi Search	 	guibg=LightSkyBlue3 guifg=black				gui=none
hi IncSearch	guibg=blue			guifg=yellow			gui=bold
hi WarningMsg	guibg=GhostWhite	guifg=red				gui=bold
hi Error		guibg=red3
