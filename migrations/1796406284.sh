echo "Fix the link to the Omabuntu AI skill"

# Up to 1.5.3 the link pointed to a folder that doesn't exist.
if [[ -L ~/.claude/skills/omakub-ai ]]; then
  source "$OMAKUB_PATH/install/config/omakub-ai-skill.sh"
fi
