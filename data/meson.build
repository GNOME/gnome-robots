config = configuration_data()
config.set('APPLICATION_ID', application_id)
config.set('APPLICATION_ID_PATH', application_id.replace('.', '/'))
config.set('BINDIR', get_option('prefix') / get_option('bindir'))

# Desktop file
desktop_file = i18n.merge_file(
    input: configure_file(
        input: 'org.gnome.Robots.desktop.in',
        output: 'robots.desktop',
        configuration: config,
    ),
    output: application_id + '.desktop',
    po_dir: po_dir,
    type: 'desktop',
    install: true,
    install_dir: get_option('datadir') / 'applications',
)

# Validate desktop file
desktop_file_validate = find_program('desktop-file-validate', required: false)
if desktop_file_validate.found()
    test(
        'validate-desktop',
        desktop_file_validate,
        args: [
            desktop_file.full_path()
        ]
    )
endif

# MetaInfo file
metainfo_file = i18n.merge_file(
    input: configure_file(
        input: 'org.gnome.Robots.metainfo.xml.in',
        output: 'robots.metainfo.xml',
        configuration: config,
    ),
    output: application_id + '.metainfo.xml',
    po_dir: po_dir,
    install: true,
    install_dir: get_option('datadir') / 'metainfo',
)

# Validate MetaInfo file
appstreamcli = find_program('appstreamcli', required: false)
if appstreamcli.found()
    test(
        'validate-metainfo', appstreamcli,
        args: [
            'validate', '--no-net', '--explain', metainfo_file.full_path()
        ]
    )
endif

# Install man page
install_man('@0@.6'.format(meson.project_name()))

# Make D-Bus activatable
configure_file(
    input: 'org.gnome.Robots.service.in',
    output: application_id + '.service',
    install: true,
    install_dir: get_option('datadir') / 'dbus-1' / 'services',
    configuration: config,
)

# Install GSchema file
gschema_xml = configure_file(
    input: 'org.gnome.Robots.gschema.xml.in',
    output: application_id + '.gschema.xml',
    configuration: config,
)

install_data(
    gschema_xml,
    install_dir: get_option('datadir') / 'glib-2.0' / 'schemas',
)

install_data(
    [
        'cursors/cursor-up-left.png',
        'cursors/cursor-up.png',
        'cursors/cursor-up-right.png',
        'cursors/cursor-left.png',
        'cursors/cursor-hold.png',
        'cursors/cursor-right.png',
        'cursors/cursor-down-left.png',
        'cursors/cursor-down.png',
        'cursors/cursor-down-right.png'
    ],
    install_dir: pkgdatadir / 'cursors',
)

install_data(
    [
        'pixmaps/aieee.png',
        'pixmaps/splat.png',
        'pixmaps/yahoo.png'
    ],
    install_dir: pkgdatadir / 'pixmaps',
)

install_data(
    [
        'sounds/die.ogg',
        'sounds/splat.ogg',
        'sounds/teleport.ogg',
        'sounds/victory.ogg',
        'sounds/yahoo.ogg'
    ],
    install_dir: pkgdatadir / 'sounds',
)

install_data(
    [
        'themes/anthills.png',
        'themes/boo.svg',
        'themes/cows.png',
        'themes/eggs.png',
        'themes/gnomes.png',
        'themes/mice.png',
        'themes/robots.svg',
        'themes/spills.png',
        'themes/stormclouds.png',
        'themes/toasters.png',
        'themes/ufo.svg'
    ],
    install_dir: pkgdatadir / 'themes',
)
subdir('icons')
