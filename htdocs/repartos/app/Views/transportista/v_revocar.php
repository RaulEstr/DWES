<?= $this->extend("plantillas/v_plantilla") ?>
<?=  $this->section("principal") ?>

<div class="container">
    <div class="row justify-content-center">
        <div class="col">

        <?php 

        /**
         * @var array $envios 
        **/

        if(session()->getFlashdata("cantidadRevocados")) {
            echo "<p>".session()->getFlashdata("cantidadRevocados")."</p>";
        }

        if(count($envios) == 0) {
            echo "<h2>No hay envios con posibilidad de revocar</h2>";
        }
        else{
            echo form_open();
            echo "<table class=\"table\">";
            foreach($envios as $envio) {
                if(count($envio->incidencias) == 0) {
                    echo "<tr>";
                        echo "<td>";
                            echo form_label("ENVÍO Nº ".$envio->codigo.", ".count($envio->bultos)." bultos, dirección: ".$envio->direccion.", ".$envio->comision."€ de comisión");
                        echo "</td>";
                        echo "<td>";
                            echo form_checkbox("aRevocar[]", $envio->id);
                        echo "</td>";
                    echo "</tr>";
                }
            }
            echo "</table>";

            echo form_submit("submitRevocar", "REVOCAR");
            echo form_close();
        }

        ?>
        </div>
    </div>
</div>

<?=  $this->endSection() ?>