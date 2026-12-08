{
  inputs,
  pkgs,
  ...
}: {
  imports = [
    inputs.luciole.homeModules.default

    ./applications/goxlr.nix
    ./applications/hyprland.nix
    ./applications/hyprlock.nix
    ./applications/mako.nix
    ./applications/sway.nix
    ./applications/waybar.nix

    ../common/applications/blender.nix
    ../common/applications/btop.nix
    # ../common/applications/houdini.nix
    ../common/applications/jellyfin-rpc.nix
    ../common/applications/kitty.nix
    ../common/applications/mpd.nix
    ../common/applications/mpv.nix
    ../common/applications/obs.nix
    ../common/applications/retroarch.nix
    ../common/applications/rofi.nix
    ../common/applications/steam.nix
    ../common/applications/vscode.nix
    ../common/applications/zsh.nix
  ];

  zsh.promptColor = "red";

  home = {
    username = "rekyuu";
    homeDirectory = "/home/rekyuu";

    pointerCursor = {
      enable = true;

      gtk.enable = true;
      # x11.enable = true;

      name = "Bibata-Modern-Classic";
      size = 24;
      package = pkgs.bibata-cursors;
    };
  };

  gtk = {
    enable = true;

    theme = {
      name = "Adwaita-dark";
      package = pkgs.gnome-themes-extra;
    };

    gtk4 = {
      theme = null;
      extraConfig = {
        gtk-application-prefer-dark-theme = 1;
      };
    };
  };

  qt = {
    enable = true;
    platformTheme.name = "adwaita";
    style = {
      name = "adwaita-dark";
    };
  };

  dconf.settings = {
    "org/gtk/settings/file-chooser" = {
      sort-directories-first = true;
    };

    "org/gnome/desktop/interface" = {
      color-scheme = "prefer-dark";
    };
  };

  home.packages = with pkgs; [
    adwaita-icon-theme
    # anki
    archipelago
    audacity
    # banjorecomp
    baobab
    bc
    bottles
    bruno
    cantata
    chatterino7
    # seems broken, using flatpak for now
    # cinny-desktop
    comma
    davinci-resolve-studio
    dconf
    direnv
    discord
    dolphin-emu
    dusklight
    easytag
    efibootmgr
    element-desktop
    feh
    ffmpeg_7-full
    firefox
    flatpak
    fluffychat
    freerdp
    font-manager
    gamemode
    gamescope
    gammastep
    (callPackage ../../pkgs/gdown {})
    glaxnimate
    gimp
    gnome-calculator
    gnome-clocks
    gnome-software
    gnome-sound-recorder
    godotPackages_4_3.godot
    godotPackages_4_3.godot-mono
    godotPackages_4_3.export-template
    godotPackages_4_3.export-template-mono
    # godot
    # godot-mono
    # godotPackages.export-template
    # godotPackages.export-template-mono
    grimoire-deadlock
    halloy
    imagemagick
    iotop
    jellyfin-desktop
    # jetbrains.clion
    jetbrains.datagrip
    # jetbrains.idea
    jetbrains.pycharm
    jetbrains.rider
    # jetbrains.webstorm
    jq
    kdePackages.kdenlive
    kdiskmark
    kubectl
    kubernetes-helm
    libnotify
    libreoffice-qt
    libwebp
    lm_sensors
    lsof
    lutris
    me3
    nautilus
    networkmanagerapplet
    networkmanager-openvpn
    nix-direnv
    mpc
    mkvtoolnix
    nil
    nix-index
    nix-init
    nomacs
    # (callPackage ../../pkgs/ntsc-rs {})
    obsidian
    openrct2
    openssl
    openttd-jgrpp
    p7zip
    pavucontrol
    pomodoro-gtk
    prismlauncher # minecraft
    protonplus
    protontricks
    protonup-qt
    python3
    r2modman
    rawtherapee
    rclone
    rpi-imager
    rsgain
    runelite
    screen
    seahorse
    sl
    sm64coopdx
    streamlink
    telegram-desktop
    terraform
    transmission_4-qt
    ungoogled-chromium
    unityhub
    unrar
    vesktop
    viewnior
    vintagestory
    vlc
    # nur.repos.ataraxiasjel.waydroid-script
    unstable.waypaper
    wayvr
    (wineWow64Packages.full.override {
      wineRelease = "staging";
      mingwSupport = true;
    })
    winetricks
    wl-color-picker
    wl-mirror
    # (callPackage ../../pkgs/wl_shimeji {})
    yt-dlp
    (buildEnv { name = "scripts"; paths = [ ../../scripts ]; })
  ];

  programs = {
    bash.enable = true;

    git = {
      enable = true;
      lfs.enable = true;
      settings = {
        user.name = "rekyuu";
        init.defaultBranch = "main";
        commit.gpgsign = true;
      };
    };

    home-manager.enable = true;

    luciole = {
      enable = true;

      settings = {
        browser = {
          view_mode = "list";
          remember_folder_views = true;
          show_hidden = true;
          always_show_tab_bar = false;
          show_sidebar_button = false;
          show_parent_button = false;
          operations_button = "busy";
          color_scheme = "dark";
          always_show_full_path = true;
          single_click_location_edit = true;
          terminal_command = "kitty";
          show_preview = false;
          chooser_show_preview = true;
          chooser_show_hidden = true;
          thumbnail_policy = "all";
        };
      };
    };
  };

  nix.gc = {
    automatic = true;
    dates = "weekly";
    options = "--delete-older-than 30d";
  };

  home.file = {
    face = {
      source = ../common/static/face.png;
      target = ".face";
    };

    dxvk = {
      source = ./static/dxvk.conf;
      target = "dxvk.conf";
    };
  };

  home.sessionPath = [ ];

  home.sessionVariables = {
    _JAVA_AWT_WM_NONREPARENTING = "1";
  };

  xdg = {
    desktopEntries = {
      viewnior = {
        name = "viewnior";
        exec = "${pkgs.viewnior}/bin/viewnior";
      };
    };

    mimeApps = {
      enable = true;
      defaultApplications = {
        "application/x-blender" = [ "blender.desktop" ];
        "audio/basic" = [ "mpv.desktop" ];
        "audio/flac" = [ "mpv.desktop" ];
        "audio/mpeg" = [ "mpv.desktop" ];
        "audio/ogg" = [ "mpv.desktop" ];
        "audio/vorbis" = [ "mpv.desktop" ];
        "audio/wav" = [ "mpv.desktop" ];
        "audio/x-it" = [ "mpv.desktop" ];
        "audio/x-mpegurl" = [ "mpv.desktop" ];
        "image/gif" = [ "viewnior.desktop" ];
        "image/jpeg" = [ "viewnior.desktop" ];
        "image/png" = [ "viewnior.desktop" ];
        "image/tiff" = [ "viewnior.desktop" ];
        "image/webp" = [ "viewnior.desktop" ];
        "inode/directory" = [ "org.gnome.Nautilus.desktop" ];
        "text/html" = [ "firefox.desktop" ];
        "text/plain" = [ "code.desktop" ];
        "video/mp4" = [ "mpv.desktop" ];
        "video/quicktime" = [ "mpv.desktop" ];
        "video/webm" = [ "mpv.desktop" ];
        "video/x-flv" = [ "mpv.desktop" ];
        "video/x-matroska" = [ "mpv.desktop" ];
        "video/x-msvideo" = [ "mpv.desktop" ];
        "video/x-ms-wmv" = [ "mpv.desktop" ];
        "x-scheme-handler/about" = [ "firefox.desktop" ];
        "x-scheme-handler/http" = [ "firefox.desktop" ];
        "x-scheme-handler/https" = [ "firefox.desktop" ];
        "x-scheme-handler/unknown" = [ "firefox.desktop" ];
      };
    };

    systemDirs.data = [
      "/usr/share"
      "/var/lib/flatpak/exports/share"
      "$HOME/.local/share/flatpak/exports/share"
    ];

    configFile = {
      "mimeapps.list".force = true;
    };
  };

  services = {
    fluidsynth = {
      enable = true;
      soundService = "pipewire-pulse";
    };

    gpg-agent = {
      enable = true;
      pinentry.package = pkgs.pinentry-gnome3;
    };
  };

  # Nicely reload system units when changing configs
  systemd.user.startServices = "sd-switch";

  # https://nixos.wiki/wiki/FAQ/When_do_I_update_stateVersion
  home.stateVersion = "24.05";
}
