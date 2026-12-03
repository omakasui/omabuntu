# Omabuntu commands for login shells, installed as /etc/profile.d/omakub.sh.
# /etc/profile resets PATH, dropping what environment.d set for the session.
# Read by every user: it acts only for those with an Omabuntu checkout.
if [ -d "$HOME/.local/share/omakub/bin" ]; then
  OMAKUB_PATH="$HOME/.local/share/omakub"
  export OMAKUB_PATH

  for _omakub_dir in /usr/lib/omakub/bin "$OMAKUB_PATH/bin"; do
    case ":$PATH:" in
      *":$_omakub_dir:"*) ;;
      *) PATH="$_omakub_dir:$PATH" ;;
    esac
  done
  unset _omakub_dir

  case ":$PATH:" in
    *":$HOME/.local/bin:"*) ;;
    *) PATH="$PATH:$HOME/.local/bin" ;;
  esac
  export PATH
fi
