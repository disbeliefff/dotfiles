local common = require("custom_actions.common")

rex.action{
  name        = "nix_sync",
  title       = "Nix Sync",
  description = "Apply the Nix configuration, commit changes, and push.",
  category    = "Nix",
  args        = { dir = "string?" },
  run         = function(ctx, args)
    local w, err = rex.session.new_window{
      window_label = "Nix Sync",
      layout = rex.layout.block{
        flavor  = "com.superlogical.terminal.shell",
        label   = "make sync",
        options = {
          command = { "make", "sync" },
          cwd     = common.repo_dir(args),
          exit    = { on_completion = false },
        },
      },
    }
    if w == nil then error(err, 0) end
    return { window_id = w.window_id, block_id = w.block_ids[1] }
  end,
}
