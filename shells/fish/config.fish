if test -d /usr/local/bin
  set -g -x PATH /usr/local/bin $PATH
end

if test -d $HOME/.local/bin
  set -g -x PATH $HOME/.local/bin $PATH
end

# Homebrew wraps gem-based formulae in a shim that exports GEM_HOME pointing
# into the Cellar. tmuxinator is one of them, and since it is what starts the
# tmux server, every pane -- and every editor launched from a pane -- inherits
# it. Left in place, `gem` and every gem binstub resolve against that formula's
# vendored gems instead of ours. Drop it; nothing here wants a Cellar GEM_HOME.
if set -q GEM_HOME; and string match -q '*/Cellar/*' -- $GEM_HOME
  set -e GEM_HOME
end

if test -d /usr/local/opt/ruby/bin
  set -g -x PATH /usr/local/opt/ruby/bin $PATH
end

if test -d /usr/local/lib/ruby/gems/2.6.0/bin
  set -g -x PATH /usr/local/lib/ruby/gems/2.6.0/bin $PATH
end

if test -d /home/hmartin/Documents/workspace/puppet-editor-services
  set -g -x PATH /home/hmartin/Documents/workspace/puppet-editor-services $PATH
end

set -g -x PATH $PATH (ruby -e 'print Gem.user_dir')/bin

set -g -x fish_greeting ''

# Tide theme
set -g tide_git_icon ''

# enable vi mode
# set -g fish_key_bindings fish_vi_key_bindings

set -g theme_nerd_fonts no
set -g FZF_DEFAULT_COMMAND 'rg --files --hidden --follow --glob "!.git/*"'
set -g FZF_FIND_FILE_COMMAND "rg --files --hidden --follow --glob '!.git/*'"
set -g -x EDITOR "vim"
set -g -x BROWSER "google-chrome-stable"
if test "$TERM" = "xterm-termite"
  set -g -x TERM "xterm-256color"
end

for repo in (/bin/ls -1 ~/Documents/workspace)
  alias $repo "tmuxinator dev $repo"
end

source ~/.config/fish/abbr.fish

if [ -f ~/.config/fish/aliases.fish ]
  source ~/.config/fish/aliases.fish
end

if [ -f ~/.config/fish/completions/pass.fish ]
  source ~/.config/fish/completions/pass.fish
end

# sudo bangbang
function sudobangbang --on-event fish_postexec
    abbr !! sudo $argv[1]
end

if type -q neofetch
  function fish_greeting
    neofetch
  end
end

# Scaleway CLI autocomplete initialization.
eval (scw autocomplete script shell=fish)

# Google Cloud SDK
if test -f /opt/homebrew/share/google-cloud-sdk/path.fish.inc
  source /opt/homebrew/share/google-cloud-sdk/path.fish.inc
end

# Vault Kosmos
set -gx VAULT_ADDR https://vault.kosmos.fr
