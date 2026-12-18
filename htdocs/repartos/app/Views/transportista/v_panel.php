<?= $this->extend("plantillas/v_plantilla") ?>
<?=  $this->section("principal") ?>

<?php 

/**
 * @var array $envios
 * @var int $envioId
**/

if(count($envios) == 0) {
    echo "<h2>No tienes paquetes aceptados</h2>";
}
else{
    echo "<table class=\"table table-striped\">";
        echo "<tr><th>Comisión</th><th>Codigo</th><th>Dirección</th><th>Bultos</th><th>Peso</th><th>Observaciones</th><th></th><th></th></tr>";
        foreach($envios as $envio) {
            echo form_open(site_url()."/transportista/panel");
            echo form_hidden("id", $envio->id);
            echo "<tr>";
                echo "<td>".$envio->comision."€</td>";
                echo "<td>$envio->codigo</td>";
                echo "<td>$envio->direccion</td>";
                echo "<td>".count($envio->bultos)."</td>";
                $peso = 0;
                $urgente = false;
                $fragil = false;
                foreach($envio->bultos as $bulto) {
                    $peso += $bulto->peso;
                    if($bulto->fragil) {
                        $fragil = true;
                    }
                    if($bulto->urgente) {
                        $urgente = true;
                    }
                }
                echo "<td>".$peso."kg</td>";
                echo "<td><ul>";
                    if($fragil) {
                        echo "<li>¡Fragil!</li>";
                    }
                    if($urgente) {
                        echo "<li>¡Urgente!</li>";
                    }
                echo "</ul></td>";
        
                if($envio->textoEstado == "Aceptado") {
                    echo "<td>".form_submit("submitRepartir", "REPARTIR")."</td>";
                }
                if($envio->textoEstado == "En reparto") {
                    echo "<td>".form_submit("submitEntregar", "MARCAR ENTRGADO")."</td>";
                }
                
                if(isset($abrirIncidencia) && $envioId == $envio->id) {
                    echo "<td>";
                    echo form_textarea("incidencia");
                    echo "<br>";
                    echo form_submit("submitGuardarIncidencia", "GUARDAR INDICENCIA");
                    echo "</td>";
                }
                else {
                    echo "<td>".form_submit("submitIncidencia", "AÑADIR INCIDENCIA")."</td>";
                }
            echo "</tr>";
            
            if(isset($envioId) && $envioId == $envio->id) {
                echo "<tr><th>Telefono</th><th>Email</th></tr>";
                echo "<tr><td>$envio->telefono</td><td>$envio->email</td></tr>";
            }
            else {
                echo "<tr>";
                    echo "<td colspan=\"8\"><a href=\"".site_url()."/transportista/panel/$envio->id"."\">Ver datos de contacto</a></td>";
                echo "</tr>";
            }  
            echo form_close();
        }
    echo "</table>";
}

?>


<?=  $this->endSection() ?>