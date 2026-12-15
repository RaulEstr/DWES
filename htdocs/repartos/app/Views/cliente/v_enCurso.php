<?= $this->extend("plantillas/v_plantilla") ?>
<?=  $this->section("principal") ?>

<?php 

/**
 * @var array $envios
**/

    if(count($envios) == 0) {
        echo "<h2>No hay paquetes en curso</h2>";
    }
    else {
        echo "<table class=\"table table-striped\">";
        echo "<tr><th>Codigo</th><th>Direccion de entrega</th><th>Comision de transportista</th><th>Fecha estimada</th><th>Bultos</th><th>Estado</th><th>Incidencias</th></tr>";
        foreach($envios as $envio) {
            echo form_open();
            echo form_hidden("id", $envio->id);
            echo "<tr>";
                echo "<td>$envio->codigo</td>";
                echo "<td>$envio->direccion</td>";
                echo "<td>".$envio->comision."€</td>";
                echo "<td>$envio->fecha_entrega</td>";
                echo "<td>".count($envio->bultos)."</td>";
                echo "<td>$envio->textoEstado</td>";
                echo "<td>";
                    if(count($envio->incidencias) == 0) {
                        echo "Sin incidencias";
                    }
                    else {
                        echo "<ul>";
                        foreach($envio->incidencias as $incidencia) {
                            echo "<li>$incidencia->incidencia</li>";
                        }
                        echo "</ul>";
                    }
                echo "</td>";
            echo "</tr>";
            echo form_close();
        }
        echo "</table>";
    }
?>

<?=  $this->endSection() ?>