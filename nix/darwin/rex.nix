# Rex for Mac settings (the Ghostty setup it replaced). Rex keeps these in its
# preferences, not init.lua; each also has a `client.setting.*` action
# (`rex -C <mac> actions`), which is how to find a key's name and values.
{ username, ... }:

let
  domain = "com.superlogical.rex";
  # Gruvbox Dark Hard, imported from Ghostty's theme (Settings > Themes > Import).
  themes = ../../rex/themes.json;
in
{
  system.defaults.CustomUserPreferences.${domain} = {
    "Workspace.appearance" = "dark";
    "Workspace.darkThemeID" = (builtins.head (builtins.fromJSON (builtins.readFile themes))).id;
    "Workspace.terminalFontName" = "FiraCode Nerd Font";
    "Workspace.terminalFontPointSize" = 18.0;
    # Blink speed Off
    "Workspace.terminalCursorBlinkIntervalMilliseconds" = 0;
    "Workspace.terminalCursorBlinkUsesCustomInterval" = false;
    # Lift low-contrast text (Ghostty's minimum-contrast)
    "Workspace.terminalImproveTextContrast" = true;
    "Workspace.terminalPaddingX" = 2.0;
    "Workspace.terminalPaddingY" = 2.0;
  };

  # Custom themes are a JSON blob of type data, which CustomUserPreferences
  # can't write. Themes added in the app are replaced on the next rebuild.
  system.activationScripts.postActivation.text = ''
    launchctl asuser "$(id -u -- ${username})" sudo --user=${username} -- \
      /usr/bin/defaults write ${domain} Workspace.customThemes \
      -data "$(/usr/bin/xxd -p ${themes} | /usr/bin/tr -d '\n')"
  '';
}
