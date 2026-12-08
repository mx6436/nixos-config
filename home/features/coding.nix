{
  pkgs,
  ...
}:

let
  agentRuntime = with pkgs; [
    nodejs_latest
    python3
    pyright
  ];

  withAgentRuntime =
    pkg:
    pkgs.runCommandLocal "${pkg.name}-with-runtime" { nativeBuildInputs = [ pkgs.makeWrapper ]; } ''
      mkdir -p $out/bin
      makeWrapper ${pkgs.lib.getExe pkg} $out/bin/${pkg.meta.mainProgram} \
        --prefix PATH : ${pkgs.lib.makeBinPath agentRuntime}
    '';

  lspTools = with pkgs; [
    bash-language-server
    fish-lsp
    golangci-lint
    golangci-lint-langserver
    lua-language-server
    nil
    nixd
    nixfmt
    systemd-language-server
    vscode-json-languageserver
    yaml-language-server
  ];
in

{
  home.packages = with pkgs; [
    (withAgentRuntime claude-code)
    (withAgentRuntime pi-coding-agent)
  ];

  programs.direnv = {
    enable = true;
    enableFishIntegration = true;
    silent = true;
  };

  programs.helix = {
    enable = true;
    settings = {
      theme = "catppuccin_mocha";
      editor."soft-wrap".enable = true;
    };
    extraPackages = lspTools;
    languages.language = [
      {
        name = "nix";
        auto-format = true;
      }
    ];
  };

  programs.vscode = {
    enable = true;
    package = pkgs.vscode.fhsWithPackages (
      ps: with ps; [
        nixd
        nixfmt
        # maa-support-extension dependencies
        pipewire
        libei
      ]
    );
  };

  home.sessionVariables = {
    NIXOS_OZONE_WL = "1"; # Wayland support for vscode
  };
}
