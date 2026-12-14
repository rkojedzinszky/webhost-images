# webhost-images

Simple ssh image and apache based images to serve static/php content.

For web images the to-be server content should be placed under /var/www/html.

## PHP versions

As of 2026-12-14:

| PHP version | Status | Latest full image path |
| --- | --- | --- |
| 8.3 | Built | `ghcr.io/rkojedzinszky/webhost-images/php83:20261213` |
| 8.4 | Built | `ghcr.io/rkojedzinszky/webhost-images/php84:20261213` |
| 8.5 | Built | `ghcr.io/rkojedzinszky/webhost-images/php85:20261213` |
| 8.2 | Soon end of life; no longer built | `ghcr.io/rkojedzinszky/webhost-images/php82:20261213` |

## Apache+PHP-FPM

By default the php images will use apache+mod_php to run PHP code. Howewer, if needed, the image can be used to run PHP code
with php-fpm. For this, two containers shall be started, one with command `httpd-php-fpm`, and the other with `php-fpm`.
The two containers must share a common `/tmp` where the php-fpm socket will be placed.

The PHP image exposes these `php.ini` settings as environment variables:

| Environment variable | Default | PHP setting |
| --- | --- | --- |
| `PHP_UPLOAD_MAX_FILESIZE` | `20M` | [`upload_max_filesize`](https://www.php.net/manual/en/ini.core.php#ini.upload-max-filesize) |
| `PHP_POST_MAX_SIZE` | `32M` | [`post_max_size`](https://www.php.net/manual/en/ini.core.php#ini.post-max-size) |
| `PHP_MEMORY_LIMIT` | `128M` | [`memory_limit`](https://www.php.net/manual/en/ini.core.php#ini.memory-limit) |
| `PHP_MAX_EXECUTION_TIME` | `30` | [`max_execution_time`](https://www.php.net/manual/en/ini.core.php#ini.max-execution-time) |
| `PHP_MAX_INPUT_VARS` | `1000` | [`max_input_vars`](https://www.php.net/manual/en/ini.core.php#ini.max-input-vars) |
| `PHP_MAX_INPUT_TIME` | `60` | [`max_input_time`](https://www.php.net/manual/en/ini.core.php#ini.max-input-time) |
| `PHP_DEFAULT_SOCKET_TIMEOUT` | `60` | [`default_socket_timeout`](https://www.php.net/manual/en/ini.core.php#ini.default-socket-timeout) |
| `PHP_DATE_TIMEZONE` | `UTC` | [`date.timezone`](https://www.php.net/manual/en/datetime.configuration.php#ini.date.timezone) |
