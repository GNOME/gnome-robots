# Release: built from GitLab
app_id := "org.gnome.Robots"
flatpak_manifest := "build-aux/org.gnome.Robots.json"

# Devel: built from the local checkout, can be installed next to the release
app_id_devel := "org.gnome.Robots.Devel"
flatpak_manifest_devel := "build-aux/org.gnome.Robots.Devel.json"

binary := "gnome-robots"

# All Flatpak output: builder cache, build dirs, repo and bundles
flatpak_dir := justfile_directory() / "_flatpak"

# Same per-app directory that `flatpak run` uses, so settings and scores persist
app_data := env("HOME") / ".var/app" / app_id_devel

# Set up the Meson build directory
configure:
    meson setup --prefix $(pwd)/install --reconfigure $(pwd)/build $(pwd)

# Compile the local checkout
build: configure
    meson compile -C build

# Install into ./install
install: build
    meson install -C build

# Run the test suite
test: install
    meson test -C build

# Run the locally installed build
[default]
run: install
    GSETTINGS_SCHEMA_DIR="$(pwd)/install/share/glib-2.0/schemas" $(pwd)/install/bin/{{binary}}

# Build the Devel Flatpak from the local checkout
build-flatpak:
    flatpak run org.flatpak.Builder --state-dir={{flatpak_dir}}/state --repo={{flatpak_dir}}/repo --force-clean {{flatpak_dir}}/build-devel {{flatpak_manifest_devel}}

# Build the release Flatpak from the code on GitLab and install it for the current user
build-flatpak-release:
    flatpak run org.flatpak.Builder --user --install --state-dir={{flatpak_dir}}/state --repo={{flatpak_dir}}/repo --force-clean {{flatpak_dir}}/build-release {{flatpak_manifest}}

# The linter creates .flatpak-builder in its working directory, hence --cwd.
#
# Check both manifests with the Flathub linter
lint-flatpak:
    mkdir -p {{flatpak_dir}}
    flatpak run --cwd={{flatpak_dir}} --command=flatpak-builder-lint org.flatpak.Builder manifest {{justfile_directory()}}/{{flatpak_manifest}}
    flatpak run --cwd={{flatpak_dir}} --command=flatpak-builder-lint org.flatpak.Builder manifest {{justfile_directory()}}/{{flatpak_manifest_devel}}

# `flatpak build` does not set up a normal app environment, so the flags below
# add what `flatpak run` provides: session bus, accessibility bus, persistent data.
# Permissions are looser than in an installed app, and dconf migration does not run.
#
# Run the Devel Flatpak from its build directory, without installing it
run-flatpak:
    mkdir -p {{app_data}}/config {{app_data}}/data {{app_data}}/cache
    flatpak build \
        --socket=session-bus \
        --filesystem=xdg-run/at-spi \
        --filesystem={{app_data}} \
        --env=XDG_CONFIG_HOME={{app_data}}/config \
        --env=XDG_DATA_HOME={{app_data}}/data \
        --env=XDG_CACHE_HOME={{app_data}}/cache \
        {{flatpak_dir}}/build-devel {{binary}}

# Run the installed release Flatpak
run-flatpak-release:
    flatpak run --user {{app_id}}

# Pack the built Devel Flatpak into a single .flatpak file
bundle-flatpak:
    flatpak build-bundle {{flatpak_dir}}/repo {{app_id_devel}}.flatpak {{app_id_devel}}

# Pack the built release Flatpak into a single .flatpak file
bundle-flatpak-release:
    flatpak build-bundle {{flatpak_dir}}/repo {{app_id}}.flatpak {{app_id}}
