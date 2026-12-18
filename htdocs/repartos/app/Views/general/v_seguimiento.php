<?= $this->extend("plantillas/v_plantilla") ?>
<?=  $this->section("principal") ?>

<?php 

    /**
     * @var object $envio
    **/
    
    echo form_open();
    echo form_hidden("id", $envio->id);
    echo "<table>";
        echo "<tr>";
            echo "<td>Codigo: </td>";
            echo "<td>$envio->codigo</td>";
        echo "</tr>";
        echo "<tr>";
            echo "<td>Estado: </td>";
            echo "<td>$envio->textoEstado</td>";
        echo "</tr>";
        echo "<tr>";
            echo "<td>Fecha de entrega prevista: </td>";
            echo "<td>$envio->fecha_entrega</td>";
        echo "</tr>";
        echo "<tr>";
            echo "<td>Incidencias: </td>";
            if(count($envio->incidencias) == 0) {
                echo "<td>Sin incidencias</td>";
            }
            else {
                echo "<td><ul>";
                foreach($envio->incidencias as $incidencia) {
                    echo "<li>$incidencia->incidencia</li>";
                }
                echo "</ul></td>";
            }
            
        echo "</tr>";
        if($envio->textoEstado != "Entregado") {
            echo "<tr>";
                echo "<td>".form_textarea("instrucciones", $envio->instrucciones?$envio->instrucciones:"", ["placeholder"=>"Añadir instrucciones..."])."</td>";
                echo "<td>".form_submit("submitInstrucciones", $envio->instrucciones?"Cambiar instrucciones": "Añadir instrucciones")."</td>";
            echo "</tr>";
        }
        else {
            echo "<tr>";
                echo "<td>Instrucciones: </td>";
                echo "<td>".($envio->instrucciones?$envio->instrucciones : "Sin instrucciones")."</td>";
            echo "</tr>";
        }
    echo "</table>";
    echo "<a href=\"".site_url()."\">Volver a la página de inicio</a>";

?>

<?=  $this->endSection() ?>