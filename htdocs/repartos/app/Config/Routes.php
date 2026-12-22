<?php

use CodeIgniter\Router\RouteCollection;

/** @var RouteCollection $routes */
// General
$routes->match(["GET", "POST"], "/", "CGeneral::index");
$routes->match(["GET", "POST"], "/login", "CGeneral::login");
$routes->match(["GET", "POST"], "/seguimiento/(:any)", "CGeneral::seguimiento/$1");

// Cliente
$routes->match(["GET", "POST"], "/cliente/panel", "CCliente::index");
$routes->match(["GET", "POST"], "/cliente/panel/aniadir", "CCliente::aniadir");
$routes->match(["GET", "POST"], "/cliente/panel/editar/(:any)", "CCliente::editar/$1");
$routes->get("/cliente/encurso", "CCliente::enCurso");
$routes->get("/cliente/historial", "CCliente::historial");
$routes->get("/cliente/logout", "CCliente::cerrarSesion");

// Transportista
$routes->match(["GET", "POST"], "/transportista/panel", "CTransportista::index");
$routes->match(["GET", "POST"], "/transportista/panel/(:any)", "CTransportista::indexContacto/$1");
$routes->match(["GET", "POST"], "/transportista/poraceptar", "CTransportista::porAceptar");
$routes->match(["GET", "POST"], "/transportista/historial", "CTransportista::historial");
$routes->get("/transportista/logout", "CTransportista::cerrarSesion");

// Examen
$routes->get("/cliente/sinaceptar", "CCliente::sinAceptar");
$routes->match(["GET", "POST"], "/cliente/sinaceptar/aniadirbulto/(:any)", "CCliente::aniadirBulto/$1");
$routes->match(["GET", "POST"], "/transportista/revocar", "CTransportista::revocar");