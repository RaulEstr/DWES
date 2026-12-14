<?= $this->extend("plantillas/v_plantilla") ?>
<?=  $this->section("principal") ?>

<?php 

/**
 * @var array $envios
 * @var object $envioAEeditar
 * @var bool $aniadir
 */

    if(count($envios) == 0) {
        echo "<h2>No hay paquetes sin aceptar</h2>";
    }
    else {
        echo "<table class=\"table table-striped\">";
        echo "<tr><th>Codigo</th><th>Direccion de entrega</th><th>Comision de transportista</th><th>Fecha estimada</th><th>Bultos</th><th></th><th></th></tr>";
        foreach($envios as $envio) {
            echo form_open();
            echo form_hidden("id", $envio->id);
            echo "<tr>";
                echo "<td>$envio->codigo</td>";
                echo "<td>$envio->direccion</td>";
                echo "<td>".$envio->comision."€</td>";
                echo "<td>$envio->fecha_entrega</td>";
                echo "<td>".count($envio->bultos)."</td>";
                echo "<td>".form_submit("submitEditar", "EDITAR")."</td>";
                echo "<td>".form_submit("submitBorrar", "BORRAR")."</td>";
            echo "</tr>";
            echo form_close();
        }
        echo "</table>";
    }

    if(isset($envioAEeditar)) {
        $datos["envio"] = $envioAEeditar;
        echo view("cliente/v_editarEnvio", $datos);
    }

    if(isset($aniadir)) {
        echo view("cliente/v_aniadirEnvio");
    }
    else {
        echo "<a href=\"".site_url()."/cliente/panel/aniadir"."\"><button><i class=\"bi bi-plus-square\"></i> Nuevo envio</button></a>";
    }

?>

<?=  $this->endSection() ?>