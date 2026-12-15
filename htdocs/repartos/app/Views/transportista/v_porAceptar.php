<?= $this->extend("plantillas/v_plantilla") ?>
<?=  $this->section("principal") ?>

<?php 

/**
 * @var array $enviosBien
 * @var array $enviosMal
 */

    if(count($enviosBien) == 0 && count($enviosMal) == 0) {
        echo "<h2>No hay paquetes sin aceptar</h2>";
    }
    else {
        if(count($enviosBien) == 0) {
            echo "<h2>No hay envios con buena comisión</h2>";
        }
        else {
            echo "<h2>Envios con buena comisión</h2>";
            echo "<table class=\"table table-striped\">";
            echo "<tr><th>Comisión</th><th>Codigo</th><th>Direccion de entrega</th><th>Fecha de entrega</th><th>Bultos</th><th>Peso</th><th></th></tr>";
            foreach($enviosBien as $envio) {
                echo form_open();
                echo form_hidden("id", $envio->id);
                echo "<tr>";
                echo "<td>".$envio->comision."€</td>";
                    echo "<td>$envio->codigo</td>";
                    echo "<td>$envio->direccion</td>";
                    echo "<td>$envio->fecha_entrega</td>";
                    echo "<td>".count($envio->bultos)."</td>";
                    $peso = 0;
                    foreach($envio->bultos as $bulto) {
                        $peso += $bulto->peso;
                    }
                    echo "<td>".$peso."kg</td>";
                    echo "<td>".form_submit("submitAceptar", "ACEPTAR ENVIO")."</td>";
                echo "</tr>";
                echo form_close();
            }
            echo "</table>";
        }

        if(count($enviosMal) != 0) {
            echo "<h2>Envios con mala comisión</h2>";
            echo "<table class=\"table table-striped\">";
            echo "<tr><th>Comisión</th><th>Codigo</th><th>Direccion de entrega</th><th>Fecha de entrega</th><th>Bultos</th><th>Peso</th><th></th></tr>";
            foreach($enviosMal as $envio) {
                echo form_open();
                echo form_hidden("id", $envio->id);
                echo "<tr>";
                echo "<td>".$envio->comision."€</td>";
                    echo "<td>$envio->codigo</td>";
                    echo "<td>$envio->direccion</td>";
                    echo "<td>$envio->fecha_entrega</td>";
                    echo "<td>".count($envio->bultos)."</td>";
                    $peso = 0;
                    foreach($envio->bultos as $bulto) {
                        $peso += $bulto->peso;
                    }
                    echo "<td>".$peso."kg</td>";
                    echo "<td>".form_submit("submitAceptar", "ACEPTAR ENVIO")."</td>";
                echo "</tr>";
                echo form_close();
            }
            echo "</table>";
        } 
    }

?>

<?=  $this->endSection() ?>