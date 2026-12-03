{
  inputs,
  pkgs,
  system,
  ...
}:
let
  gitHooks = inputs.self.checks.${system}.git-hooks;

  jdk = pkgs.graalvmPackages.graalvm-ce;
in
pkgs.mkShell {
  packages = with pkgs; [
    jdk
    (maven.override { jdk_headless = jdk; })
    (gradle_9.override { java = jdk; })
  ];

  inherit (gitHooks) shellHook;
  buildInputs = gitHooks.enabledPackages;
}
