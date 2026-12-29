project('gnome-robots', ['rust'],
    version: '50.0',
    meson_version: '>= 0.59')

gnome = import('gnome')
i18n = import('i18n')

if get_option('devel')
    application_id = 'org.gnome.Robots.Devel'
else
    application_id = 'org.gnome.Robots'
endif

gio_dependency = dependency('gio-2.0', version: '>= 2.88')
glib_dependency = dependency('glib-2.0', version: '>= 2.88')
gtk_dependency = dependency('gtk4', version: '>= 4.22.0')
adw_dependency = dependency('libadwaita-1', version: '>= 1.9')
glycin_dependency = dependency('glycin-2', version: '>= 2.0')
glycin_gtk4_dependency = dependency('glycin-gtk4-2', version: '>= 2.0')

cargo = find_program('cargo', required: true)
cargo_version = run_command(cargo, '--version', check: true).stdout().strip()
message(cargo_version)
rustc_version = run_command('rustc', '--version', check: true).stdout().strip()
message(rustc_version)

po_dir = meson.project_source_root() / 'po'

pkgdatadir  = get_option('datadir') / meson.project_name()

env = environment()
env.set('PACKAGE', meson.project_name())
env.set('APPLICATION_ID', application_id)
env.set('GETTEXT_PACKAGE', meson.project_name())
env.set('LOCALEDIR', get_option('prefix') / get_option('localedir'))
env.set('VERSION', meson.project_version() + (get_option('devel') ? '-nightly' : ''))
env.set('PKGDATADIR', get_option('prefix') / pkgdatadir)
env.set('CARGO_HOME', meson.project_build_root() / 'cargo-home')


subdir('data')
subdir('help')
subdir('po')
subdir('src')

gnome.post_install(
    gtk_update_icon_cache: true,
    glib_compile_schemas: true,
    update_desktop_database: true,
)
