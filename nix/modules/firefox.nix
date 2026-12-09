{
  inputs,
  pkgs,
  lib,
  info,
  ...
}: let 
  profiles_custom = lib.attrsets.mergeAttrsList [
    (lib.optionalAttrs (lib.elem info.host [ "vm" "vm-btrfs" "vm-zfs" ]) {
      hostname = "${lib.elemAt info.hostname 0}";
      contents = {
              id = 0;
              isDefault = true;
              userChrome = ''
                        .tab-text.tab-label {
                          font-size: 12px;
                        }

                        @-moz-document url(chrome://browser/content/browser.xhtml)
                        {
                          /* hide min max button */
                          .titlebar-min,
                          .titlebar-max,
                          .titlebar-restore {
                            display: none !important;
                          }

                          /*stop rounded tab*/
                          :root {
                            --border-radius-medium: 4px !important;
                            --tab-background-color-selected: var(--toolbar-background-color) !important;
                          }

                          /*this is tab backgroun color when selected*/
                          .tabbrowser-tab[selected] > .tab-stack > .tab-background,
                          .tabbrowser-tab[multiselected] > .tab-stack > .tab-background {
                            background-color: var(
                              --toolbar-background-color,
                              var(--toolbar-bgcolor)
                            ) !important;
                            background-image: none !important;
                          }
                        }
              '';
      };
    })
    (lib.optionalAttrs (info.host == "pc") {
      hostname = "${lib.elemAt info.hostname 2}";
      contents = {
              id = 0;
              isDefault = true;
              userChrome = builtins.readFile ${inputs.firefox-userchrome-css};
      };
    })
    (lib.optionalAttrs (info.host == "netbook") {
      hostname = "${lib.elemAt info.hostname 1}";
      contents = {
              id = 0;
              isDefault = true;
              userChrome = ''
                        .tab-text.tab-label {
                          font-size: 12px;
                        }

                        @-moz-document url(chrome://browser/content/browser.xhtml)
                        {
                          /* hide min max button */
                          .titlebar-min,
                          .titlebar-max,
                          .titlebar-restore {
                            display: none !important;
                          }

                          /*stop rounded tab*/
                          :root {
                            --border-radius-medium: 4px !important;
                            --tab-background-color-selected: var(--toolbar-background-color) !important;
                          }

                          /*this is tab backgroun color when selected*/
                          .tabbrowser-tab[selected] > .tab-stack > .tab-background,
                          .tabbrowser-tab[multiselected] > .tab-stack > .tab-background {
                            background-color: var(
                              --toolbar-background-color,
                              var(--toolbar-bgcolor)
                            ) !important;
                            background-image: none !important;
                          }
                        }
              '';
      };
    })
    (lib.optionalAttrs (info.host == "earendel-rpi") {
      hostname = "${lib.elemAt info.hostname 3}";
      contents = {
              id = 0;
              isDefault = true;
              userChrome = ''
                        .tab-text.tab-label {
                          font-size: 12px;
                        }

                        @-moz-document url(chrome://browser/content/browser.xhtml)
                        {
                          /* hide min max button */
                          .titlebar-min,
                          .titlebar-max,
                          .titlebar-restore {
                            display: none !important;
                          }

                          /*stop rounded tab*/
                          :root {
                            --border-radius-medium: 4px !important;
                            --tab-background-color-selected: var(--toolbar-background-color) !important;
                          }

                          /*this is tab backgroun color when selected*/
                          .tabbrowser-tab[selected] > .tab-stack > .tab-background,
                          .tabbrowser-tab[multiselected] > .tab-stack > .tab-background {
                            background-color: var(
                              --toolbar-background-color,
                              var(--toolbar-bgcolor)
                            ) !important;
                            background-image: none !important;
                          }
                        }
              '';
      };
    })
  ];
in {
  programs = {
    firefox = {
      enable = true;
      package = pkgs.firefox-devedition;
      languagePacks = ["en-US"];
      profiles = {
        "${toString profiles_custom.hostname 0}" = profiles_custom.contents;
      };
      policies = {
        "AIControls" = {
          "Default" = {
            "Locked" = true;
            "Value" = "blocked";
          };
        };
        "AutofillAddressEnabled" = false;
        "AutofillCreditCardEnabled" = false;
        "DNSOverHTTPS" = {
          "Enabled" = true;
          "Fallback" = false;
          "Locked" = false;
          "ProviderURL" = "https://dns.quad9.net/dns-query";
        };
        "DisableFeedbackCommands" = true;
        "DisableFirefoxAccounts" = true;
        "DisableFirefoxStudies" = true;
        "DisableFormHistory" = false;
        "DisableProfileImport" = false;
        "DisableRemoteImprovements" = true;
        "DisableSetDesktopBackground" = true;
        "DisableTelemetry" = true;
        "EnableTrackingProtection" = {
          "BaselineExceptions" = false;
          "Category" = "strict";
          "ConvenienceExceptions" = false;
          "Cryptomining" = true;
          "EmailTracking" = true;
          "Fingerprinting" = true;
          "Locked" = false;
          "SuspectedFingerprinting" = true;
          "Value" = true;
        };
        "FirefoxHome" = {
          "Highlights" = false;
          "Locked" = false;
          "Pocket" = false;
          "Search" = false;
          "Snippets" = false;
          "SponsoredPocket" = false;
          "SponsoredStories" = false;
          "SponsoredTopSites" = false;
          "Stories" = false;
          "TopSites" = false;
          "Weather" = false;
          "Widgets" = {
            "Enabled" = false;
          };
        };
        "FirefoxSuggest" = {
          "ImproveSuggest" = false;
          "Locked" = false;
          "SponsoredSuggestions" = false;
          "WebSuggestions" = false;
        };
        "Homepage" = {
          "Locked" = false;
          "StartPage" = "previous-session";
        };
        "HttpsOnlyMode" = "force_enabled";
        "NetworkPrediction" = false;
        "NewTabPage" = false;
        "OfferToSaveLogins" = false;
        "OverrideFirstRunPage" = "";
        "OverridePostUpdatePage" = "";
        "PasswordManagerEnabled" = false;
        "SanitizeOnShutdown" = {
          "Cache" = false;
          "Cookies" = false;
          "Downloads" = true;
          "FormData" = true;
          "History" = false;
          "Locked" = false;
          "OfflineApps" = true;
          "Sessions" = false;
          "SiteSettings" = true;
        };
        "SearchEngines" = {
          "Default" = "Kagi";
          "PreventInstalls" = true;
          "Remove" = [
            "Bing"
            "Google"
            "Perplexity"
            "Reddit"
            "Wikipedia (en)"
            "YouTube"
            "eBay"
          ];
          "Add" = [
            {
              "Name" = "Kagi";
              "URLTemplate" = "https://www.kagi.com/search?q={searchTerms}";
              "Method" = "GET";
              "IconURL" = "https://kagi.com/favicon-32x32.png";
              "Alias" = "kagi";
              "Description" = "Kagi Search";
            }
            {
              "Name" = "Brave";
              "URLTemplate" = "https://search.brave.com/search?q={searchTerms}";
              "Method" = "GET";
              "IconURL" = "https://cdn.search.brave.com/serp/v3/_app/immutable/assets/favicon.D8QUkFNh.ico";
              "Alias" = "brave";
              "Description" = "Brave Search";
            }
          ];
        };
        "SearchSuggestEnabled" = false;
        "UserMessaging" = {
          "ExtensionRecommendations" = false;
          "FeatureRecommendations" = false;
          "FirefoxLabs" = false;
          "Locked" = true;
          "MoreFromMozilla" = false;
          "SkipOnboarding" = true;
          "UrlbarInterventions" = false;
          "WhatsNew" = false;
        };
        "BackgroundAppUpdate" = false;
        "Containers" = {
          "Default" = [
            {
              "name" = "dev";
              "icon" = "fruit";
              "color" = "green";
            }
            {
              "name" = "me";
              "icon" = "fingerprint";
              "color" = "pink";
            }
            {
              "name" = "MAANG";
              "icon" = "fence";
              "color" = "cyan";
            }
            {
              "name" = "mails";
              "icon" = "fence";
              "color" = "orange";
            }
          ];
        };
        "DisplayBookmarksToolbar" = "never";
        "ExtensionUpdate" = true;
        "Extensions" = {
          "Install" = [
            "https://addons.mozilla.org/firefox/downloads/file/5316374/ublock_origin-1.77.4.xpi"
            "https://addons.mozilla.org/firefox/downloads/file/4277133/better_jump_to_tab-1.1resigned1.xpi"
          ];
        };
        "HardwareAcceleration" = true;
        "Preferences" = {
          "toolkit.legacyUserProfileCustomizations.stylesheets" = {
            "Value" = true;
          };
          "browser.newtabpage.activity-stream.nova.enabled" = {
            "Value" = false;
          };
          "pdfjs.enableNova" = {
            "Value" = false;
          };
          "browser.aboutaddons.novaThemesPickerEnabled" = {
            "Value" = false;
          };
          "network.http.pipelining.maxrequests" = {
            "Value" = 8;
            "Status" = "default";
          };
          "network.http.request.max-start-delay" = {
            "Value" = 0;
            "Status" = "default";
          };
          "network.http.max-connections" = {
            "Value" = 48;
            "Status" = "default";
          };
          "network.http.max-connections-per-server" = {
            "Value" = 16;
            "Status" = "default";
          };
          "network.http.max-persistent-connections-per-proxy" = {
            "Value" = 16;
            "Status" = "default";
          };
          "network.http.max-persistent-connections-per-server" = {
            "Value" = 8;
            "Status" = "default";
          };
          "browser.turbo.enabled" = {
            "Value" = true;
            "Status" = "default";
          };
          "browser.display.show_image_placeholders" = {
            "Value" = true;
            "Status" = "default";
          };
          "browser.chrome.favicons" = {
            "Value" = false;
            "Status" = "default";
          };
          "browser.urlbar.autocomplete.enabled" = {
            "Value" = true;
            "Status" = "default";
          };
          "browser.cache.memory.capacity" = {
            "Value" = 65536;
            "Status" = "default";
          };
          "ui.submenuDelay" = {
            "Value" = "0";
            "Status" = "default";
          };
          "media.peerconnection.enabled" = {
            "Value" = false;
            "Status" = "default";
          };
          "geo.enabled" = {
            "Value" = false;
            "Status" = "default";
          };
          "media.navigator.enabled" = {
            "Value" = false;
            "Status" = "default";
          };
          "network.cookie.cookieBehavior" = {
            "Value" = 1;
            "Status" = "default";
          };
          "network.cookie.lifetimePolicy" = {
            "Value" = 3;
            "Status" = "default";
          };
          "network.cookie.lifetime.days" = {
            "Value" = 1;
            "Status" = "default";
          };
          "network.dns.disablePrefetch" = {
            "Value" = true;
            "Status" = "default";
          };
          "network.prefetch-next" = {
            "Value" = false;
            "Status" = "default";
          };
          "webgl.disabled" = {
            "Value" = true;
            "Status" = "default";
          };
          "dom.event.clipboardevents.enabled" = {
            "Value" = false;
            "Status" = "default";
          };
          "media.eme.enabled" = {
            "Value" = false;
            "Status" = "default";
          };
          "browser.safebrowsing.phishing.enabled" = {
            "Value" = false;
            "Status" = "default";
          };
          "browser.safebrowsing.malware.enabled" = {
            "Value" = false;
            "Status" = "default";
          };
          "network.trr.mode" = {
            "Value" = 3;
            "Status" = "default";
          };
          "browser.tabs.firefox-view" = {
            "Value" = false;
            "Status" = "default";
          };
          "geo.provider.use_corelocation" = {
            "Value" = false;
            "Status" = "default";
          };
          "network.connectivity-service.enabled" = {
            "Value" = false;
            "Status" = "default";
          };
          "browser.tabs.searchclipboardfor.middleclick" = {
            "Value" = false;
            "Status" = "default";
          };
          "gfx.webrender.software" = {
            "Value" = true;
            "Status" = "default";
          };
          "browser.ml.enable" = {
            "Value" = false;
            "Status" = "default";
          };
          "browser.ml.chat.enabled" = {
            "Value" = false;
            "Status" = "default";
          };
          "browser.ml.chat.menu" = {
            "Value" = false;
            "Status" = "default";
          };
          "browser.ml.chat.page" = {
            "Value" = false;
            "Status" = "default";
          };
          "browser.ml.chat.page.footerBadge" = {
            "Value" = false;
            "Status" = "default";
          };
          "browser.ml.chat.page.menuBadge" = {
            "Value" = false;
            "Status" = "default";
          };
          "browser.ml.linkPreview.enabled" = {
            "Value" = false;
            "Status" = "default";
          };
          "browser.ml.pageAssist.enabled" = {
            "Value" = false;
            "Status" = "default";
          };
          "browser.tabs.groups.smart.enabled" = {
            "Value" = false;
            "Status" = "default";
          };
          "browser.tabs.groups.smart.userEnabled" = {
            "Value" = false;
            "Status" = "default";
          };
          "extensions.ml.enabled" = {
            "Value" = false;
            "Status" = "default";
          };
          "browser.search.visualSearch.featureGate" = {
            "Value" = false;
            "Status" = "default";
          };
          "browser.nova.enabled" = {
            "Value" = false;
            "Status" = "default";
          };
          "signon.autofillForms" = {
            "Value" = false;
          };
        };
      };
    };
  };
}
