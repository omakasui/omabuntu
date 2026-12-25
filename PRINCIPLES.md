# Principles

The rules for developing Omabuntu. A change that breaks one does not get in.

## What gets in

1. **Keep it essential.** Omabuntu takes care of the terminal, the keyboard and the themes. The rest is up to the user.
2. **Every default earns its place.** It is useful to developers, it is missing from Ubuntu and GNOME, it can be removed and it can be maintained.
3. **Ubuntu comes first.** An app is installed from the Ubuntu archive. When it is not there: its project's own repository, the Omakasui archive, Flatpak, in this order.
4. **Defaults are open source.** Proprietary software is installed only when the user asks for it.
5. **Adapt, don't copy.** An idea from another project is rewritten for Ubuntu and GNOME, or left where it is.

## How it behaves

6. **Home belongs to the user.** Copy a default once, then leave it alone.
7. **Updates hold no surprises.** They install no new apps, remove none and keep the choices already made.
8. **Leave Ubuntu working.** Use drop-ins and default values, never edits to files of the system. What Omabuntu adds can be taken away. Snap is the only exception: it is removed, and the user is told before.
9. **Every piece stands alone.** Removing an app, a theme, an extension or the menu breaks nothing else.
10. **GNOME stays GNOME.** The desktop works even when an extension breaks. A new extension takes the place of another.
11. **The command comes first.** A menu entry only runs a command that also works from the terminal.
12. **Never assume a fresh system.** Overwrite no file of the user, and warn before changing something they may already use.

## How a change is made

13. **Test it for real.** On every supported Ubuntu, both on a new install and on an update.
14. **Fix problems where they start.** A bug in GNOME or in an app goes to its project. No patches are kept here.
15. **Credit what you take.** Themes, wallpapers, configuration and code come with their author and licence. Without a clear licence, they stay out.
16. **Talk first.** Anything larger than a fix starts from an issue. AI can help, but a person understands and tests every change.
