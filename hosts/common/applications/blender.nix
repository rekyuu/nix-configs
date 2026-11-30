{
  pkgs,
  ...
}: let
  blender = pkgs.blender-53.blender;

  blenderOverride = blender.override {
    # config.rocmSupport = true;
    # config.cudaSupport = false;
  };

  blenderOverrideWithPackages = blenderOverride.withPackages (ps: [
    ps.cattrs
    ps.flatbuffers
    ps.glfw
    ps.iglo
    (ps.callPackage ../../../pkgs/python-packages/libigl {})
    ps.networkx
    ps.pyqt6
    ps.xxhash
  ]);

  LD_LIBRARY_PATH = with pkgs; lib.makeLibraryPath [
    curl # nix-locate "libcurl.so.4"
    glib # nix-locate "libgthread-2.0.so.0"
  ];
in {
  home.packages = [
    blenderOverrideWithPackages
  ];

  xdg = {
    desktopEntries = {
      blender = {
        name = "blender";
        exec = "env LD_LIBRARY_PATH=${LD_LIBRARY_PATH} ${blenderOverrideWithPackages}/bin/blender --gpu-backend opengl";
      };
    };
  };
}