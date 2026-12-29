cargo_options = [ '--manifest-path', meson.project_source_root() / 'Cargo.toml' ]
cargo_options += [ '--target-dir', meson.project_build_root() / 'src' ]

if get_option('debug')
    rust_target = 'debug'
    message('Building in debug mode')
else
    cargo_options += [ '--release' ]
    rust_target = 'release'
    message('Building in release mode')
endif

robots = custom_target(
    'cargo-build',
    build_by_default: true,
    build_always_stale: true,
    output: meson.project_name(),
    console: true,
    env: env,
    install: true,
    install_dir: get_option('bindir'),
    command: [
        cargo, 'build', cargo_options,
        '&&',
        'cp', 'src' / rust_target / meson.project_name(), '@OUTPUT@',
    ]
)

test(
    'cargo-test', cargo,
    env: env,
    args: ['test', '--no-fail-fast'] + cargo_options,
    depends: [robots],
    timeout: 180
)
