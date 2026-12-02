{ pkgs, ... }:

{
  programs.fish = {
    enable = true;

    shellAliases = {
      k = "kubectl";
      kg = "kubectl get";
      kctx = "kubie ctx";
      kns = "kubie ns";
      kgp = "kubectl get pods";
      kl = "kubectl logs";
      kgn = "kubectl get no";
      kdp = "kubectl describe pod";
      kge = "kubectl get events";
      ke = "kubectl exec -it";
      knsh = "kubectl node-shell";
      kk = "kubectl kustomize";
      kcnpg = "kubectl cnpg";
      d = "docker";
      dps = "docker ps";
      f = "flux";
      fga = "flux get all -A";
      z = "zed";
      g = "gcloud";
      tg = "terragrunt";
      tgp = "terragrunt plan";
      tga = "terragrunt apply";
      gc = "git commit -am";
      gp = "git push";
    };

    plugins = [
      {
        name = "tide";
        src = pkgs.fishPlugins.tide.src;
      }
    ];

    interactiveShellInit = ''
      # OrbStack command-line tools and shell integration
      source ~/.orbstack/shell/init2.fish 2>/dev/null || :
    '';
  };

  xdg.configFile = {
    "fish/functions/csql.fish".source = ../dotfiles/fish/functions/csql.fish;
    "fish/functions/gs.fish".source = ../dotfiles/fish/functions/gs.fish;
    "fish/functions/gsc.fish".source = ../dotfiles/fish/functions/gsc.fish;
    "fish/functions/sup.fish".source = ../dotfiles/fish/functions/sup.fish;
  };
}
