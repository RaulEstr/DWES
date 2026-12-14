<?php

use CodeIgniter\Router\RouteCollection;

/** @var RouteCollection $routes */
// General
$routes->match(["GET", "POST"], "/", "GeneralController::index");
$routes->match(["GET", "POST"], "/login", "GeneralController::login");
$routes->match(["GET", "POST"], "/seguimiento/(:any)", "GeneralController::seguimiento/$1");

// Cliente
$routes->match(["GET", "POST"], "/cliente/panel", "ClienteController::index");
$routes->match(["GET", "POST"], "/cliente/panel/aniadir", "ClienteController::aniadir");
$routes->match(["GET", "POST"], "/cliente/panel/editar/(:any)", "ClienteController::editar/$1");
$routes->match(["GET", "POST"], "/cliente/encurso", "ClienteController::enCurso");

// Transportista
$routes->match(["GET", "POST"], "/transportista/panel", "TransportistaController::index");