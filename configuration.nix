{ config, pkgs, lib, zen-browser, ... }:

{
  imports = [
    ./hardware-configuration.nix
  ];

  home-manager.backupFileExtension = "backup";

  nix.settings.experimental-features = [ "nix-command" "flakes" ];

  nix.gc = {
    automatic = true;
    dates = "daily";
    options = "--delete-older-than 14d";
  };

  nixpkgs.config.allowUnfree = true;

  nixpkgs.overlays = [
    (final: prev: {
      xrdb = prev.xorg.xrdb;
    })
  ];

  environment.systemPackages = with pkgs;
    import ./packages.nix { inherit pkgs; } ++ [
      zen-browser.packages.x86_64-linux.default
    ];

  environment.pathsToLink = [ "/share/gsettings-schemas" ];

  # Utilisateurs
  users.users.nono = {
    isNormalUser = true;
    description = "Nono";
    extraGroups = [ "networkmanager" "wheel" "video" ];
    initialPassword = "arch";
    useDefaultShell = true;
    shell = pkgs.zsh;
  };

  users.defaultUserShell = pkgs.zsh;
  system.userActivationScripts.zshrc = "touch .zshrc";

  security.sudo.extraRules = [
    {
      users = [ "nono" ];
      commands = [
        {
          command = "ALL";
          options = [ "NOPASSWD" ];
        }
      ];
    }
  ];

  services.logind.settings.Login = {
    HandlePowerKey = "ignore";
  };

  # Programmes
  programs.zsh.enable = true;
  programs.dconf.enable = true;
  programs.firefox.enable = true;

  # Home Manager
  home-manager.useGlobalPkgs = true;
  home-manager.useUserPackages = true;
  home-manager.users.nono = {
    imports = [ ./home.nix ];
  };

  # Bureau et affichage
  services.xserver.enable = true;
  services.displayManager.gdm.enable = true;
  services.desktopManager.gnome.enable = true;

  programs.hyprland = {
    enable = true;
    withUWSM = true;
    xwayland.enable = true;
  };

  xdg.portal = {
    enable = true;
    extraPortals = with pkgs; [ xdg-desktop-portal-gtk ];
  };

  services.xserver.xkb = {
    layout = "fr";
    variant = "";
  };

  # Polices
  fonts.packages = with pkgs; [
    udev-gothic-nf
    noto-fonts
    liberation_ttf
  ];

  fonts.fontconfig = {
    enable = true;
    hinting.style = "slight";
    subpixel.rgba = "rgb";
  };

  # Réseau
  networking.hostName = "nono";
  networking.networkmanager = {
    enable = true;
    wifi.powersave = false;
  };

  # Heure et langue
  time.timeZone = "Europe/Paris";

  i18n.defaultLocale = "fr_FR.UTF-8";
  i18n.extraLocaleSettings = {
    LC_ADDRESS = "fr_FR.UTF-8";
    LC_IDENTIFICATION = "fr_FR.UTF-8";
    LC_MEASUREMENT = "fr_FR.UTF-8";
    LC_MONETARY = "fr_FR.UTF-8";
    LC_NAME = "fr_FR.UTF-8";
    LC_NUMERIC = "fr_FR.UTF-8";
    LC_PAPER = "fr_FR.UTF-8";
    LC_TELEPHONE = "fr_FR.UTF-8";
    LC_TIME = "fr_FR.UTF-8";
  };

  # Audio
  services.pulseaudio.enable = false;
  security.rtkit.enable = true;
  services.pipewire = {
    enable = true;
    alsa.enable = true;
    alsa.support32Bit = true;
    pulse.enable = true;
  };

  services.blueman.enable = true;
  services.printing.enable = true;
  services.openssh.enable = true;
  services.flatpak.enable = true;
  services.power-profiles-daemon.enable = true;

  # GPU Intel
  hardware.graphics.enable = true;

  # Boot
  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;
  boot.kernelPackages = pkgs.linuxPackages_latest;
  boot.consoleLogLevel = 0;
  boot.initrd.verbose = false;
  boot.kernelParams = [
    "quiet"
    "splash"
    "loglevel=3"
    "rd.udev.log_level=3"
  ];

  hardware.cpu.intel.updateMicrocode = true;

  system.stateVersion = "25.11";
}
