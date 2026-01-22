<?php

use CodeIgniter\Router\RouteCollection;

/**
 * @var RouteCollection $routes
 */
$routes->get('/', 'ItemController::index');

$routes->group('items', static function ($routes) {
    $routes->get('list', 'ItemController::index');
    $routes->post("search","ItemController::itemSearch");
    $routes->get('view/(:num)', 'ItemController::viewItem/$1');
});