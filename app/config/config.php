<?php

date_default_timezone_set('UTC');
error_reporting(E_ALL);
mb_internal_encoding('UTF-8');

$ds = DIRECTORY_SEPARATOR;
$app = Flight::app();

$app->path(__DIR__ . $ds . '..' . $ds . '..');

$viewsPath = __DIR__ . $ds . '..' . $ds . 'views';
$app->set('flight.base_url', '/');
$app->set('flight.case_sensitive', false);
$app->set('flight.log_errors', true);
$app->set('flight.handle_errors', false);
$app->set('flight.views.path', $viewsPath);
$app->set('flight.views.extension', '.php');

return [
	'db_dsn' => 'mysql:host=127.0.0.1;dbname=livraison;charset=utf8mb4',
	'views_path' => $viewsPath,
	'database'   => [
		'host'     => 'localhost',
		'dbname'   => 'livraison',
		'user'     => 'root',
		'password' => '',
	],
];