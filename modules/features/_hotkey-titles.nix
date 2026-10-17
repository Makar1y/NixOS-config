# Final niri `binds`, derived from _binds.nix.
#
# Every bind may carry a human description as a trailing `# comment` on its line,
# e.g.
#
#     "Mod+T".spawn = "alacritty"; # Terminal
#
# Nix cannot read its own comments, so the source text is parsed and each
# description is turned into niri's `hotkey-overlay-title` node property. The
# Mod+Shift+Slash overlay (show-hotkey-overlay) then shows that text instead of
# the action name.
let
  rawBinds = import ./_binds.nix;

  src = builtins.readFile ./_binds.nix;
  bindLine = line: builtins.match "^[[:space:]]*\"([^\"]+)\"[^#]*#[[:space:]]*(.*)$" line;
  lines = builtins.filter builtins.isString (builtins.split "\n" src);
  titles = builtins.listToAttrs (
    builtins.map (m: { name = builtins.elemAt m 0; value = builtins.elemAt m 1; })
      (builtins.filter (x: x != null) (builtins.map bindLine lines))
  );

  # A bind value is either an attrset (e.g. { spawn = "alacritty"; }) or a
  # function returning a { content/props } node. A title is a KDL node property,
  # which the wrapper only emits for the function form, so wrap the attrset case.
  withTitle = name: value:
    let
      title = titles.${name} or null;
    in
    if title == null then
      value
    else if builtins.isFunction value then
      (self: let r = value self; in r // { props = (r.props or { }) // { hotkey-overlay-title = title; }; })
    else
      (_self: { props.hotkey-overlay-title = title; content = value; });
in
builtins.mapAttrs withTitle rawBinds
