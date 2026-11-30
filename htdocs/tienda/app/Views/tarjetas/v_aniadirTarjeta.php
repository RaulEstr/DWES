<?php

echo "<h3>Añadiendo tarjetas</h3>";
echo "<table>";
    echo "<tr><th>Numero</th><th>CVC</th><th>Fecha</th></tr>";
    echo form_open();
        echo "<tr>";
            echo "<td>".form_input("numero", "", ["maxlength"=>20])."</td>";
            echo "<td>".form_input("cvc", "", ["maxlength"=>3])."</td>";
            echo "<td>".form_input(["name"=>"fecha_caducidad", "type"=>"date", "value"=>set_value("fecha_caducidad", date("Y-m-d"))])."</td>";
            echo "<td>".form_submit("aniadirTarjeta", "AÑADIR TARJETA A SESION")."</td>";
        echo "</tr>";
    echo form_close();
echo "</table>";