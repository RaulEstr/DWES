<?php

    /**
     * @var object $envio
     */
    echo "<hr>";
    echo form_open();
        echo form_hidden("id", $envio->id);
        echo "<table>";
            echo "<tr>";
                echo "<td>" . form_label("Codigo") . "</td>";
                echo "<td>" . form_input("direccion", $envio->codigo, ["readonly"=>"true"]) . "</td>";
            echo "</tr>";
            echo "<tr>";
                echo "<td>" . form_label("Direccion") . "</td>";
                echo "<td>" . form_input("direccion", $envio->direccion) . "</td>";
            echo "</tr>";
            echo "<tr>";
                echo "<td>" . form_label("Email") . "</td>";
                echo "<td>" . form_input("email", $envio->email) . "</td>";
            echo "</tr>";
            echo "<tr>";
                echo "<td>" . form_label("Telefono") . "</td>";
                echo "<td>" . form_input("telefono", $envio->telefono) . "</td>";
            echo "</tr>";
            echo "<tr>";
                echo "<td>" . form_label("Fecha de entrega") . "</td>";
                echo "<td>".form_input(["type"=>"date", "value"=>$envio->fecha_entrega, "name"=>"fecha_entrega"])."</td>";
            echo "</tr>";
            echo "<tr>";
                echo "<td>" . form_label("Comision") . "</td>";
                echo "<td>" . form_input("comision", $envio->comision) . "</td>";
            echo "</tr>";
            echo "<tr>";
                echo "<td colspan=\"2\">" . form_submit("submitEditarEnvio", "EDITAR ENVIO") . "</td>";
            echo "</tr>";
        echo "</table>";
    echo form_close();
    echo "<hr>";
