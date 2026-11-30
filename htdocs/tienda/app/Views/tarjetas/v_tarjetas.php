<?= $this->extend("plantillas/v_plantilla") ?>
<?= $this->section("principal") ?>
<?php
    /** 
    * @var object $cliente
        // Objeto MCliente
        // (int) id, (string) nombre, (string) apellido1, (string) apellido2, (char) sexo, (date) fecha_nac
        // (string) email, (string) direccion, (string) municipio, (string) provincia, (string) cp, (int), ranking
    * @var array $tarjetas
        // Array de objetos MTarjetas
        // (int) id, (string) numero, (string) cvc, (date) fecha_caducidad, (int) cliente
    **/

    if(session()->getFlashdata("cantTarjetas")) {
        echo "<p>".session()->getFlashdata("cantTarjetas")." tarjetas añadidas</p>";
    }
    if($cliente == null) {
        echo "<h2>El cliente no existe</h2>";
    }
    else{
        echo "<h2>$cliente->nombre $cliente->apellido1 $cliente->apellido2</h2>";
        echo "<hr>";
        echo "<h2>TARJETAS EN BD</h2>";
        if(count($tarjetas) == 0) {
            echo "<p>No hay tarjetas</p>";
        }
        else {
            echo "<table>";
            echo "<tr><th>NUMERO</th><th>CVD</th><th>FECHA DE CADUCIDAD</th></tr>";
            foreach($tarjetas as $tarjeta) {
                echo "<tr>";
                    echo "<td>$tarjeta->numero</td>";
                    echo "<td>$tarjeta->cvc</td>";
                    echo "<td>$tarjeta->fecha_caducidad</td>";
                echo "</tr>";
            }
            echo "</table>";
        }
    }
?>
<?= $this->endSection() ?>