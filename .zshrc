
# Interactive shell
HISTFILE=~/.zsh_history
HISTSIZE=5000
SAVEHIST=5000
setopt HIST_IGNORE_DUPS SHARE_HISTORY
bindkey -e
autoload -Uz compinit
compinit

# Prompt and suggestions
eval "$(starship init zsh)"
source /usr/share/zsh/plugins/zsh-autosuggestions/zsh-autosuggestions.zsh
source /usr/share/zsh/plugins/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh


# Inline AI command suggestions
export PATH="$HOME/.local/bin:$PATH"
ask-ai-command() {
  [[ -n $BUFFER ]] || return
  local reply
  local -a lines
  {
    printf "\033[3 q" > /dev/tty
  reply=$(cd ~/.cache/copilot-command-ask && copilot -s -p "Translate this request into one Arch Linux Zsh command. Do not run anything. Return exactly two plain lines: COMMAND: followed by the command, then WHY: followed by one short explanation including any destructive consequences. No Markdown. Request: $BUFFER" --deny-tool=shell --deny-tool=write --deny-tool=read --disable-builtin-mcps --no-ask-user 2>/dev/null) || { zle -M 'AI unavailable; text preserved.'; return 1; }
  } always {
    printf "\033[0 q" > /dev/tty
  }
  lines=("${(@f)reply}")
  if [[ ${#lines} -ne 2 || ${lines[1]} != 'COMMAND: '* || ${lines[2]} != 'WHY: '* || ${lines[1]} == *[[:cntrl:]]* || ${lines[2]} == *[[:cntrl:]]* ]]; then
    zle -M 'No valid suggestion; text preserved.'
    return 1
  fi
  BUFFER=${lines[1]#COMMAND: }
  CURSOR=$#BUFFER
  zle -M "ℹ ${lines[2]#WHY: }"
}
zle -N ask-ai-command
bindkey '^[[13;5u' ask-ai-command
