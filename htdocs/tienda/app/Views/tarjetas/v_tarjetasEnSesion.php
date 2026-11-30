<?php

/** 
* @var object $cliente
    // Objeto MCliente
    // (int) id, (string) nombre, (string) apellido1, (string) apellido2, (char) sexo, (date) fecha_nac
    // (string) email, (string) direccion, (string) municipio, (string) provincia, (string) cp, (int), ranking
* @var array $tarjetas
    // Array de objetos MTarjetas (NO SE USA)
    // (int) id, (string) numero, (string) cvc, (date) fecha_caducidad, (int) cliente
* @var array $tarjetasSesion
    // Array asociativo de tarjetas
    // (string) numero, (string) cvc, (date) fecha_caducidad
**/

echo "<hr>";

echo "<h2>TARJETAS NUEVAS</h2>";
echo "<table>";
    echo "<tr><th>Numero</th><th>CVC</th><th>Fecha</th></tr>";
    foreach($tarjetasSesion as $tarjeta) {
        echo "<tr>";
            echo "<td>$tarjeta->numero</td>";
            echo "<td>$tarjeta->cvc</td>";
            echo "<td>$tarjeta->fecha_caducidad</td>";
        echo "</tr>";
    }
    echo "<tr><td colspan=\"3\">".anchor("/tarjetas/grabar/$cliente->id", "GRABAR TARJETAS NUEVAS")."</td></tr>";
    echo "<tr><td colspan=\"3\">".anchor("/tarjetas/reset/$cliente->id", "RESET")."</td></tr>";
echo "</table>";
