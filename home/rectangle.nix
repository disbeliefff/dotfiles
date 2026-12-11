{ ... }:

{
  # Keep Rectangle running: start at login and relaunch whenever it exits.
  # `open -W` blocks for the app's lifetime, so KeepAlive restarts the job,
  # while still reusing an already running instance instead of spawning another.
  launchd.agents.rectangle = {
    enable = true;
    config = {
      ProgramArguments = [
        "/usr/bin/open"
        "-W"
        "-a"
        "/Applications/Rectangle.app"
      ];
      RunAtLoad = true;
      KeepAlive = true;
    };
  };
}
