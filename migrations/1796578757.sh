echo "Stop loading the copy-url extension in Chromium-based browsers"

# The extension left the checkout: the flag would point at a missing folder.
for flags in ~/.config/{chromium,chrome,brave,microsoft-edge-stable}-flags.conf; do
  if [[ -f $flags ]]; then
    sed -i '\|^--load-extension=.*/default/chromium/extensions/copy-url$|d' "$flags"
  fi
done
