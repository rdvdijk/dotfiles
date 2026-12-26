alias ls='ls --color=auto'
alias l='ls -al'
alias mv='mv -i'
alias vim='nvim'

# audio tools
alias fb='flac --best --delete-input-file *.wav'
alias sbe='shnlen *.flac'
alias sbefix="shnfix -o 'flac flac --best -o %f -' *.flac"
alias cds='source /home/rustradio/radio/rust-radio-scripts/cd-show.sh'
