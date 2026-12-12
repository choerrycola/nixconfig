
{ pkgs, ... }:

{
  programs.firefox = {
    enable = true;
    package = pkgs.firefox;

    profiles.default = {
      id = 0;
      isDefault = true;

      extensions.packages =
        with pkgs.nur.repos.rycee.firefox-addons;
        [
          ublock-origin
          multi-account-containers
          facebook-container
        ];

      search = {
        force = true;
        default = "Google";
        privateDefault = "Google";
        order = [ "Google" ];

        engines = {
          "Google".metaData.alias = "@g";
        };
      };

      settings = {
        # No password manager
        "signon.rememberSignons" = false;
        "signon.autofillForms" = false;
        "signon.generation.enabled" = false;

        # Privacy and tracking
        "privacy.trackingprotection.enabled" = true;
        "privacy.trackingprotection.socialtracking.enabled" = true;
        "privacy.donottrackheader.enabled" = true;
        "privacy.partition.network_state" = true;

        # Disable telemetry
        "toolkit.telemetry.enabled" = false;
        "toolkit.telemetry.unified" = false;
        "datareporting.healthreport.uploadEnabled" = false;
        "datareporting.policy.dataSubmissionEnabled" = false;

        # Remove bloat
        "extensions.pocket.enabled" = false;
        "identity.fxaccounts.enabled" = false;
        "browser.discovery.enabled" = false;
        "browser.newtabpage.activity-stream.showSponsored" = false;
        "browser.newtabpage.activity-stream.showSponsoredTopSites" = false;
        "browser.newtabpage.activity-stream.feeds.section.topstories" = false;
        "browser.messaging-system.whatsNewPanel.enabled" = false;
        "browser.tabs.firefox-view" = false;

        # Disable autofill
        "browser.formfill.enable" = false;
        "extensions.formautofill.addresses.enabled" = false;
        "extensions.formautofill.creditCards.enabled" = false;

        # Startup
        "browser.startup.page" = 1;
        "browser.startup.homepage" = "about:home";

        # Keep DRM for YouTube and Udemy
        "media.eme.enabled" = true;
      };
    };

    policies = {
      DisableTelemetry = true;
      DisableFirefoxStudies = true;
      DisablePocket = true;
      DisableFormHistory = true;

      SanitizeOnShutdown = {
        Cache = true;
        Cookies = true;
        History = true;
        Downloads = true;
        FormData = true;
        Sessions = true;
        SiteSettings = false;

        Exceptions = [
          "https://instagram.com"
          "https://www.instagram.com"
          "https://youtube.com"
          "https://www.youtube.com"
          "https://udemy.com"
          "https://www.udemy.com"
        ];
      };
    };
  };
}
