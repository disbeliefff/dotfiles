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
      kvs = "kubectl view-secret";
      d = "docker";
      dps = "docker ps";
      f = "flux";
      fga = "flux get all -A";
      z = "zed";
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
  };

  xdg.configFile = {
    "fish/functions/csql.fish".source = ../dotfiles/fish/functions/csql.fish;
    "fish/functions/gs.fish".source = ../dotfiles/fish/functions/gs.fish;
    "fish/functions/gsc.fish".source = ../dotfiles/fish/functions/gsc.fish;
    "fish/functions/lsblk.fish".source = ../dotfiles/fish/functions/lsblk.fish;
    "fish/functions/sup.fish".source = ../dotfiles/fish/functions/sup.fish;
  };
}
