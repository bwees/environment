{ config, lib, ... }:

{
  options.apps.vorssaint.enable = lib.mkEnableOption "Vorssaint preferences";

  config = lib.mkIf config.apps.vorssaint.enable {
    userDefaults."com.vorssaint.utils" = {
      file = "vorssaint/com.vorssaint.utils.plist";
      ignore = [
        "brightnessDDCHDMIConverterRechecked"
        "brightnessDDCReadChecksumRechecked"
        "brightnessDDCWriteOnlyPathsRechecked"
        "brightnessUpdatePromptState"
        "commandBarQueryHabitKey"
        "lastUpdateIntroVersion"
        "notchCalendarExcluded"
        "onboardingStep"
        "panelCollapsedResetVersion"
        "settingsWindowHeight"
        "settingsWindowWidth"
        "shelfItems"
        "supportUpdateIntroVersion"
        "updateHighlightsSeenVersion"
        "whatsNewKnownFeatures"
        "whatsNewSeenVersion"
      ];
    };
  };
}
