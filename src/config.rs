/*
 * Copyright 2026 Andrey Kutejko <andy128k@gmail.com>
 *
 * This program is free software; you can redistribute it and/or modify
 * it under the terms of the GNU General Public License as published by
 * the Free Software Foundation; either version 3 of the License, or
 * (at your option) any later version.
 *
 * This program is distributed in the hope that it will be useful,
 * but WITHOUT ANY WARRANTY; without even the implied warranty of
 * MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
 * GNU General Public License for more details.
 *
 * You should have received a copy of the GNU General Public License
 * along with this program; if not, see <http://www.gnu.org/licenses/>.
 *
 * For more details see the file COPYING.
 */

pub const fn application_id() -> &'static str {
    const VALUE: Option<&str> = option_env!("APPLICATION_ID");
    VALUE.unwrap()
}

pub const fn package() -> &'static str {
    const VALUE: Option<&str> = option_env!("PACKAGE");
    VALUE.unwrap()
}

pub const fn version() -> &'static str {
    const VALUE: Option<&str> = option_env!("VERSION");
    VALUE.unwrap()
}

pub const fn package_data_dir() -> &'static str {
    const VALUE: Option<&str> = option_env!("PKGDATADIR");
    VALUE.unwrap()
}

pub const fn gettext_package() -> &'static str {
    const VALUE: Option<&str> = option_env!("GETTEXT_PACKAGE");
    VALUE.unwrap()
}

pub const fn locale_dir() -> &'static str {
    const VALUE: Option<&str> = option_env!("LOCALEDIR");
    VALUE.unwrap()
}
