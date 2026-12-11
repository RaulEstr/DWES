<?php
    echo "<hr>";
    echo form_open();
        echo "<table>";
            echo form_fieldset("Bultos");
                echo "<tr>";
                    echo "<td>".form_label("Peso")."</td>";
                    echo "<td>".form_input("peso")."</td>";
                echo "</tr>";
                echo "<tr>";
                    echo "<td>".form_checkbox("fragil", "fragil")."</td>";
                    echo "<td>".form_label("Fragil")."</td>";
                echo "</tr>";
                echo "<tr>";
                    echo "<td>".form_checkbox("urgente", "urgente")."</td>";
                    echo "<td>".form_label("Urgente")."</td>";
                echo "</tr>";
                echo "<tr>";
                    echo "<td colspan=\"2\">".form_submit("submitAniadirBulto", "AÑADIR BULTO")."</td>";
                echo "</tr>";
            echo form_fieldset_close();
        echo "</table>";
    echo form_close();

    $bultos = session()->get("bultos");
    if($bultos) {
        echo "HACER PROXIMO DIA, HAY BULTOS";
    }

    echo form_open();
        echo "<table>";
            echo form_fieldset("Datos de envio");
                echo "<tr>";
                    echo "<td>".form_label("Direccion")."</td>";
                    echo "<td>".form_input("direccion")."</td>";
                echo "</tr>";
                echo "<tr>";
                    echo "<td>".form_label("Email")."</td>";
                    echo "<td>".form_input("email")."</td>";
                echo "</tr>";
                echo "<tr>";
                    echo "<td>".form_label("Telefono")."</td>";
                    echo "<td>".form_input("telefono")."</td>";
                echo "</tr>";
                echo "<tr>";
                    echo "<td>".form_label("Fecha de entrega")."</td>";
                    echo "<td>".form_input(["type"=>"date", "name"=>"fecha_entrega"])."</td>";
                echo "</tr>";
                echo "<tr>";
                    echo "<td>".form_label("Comision")."</td>";
                    echo "<td>".form_input("comision")."</td>";
                echo "</tr>";
                echo "<tr>";
                    echo "<td colspan=\"2\">".form_submit("submitAniadirEnvio", "CREAR ENVIO")."</td>";
                echo "</tr>";
            echo form_fieldset_close();
        echo "</table>";
    echo form_close();

    if(session()->getFlashdata("error")) {
        echo "<p>".session()->getFlashdata("error")."</p>";
    }
    echo "<hr>";
?>