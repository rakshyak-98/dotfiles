# Custom ranger commands — fzf jump, mkdir+cd, etc.
# Defaults remain loaded; only extras live here.

from __future__ import absolute_import, division, print_function

import os
import subprocess

from ranger.api.commands import Command
from ranger.ext.get_executables import get_executables


class fzf_select(Command):
    """:fzf_select

    Find a file/dir with fzf and jump to it (or open the file).
    Bound to Ctrl-f.
    """

    def execute(self):
        if "fzf" not in get_executables():
            self.fm.notify("fzf is not installed", bad=True)
            return

        if "fd" in get_executables():
            find_cmd = "fd --hidden --follow --exclude .git"
        else:
            find_cmd = "find -L . -name .git -prune -o -print 2>/dev/null | sed 1d | cut -b3-"

        fzf = self.fm.execute_command(
            find_cmd + " | fzf --height=100% --layout=reverse --preview "
            "'if [ -d {} ]; then eza --tree --level=2 --color=always {} 2>/dev/null || ls -la {}; "
            "elif command -v bat >/dev/null; then bat --color=always --style=numbers --line-range=:100 {}; "
            "elif command -v batcat >/dev/null; then batcat --color=always --style=numbers --line-range=:100 {}; "
            "else head -100 {}; fi'",
            universal_newlines=True,
            stdout=subprocess.PIPE,
        )
        stdout, _ = fzf.communicate()
        if fzf.returncode == 0 and stdout.strip():
            selected = os.path.abspath(stdout.strip())
            if os.path.isdir(selected):
                self.fm.cd(selected)
            else:
                self.fm.select_file(selected)


class fzf_locate(Command):
    """:fzf_locate

    Global locate + fzf (requires locate/mlocate/plocate database).
    Bound to Ctrl-g.
    """

    def execute(self):
        if "fzf" not in get_executables():
            self.fm.notify("fzf is not installed", bad=True)
            return

        locate = None
        for candidate in ("plocate", "locate", "mlocate"):
            if candidate in get_executables():
                locate = candidate
                break
        if locate is None:
            self.fm.notify("locate/plocate is not installed", bad=True)
            return

        fzf = self.fm.execute_command(
            locate + " '' | fzf --height=100% --layout=reverse",
            universal_newlines=True,
            stdout=subprocess.PIPE,
        )
        stdout, _ = fzf.communicate()
        if fzf.returncode == 0 and stdout.strip():
            selected = os.path.abspath(stdout.strip())
            if os.path.isdir(selected):
                self.fm.cd(selected)
            elif os.path.isfile(selected):
                self.fm.select_file(selected)


class mkcd(Command):
    """:mkcd <dirname>

    Creates a directory and enters it.
    """

    def execute(self):
        dirname = self.rest(1)
        if not dirname:
            self.fm.notify("Usage: mkcd <dirname>", bad=True)
            return
        path = os.path.join(self.fm.thisdir.path, dirname)
        try:
            os.makedirs(path, exist_ok=True)
        except OSError as err:
            self.fm.notify(str(err), bad=True)
            return
        self.fm.cd(path)
