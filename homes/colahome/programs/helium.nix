
{ programs, inputs, ... }:

let
  persistentSites = [
    "[*.]udemy.com"
    "[*.]youtube.com"
    "[*.]resetera.com"
    "[*.]duolingo.com"
    "[*.]netflix.com"
    "[*.]cinejoy.pk"
    "[*.]twitch.tv"
    "https://x.com"
    "[*.]reddit.com"
    "[*.]pinterest.com"
    "https://anilist.co"
    "https://letterboxd.com"
    "https://github.com"
    "[*.]last.fm"
  ];

  extensionIds = [
    "cjpalhdlnbpafiamejdnhcphjbkeiagm" # uBlock Origin
    "aeblfdkhhhdcdjpifhhbdiojplfjncoa" # 1Password
    "dhdgffkkebhmkfjojejmpbldmpobfkfo" # Tampermonkey
    "acgnlhjcipkagocfggidelbghodlddmm" # Shimmer Tab
    "fadndhdgpmmaapbmfcknlfgcflmmmieb" # FrankerFaceZ
    "bpaoeijjlplfjbagceilcgbkcdjbomjd" # TTV LOL PRO
  ];

in
{
  imports = [
    inputs.helium-flake.homeModules.default
  ];

  programs.helium = {
    enable = true;

    # =====================================
    # BROWSER FLAGS
    # =====================================

    flags = [
      "--ozone-platform-hint=auto"
      "--enable-features=TouchpadOverscrollHistoryNavigation"
    ];

    # =====================================
    # ENTERPRISE POLICIES
    # =====================================

    policies = {

      # PRIVACY
      BrowserSignin = 0;
      SyncDisabled = true;

      MetricsReportingEnabled = false;
      UrlKeyedAnonymizedDataCollectionEnabled = false;

      EnableDoNotTrack = true;
      BlockThirdPartyCookies = true;

      # PASSWORD MANAGER
      PasswordManagerEnabled = false;
      AutofillAddressEnabled = false;
      AutofillCreditCardEnabled = false;

      # UNWANTED FEATURES
      BrowserLabsEnabled = false;
      ShoppingListEnabled = false;

      # EXTENSIONS
      ExtensionInstallForcelist =
        map (id:
          "${id};https://clients2.google.com/service/update2/crx"
        ) extensionIds;

      # COOKIE MANAGEMENT
      DefaultCookiesSetting = 1;

      CookiesAllowedForUrls = persistentSites;

      # SAFE BROWSING
      SafeBrowsingProtectionLevel = 1;

      # HOMEPAGE
      HomepageIsNewTabPage = true;
    };
  };
}
