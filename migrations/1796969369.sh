echo "Keep the terminal font in ~/.local/state, imported by the terminal configs"

set -e

FONT_DIR="$HOME/.local/state/omakub/current/font"
DEFAULT_FONT="CaskaydiaMono Nerd Font"
DEFAULT_SIZE=9

alacritty_file="$HOME/.config/alacritty/alacritty.toml"
kitty_file="$HOME/.config/kitty/kitty.conf"
ghostty_file="$HOME/.config/ghostty/config"
backup_suffix=".bak.$(date +%Y%m%d-%H%M%S)"

# Lines of the [font] table of an Alacritty config, without the header.
alacritty_font_table() {
  awk '/^\[/ { in_font = ($0 == "[font]"); next } in_font' "$1"
}

# The font and size earlier versions wrote into the terminal configs.
read_current_font() {
  font_name=""
  font_size=""

  if [[ -f $alacritty_file ]]; then
    font_name=$(alacritty_font_table "$alacritty_file" | grep -oP '^normal\s*=\s*\{\s*family\s*=\s*"\K[^"]+' | head -n1 || true)
    font_size=$(alacritty_font_table "$alacritty_file" | grep -oP '^size\s*=\s*\K[0-9.]+' | head -n1 || true)
  elif [[ -f $kitty_file ]]; then
    font_name=$(grep -oP '^font_family\s+\K.*' "$kitty_file" | head -n1 || true)
    font_size=$(grep -oP '^font_size\s+\K[0-9.]+' "$kitty_file" | head -n1 || true)
  elif [[ -f $ghostty_file ]]; then
    font_name=$(grep -oP '^font-family\s*=\s*"\K[^"]+' "$ghostty_file" | head -n1 || true)
    font_size=$(grep -oP '^font-size\s*=\s*\K[0-9.]+' "$ghostty_file" | head -n1 || true)
  fi

  # kitty writes 9.0 for 9.
  font_size=${font_size%.0}
}

# Only a choice that differs from the default is kept, as omakub-font-set would.
save_font_state() {
  mkdir -p "$FONT_DIR"

  if [[ -n $font_name && $font_name != "$DEFAULT_FONT" && ! -f $FONT_DIR/name ]]; then
    echo "$font_name" >"$FONT_DIR/name"
  fi

  if [[ -n $font_size && $font_size != "$DEFAULT_SIZE" && ! -f $FONT_DIR/size ]]; then
    echo "$font_size" >"$FONT_DIR/size"
  fi
}

# The import line gets the font file before the theme; the font settings of the
# [font] table go, since Alacritty's own file wins over its imports.
convert_alacritty() {
  local import_pattern='^((general\.)?import) = \[ *"([^"]*/theme/alacritty\.toml)" *\]$'
  local import_line

  if [[ ! -f $alacritty_file ]] || grep -qF "current/font/alacritty.toml" "$alacritty_file"; then
    return 0
  fi

  import_line=$(grep -E "$import_pattern" "$alacritty_file" | head -n1 || true)
  if [[ -z $import_line ]]; then
    echo -e "\e[33mLeft $alacritty_file as it is: it has no theme import line. Add ~/.local/state/omakub/current/font/alacritty.toml to its imports to follow omakub font set.\e[0m"
    return 0
  fi

  cp -a "$alacritty_file" "$alacritty_file$backup_suffix"

  sed -i --follow-symlinks -E \
    "s|$import_pattern|\\1 = [ \"~/.local/state/omakub/current/font/alacritty.toml\", \"\\3\" ]|" \
    "$alacritty_file"

  # Inside [font] only: the families and the size go. A table left with
  # nothing else goes too, with its blank lines.
  awk '
    function flush_font_table() {
      if (font_has_settings) {
        print "[font]"
        printf "%s", font_body
      }
      in_font = 0
      font_body = ""
      font_has_settings = 0
    }

    /^\[/ {
      if (in_font) {
        flush_font_table()
      }
      if ($0 == "[font]") {
        in_font = 1
        next
      }
    }

    in_font {
      if ($0 ~ /^(normal|bold|italic|size)[[:space:]]*=/) {
        next
      }
      font_body = font_body $0 "\n"
      if ($0 !~ /^[[:space:]]*$/) {
        font_has_settings = 1
      }
      next
    }

    { print }

    END {
      if (in_font) {
        flush_font_table()
      }
    }
  ' "$alacritty_file" >"$alacritty_file.new"

  cat "$alacritty_file.new" >"$(readlink -f "$alacritty_file")"
  rm -f "$alacritty_file.new"
}

# kitty: an include at the end wins over the font lines above it.
convert_kitty() {
  if [[ ! -f $kitty_file ]] || grep -qF "current/font/kitty.conf" "$kitty_file"; then
    return 0
  fi

  cp -a "$kitty_file" "$kitty_file$backup_suffix"
  printf '\n# The font from Omabuntu: keep this line last, so it wins.\ninclude ~/.local/state/omakub/current/font/kitty.conf\n' >>"$(readlink -f "$kitty_file")"
}

# Ghostty loads config-file entries after the file itself.
convert_ghostty() {
  if [[ ! -f $ghostty_file ]] || grep -qF "current/font/ghostty.conf" "$ghostty_file"; then
    return 0
  fi

  cp -a "$ghostty_file" "$ghostty_file$backup_suffix"
  sed -i --follow-symlinks '1i config-file = ?"~/.local/state/omakub/current/font/ghostty.conf"' "$ghostty_file"
}

read_current_font
save_font_state
omakub-font-apply

convert_alacritty
convert_kitty
convert_ghostty
