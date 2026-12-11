# ~/.claude/skills: the other agent tools read it too.
mkdir -p ~/.claude/skills
if [[ -L ~/.claude/skills/omakub-ai ]]; then
    rm ~/.claude/skills/omakub-ai
fi
ln -s $OMAKUB_PATH/default/omakub-skill ~/.claude/skills/omakub-ai