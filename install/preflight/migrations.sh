omakub_migrations_state_path=~/.local/state/omakub/migrations
mkdir -p $omakub_migrations_state_path

for file in ~/.local/share/omakub/migrations/*.sh; do
  touch "$omakub_migrations_state_path/$(basename "$file")"
done

# A new install starts in the Omabuntu 2 layout: nothing for omakub-upgrade-to-2 to convert.
touch ~/.local/state/omakub/upgraded-to-2
