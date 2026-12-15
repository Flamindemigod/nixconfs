{inputs, ...}: {
  imports = [inputs.nixarr.nixosModules.default];
  services.flaresolverr = {
    enable = true;
  };
  nixarr = {
    enable = true;
    mediaDir = "/run/storage/nixarr/media";
    stateDir = "/run/storage/nixarr/.state";

    jellyfin = {
      enable = true;
      expose.https = {
        enable = true;
        domainName = "jellyfin.flamindemigod.com";
        acmeMail = "postmaster@flamindemigod.com";
      };
    };

    transmission = {
      enable = true;
      extraSettings = {
        #Bandwith
        alt_speed_up             =  30000; #kB/s
        alt_speed_down           =  50000; #kB/s
        speed_limit_up_enabled   =   true;
        speed_limit_down_enabled =   true;
        speed_limit_up           = 230000; #kB/s
        speed_limit_down         = 350000; #kB/s
        upload_slots_per_torrent =      8;
        #Blocklist
        blocklist_enabled = true;
        blocklist_url = "https://github.com/Naunter/BT_BlockLists/raw/master/bt_blocklists.gz";
        #Files and Locations
        preallocation = 2; #Full
        #Peers
        peer_limit_global = 50;
        peer_limit_per_torrent= 10;
        #Scheduling
        alt_speed_time_enabled = true;
        alt_speed_time_begin = 540; # Mins since Midnight
        alt_speed_time_end = 120; # Mins since Midnight
        idle_seeding_limit_enabled = true;
        idle_seeding_limit = 30; #Stop seeding after being idle for N minutes
        seed_ratio_limited = true;
        seed_ratio_limit = 2.0;
      };
    };

    #subtitles manager
    bazarr.enable = true;

    #Music Collection
    lidarr.enable = true;

    #Movie Collection
    radarr = {
      enable = true;
    };

    #TV Rss
    sonarr.enable = true;

    #indexer
    prowlarr.enable = true;

    #media request and discovery manager for Jellyfin
    seerr = {
      enable = true;
      expose.https = {
        enable = true;
        domainName = "seerr.flamindemigod.com";
        acmeMail = "postmaster@flamindemigod.com";
      };
    };
  };
}
