<?php
/**
 * The base configuration for WordPress
 *
 * The wp-config.php creation script uses this file during the installation.
 * You don't have to use the web site, you can copy this file to "wp-config.php"
 * and fill in the values.
 *
 * This file contains the following configurations:
 *
 * * Database settings
 * * Secret keys
 * * Database table prefix
 * * Localized language
 * * ABSPATH
 *
 * @link https://wordpress.org/support/article/editing-wp-config-php/
 *
 * @package WordPress
 */

// ** Database settings - You can get this info from your web host ** //
/** The name of the database for WordPress */
define( 'DB_NAME', 'local' );

/** Database username */
define( 'DB_USER', 'root' );

/** Database password */
define( 'DB_PASSWORD', 'root' );

/** Database hostname */
define( 'DB_HOST', 'localhost' );

/** Database charset to use in creating database tables. */
define( 'DB_CHARSET', 'utf8' );

/** The database collate type. Don't change this if in doubt. */
define( 'DB_COLLATE', '' );

/**#@+
 * Authentication unique keys and salts.
 *
 * Change these to different unique phrases! You can generate these using
 * the {@link https://api.wordpress.org/secret-key/1.1/salt/ WordPress.org secret-key service}.
 *
 * You can change these at any point in time to invalidate all existing cookies.
 * This will force all users to have to log in again.
 *
 * @since 2.6.0
 */
define( 'AUTH_KEY',          'M{u|RO,*!UXXt[aL)A~}&<Y_lPg}];];Kr 3xBIT&0m*O(q2[-AeBU2UqVZPwA%2' );
define( 'SECURE_AUTH_KEY',   ',sU0cX?xJe8b+B8%j7Y<FSh]8`{9T#0B}s[nY[dYR{s`g9-cK*{BG 7@m18D#uP^' );
define( 'LOGGED_IN_KEY',     'ehTmrK9]`xn.-?M.Z]-Dr$9{i$|zg/iHRU`N>1_X1QjOLf^F^1~ HB0,>PrU?-f2' );
define( 'NONCE_KEY',         'NpZ^brZdUCDDfoh4&D[Sz[[WmLFV#wFGP~tuT&$RB+J Isf*:k0{I5dIS:52hY2L' );
define( 'AUTH_SALT',         '}OW1?YG/{<8-OkwhI~ii6hLw`RVifh#qYCQT87sT)lsBUdfLqygzFw}dyj.Szr$A' );
define( 'SECURE_AUTH_SALT',  '9n!|uNebsTsekR,A9aeHzTK<$u/t?WyE4Pw3,|on}jA*}ui2/r|j%>h;5f3~CGo8' );
define( 'LOGGED_IN_SALT',    'xT2sOmV$C5-D&I{6ipAk+!ictIf|X*i&O`0>~K8:0NFLRQ1wPG7)tmdP[,ZE6zCb' );
define( 'NONCE_SALT',        'd(y4$?ZX3ufEH..<OKf=zdD!m,f]LeySijYK{Age[WE+[M/B;s<$l7@NVjsY3:JD' );
define( 'WP_CACHE_KEY_SALT', '.MSilj5#y(K&&ZUmu$s<E HF&?vL!C(sXRFq8lT3JJ_$lAj%:W[,Vgni+A0+n4&N' );


/**#@-*/

/**
 * WordPress database table prefix.
 *
 * You can have multiple installations in one database if you give each
 * a unique prefix. Only numbers, letters, and underscores please!
 */
$table_prefix = 'wp_';


/* Add any custom values between this line and the "stop editing" line. */



/**
 * For developers: WordPress debugging mode.
 *
 * Change this to true to enable the display of notices during development.
 * It is strongly recommended that plugin and theme developers use WP_DEBUG
 * in their development environments.
 *
 * For information on other constants that can be used for debugging,
 * visit the documentation.
 *
 * @link https://wordpress.org/support/article/debugging-in-wordpress/
 */
if ( ! defined( 'WP_DEBUG' ) ) {
	define( 'WP_DEBUG', false );
}

define( 'WP_ENVIRONMENT_TYPE', 'local' );
/* That's all, stop editing! Happy publishing. */

/** Absolute path to the WordPress directory. */
if ( ! defined( 'ABSPATH' ) ) {
	define( 'ABSPATH', __DIR__ . '/' );
}

/** Sets up WordPress vars and included files. */
require_once ABSPATH . 'wp-settings.php';
