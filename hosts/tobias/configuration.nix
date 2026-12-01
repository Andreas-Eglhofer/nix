{ lib, ... }:

{
imports = [
./hardware-configuration.nix
./graphics.nix
./networking.nix
];

nixpkgs.config.allowUnfreePredicate = pkg:
builtins.elem (lib.getName pkg) [
"nvidia-x11"
"mathematica"
];

networking.hostName = "tobias";

time.timeZone = "America/New_York";
i18n.defaultLocale = "en_US.UTF-8";

console.keyMap = "us";

networking.firewall.enable = true;

users.users.andreas = {
isNormalUser = true;
extraGroups = [
"wheel"
"networkmanager"
"docker"
];
};

virtualisation.docker.enable = true;
security.sudo.wheelNeedsPassword = true;
security.rtkit.enable = true;

boot.loader.systemd-boot.enable = true;
boot.loader.efi.canTouchEfiVariables = true;

nix.settings.experimental-features = [
"nix-command"
"flakes"
];

programs.sway = {
enable = true;
xwayland.enable = true;
extraPackages = [ ];
};

services.pipewire = {
enable = true;
alsa.enable = true;
pulse.enable = true;
wireplumber.enable = true;
};

hardware.enableRedistributableFirmware = true;

services.power-profiles-daemon.enable = true;

services.logind.settings.Login = {
HandleLidSwitch = "suspend";
HandleLidSwitchExternalPower = "suspend";
HandleLidSwitchDocked = "ignore";
};

hardware.bluetooth = {
enable = true;
powerOnBoot = true;
};

services.upower.enable = true;

programs.nix-ld.enable = true;


system.stateVersion = "26.05";
}
