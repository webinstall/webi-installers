#!/bin/sh
set -e
set -u

__init_autotouch() {

    #####################
    # Install autotouch #
    #####################

    WEBI_SINGLE=true

    pkg_get_current_version() {
        # 'autotouch --version' has output in this format:
        #       autotouch 0.2.0
        # This trims it down to just the version number:
        #       0.2.0
        autotouch --version 2> /dev/null | head -n 1 | cut -d' ' -f 2
    }

    pkg_install() {
        # $HOME/.local/bin
        mkdir -p "$pkg_src_bin"

        # mv ./autotouch "$HOME/.local/opt/autotouch-v0.2.0/bin/autotouch"
        mv ./autotouch "$pkg_src_cmd"

        # chmod a+x "$HOME/.local/opt/autotouch-v0.2.0/bin/autotouch"
        chmod a+x "$pkg_src_cmd"
    }
}

__init_autotouch
