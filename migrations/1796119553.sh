echo "Drop the v1.5.0 tag inherited from Omakub"

# Checkouts migrated from Omakub keep its tags, and git never replaces a tag that
# already exists: Omakub's v1.5.0 would hide Omabuntu's, and omakub-update-available
# would keep reporting an update.
omakub_v1_5_0=5e20b34be4ea92ec90e0eae5bfc6c1bc48d934da
local_v1_5_0=$(git -C "$OMAKUB_PATH" rev-parse -q --verify 'refs/tags/v1.5.0^{commit}')

if [[ $local_v1_5_0 == "$omakub_v1_5_0" ]]; then
  git -C "$OMAKUB_PATH" tag -d v1.5.0 >/dev/null
  git -C "$OMAKUB_PATH" fetch -q origin tag v1.5.0 2>/dev/null || true
fi
