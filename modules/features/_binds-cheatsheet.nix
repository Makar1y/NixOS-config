# Renders _binds.nix into a plain-text cheatsheet for the `less` pager
# (bound to Mod+Shift+Slash). Descriptions come from the trailing `# comments`
# on each bind; blank lines in _binds.nix are kept as group separators.
let
  src = builtins.readFile ./_binds.nix;
  lines = builtins.filter builtins.isString (builtins.split "\n" src);

  bindLine = line: builtins.match "^[[:space:]]*\"([^\"]+)\"[^#]*#[[:space:]]*(.*)$" line;
  isBlank = line: builtins.match "^[[:space:]]*$" line != null;

  entries = builtins.map (
    line:
    let
      m = bindLine line;
    in
    if m != null then
      { key = builtins.elemAt m 0; desc = builtins.elemAt m 1; }
    else if isBlank line then
      { blank = true; }
    else
      null
  ) lines;

  keyWidth = builtins.foldl' (
    w: e:
    if e != null && e ? key then
      let
        l = builtins.stringLength e.key;
      in
      if l > w then l else w
    else
      w
  ) 0 entries;

  pad = n: builtins.concatStringsSep "" (builtins.genList (_: " ") n);

  render =
    e:
    if e == null then
      null
    else if e ? blank then
      ""
    else
      "  " + e.key + pad (keyWidth - builtins.stringLength e.key + 4) + e.desc;

  body = builtins.filter (x: x != null) (builtins.map render entries);
in
"Niri keybindings\n================\n\n" + builtins.concatStringsSep "\n" body + "\n"
