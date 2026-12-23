require("custom_actions.dotfiles")
require("custom_actions.nix")

rex.bind("shift+cmd+p", "pull_dotfiles")
rex.bind("shift+cmd+u", "push_dotfiles")
rex.bind("shift+cmd+n", "nix_sync")
