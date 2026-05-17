source ~/.config/zsh/alias.zsh
source ~/.config/zsh/executables.zsh
source ~/.config/zsh/prompt.zsh
source ~/.config/zsh/fzf.zsh
source ~/.config/zsh/history.zsh
source ~/.config/zsh/plugins.zsh

export PATH="$HOME/.local/bin:$PATH"
export PATH="$PATH:/mnt/c/Users/kh2510/AppData/Local/Microsoft/WinGet/Packages/equalsraf.win32yank_Microsoft.Winget.Source_8wekyb3d8bbwe"
export PATH="$HOME/.npm-global/bin:$PATH"
export BROWSER=wslview
export PATH="$HOME/.cargo/bin:$PATH"
export PATH="$HOME/scripts:$PATH"
export PATH=$PATH:/usr/local/go/bin
export GOPATH=$HOME/go
export PATH=$PATH:$GOPATH/bin

export NVM_DIR="$HOME/.nvm"
[ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"  # This loads nvm
[ -s "$NVM_DIR/bash_completion" ] && \. "$NVM_DIR/bash_completion"  # This loads nvm bash_completion
