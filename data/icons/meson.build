themedir = get_option('datadir') / 'icons' / 'hicolor'
pkgicondir = pkgdatadir / 'icons' / 'hicolor'

install_data(
    [
        'hicolor/teleport-random.png',
        'hicolor/teleport.png'
    ],
    install_dir: themedir / '24x24' / 'actions',
)
install_data(
    'hicolor/symbolic/org.gnome.Robots-symbolic.svg',
    rename: application_id + '-symbolic.svg',
    install_dir: themedir / 'symbolic' / 'apps',
)
install_data(
    'hicolor/scalable/' + application_id + '.svg',
    install_dir: themedir / 'scalable' / 'apps',
)

install_data(
    [
    	'hicolor/symbolic/gamepad2-symbolic.svg',
    	'hicolor/symbolic/brush-monitor-symbolic.svg',
        'hicolor/symbolic/keyboard-shortcuts-symbolic.svg',
    ],
    install_dir: pkgicondir / 'scalable' / 'categories',
)
