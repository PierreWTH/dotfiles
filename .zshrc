# p10k instant prompt
if [[ -r "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh" ]]; then
  source "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh"
fi

export EDITOR=nvim

# Completion (dump kept in cache to not pollute home directory)
[[ -d ~/.cache/zsh ]] || mkdir -p ~/.cache/zsh
autoload -Uz compinit && compinit -d ~/.cache/zsh/zcompdump

# Zsh autosuggestion
source $HOMEBREW_PREFIX/share/zsh-autosuggestions/zsh-autosuggestions.zsh

# p10k theme and config
source $HOMEBREW_PREFIX/share/powerlevel10k/powerlevel10k.zsh-theme
[[ ! -f ~/.config/zsh/.p10k.zsh ]] || source ~/.config/zsh/.p10k.zsh

# SSH
alias s="ssh"

# Security labs

KALI_VMX="$HOME/VirtualMachine/Kali_ARM.vmwarevm/Kali_ARM.vmx"

lab() {
  # vmrun doesn't tell Fusion's helper services where the app is, so they print LocationGetRoot errors
  VMWARE_LOCATION_ROOT_FULLPATH="/Applications/VMware Fusion.app" vmrun start "$KALI_VMX" nogui
  ssh -D 1080 pwth@"$(vmrun getGuestIPAddress "$KALI_VMX" -wait)"
}

alias labstop='vmrun suspend "$KALI_VMX"'
alias htb-ff='open -na "Zen" --args -P HTB'
eval "$(fnm env --use-on-cd --shell zsh)"

# npm cache hors du home
export npm_config_cache="$HOME/Library/Caches/npm"
