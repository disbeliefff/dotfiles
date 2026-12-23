local common = require("custom_actions.common")

rex.action{
  name        = "pull_dotfiles",
  title       = "Pull Dotfiles",
  description = "Fast-forward pull the dotfiles repository.",
  category    = "Dotfiles",
  args        = { dir = "string?" },
  run         = function(ctx, args)
    return common.exec({ "git", "pull", "--ff-only" }, common.repo_dir(args), 25)
  end,
}

rex.action{
  name        = "push_dotfiles",
  title       = "Push Dotfiles",
  description = "Commit configuration changes and push the dotfiles repository.",
  category    = "Dotfiles",
  args        = { dir = "string?" },
  run         = function(ctx, args)
    return common.exec({ "make", "push" }, common.repo_dir(args), 25)
  end,
}
