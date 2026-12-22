<?= $this->extend("plantillas/v_plantilla") ?>
<?= $this->section("principal") ?>

<?php 

/**
 * @var array $envios
**/

if(count($envios) == 0) {
    echo "<p>No hay envíos sin aceptar</p>";
}
else{
    echo "<table class=\"table table-striped\">";
    echo "<tr><th>Codigo</th><th>Direccion</th><th>Instrucciones</th><th>Comisión</th><th>Fecha Entrega</th><th>Bultos</th><th></th></tr>";
    foreach($envios as $envio) {
        echo "<tr>";
            echo "<td>".$envio->codigo."</td>";
            echo "<td>".$envio->direccion."</td>";
            echo "<td>".$envio->instrucciones."</td>";
            echo "<td>".$envio->comision."€</td>";
            echo "<td>".$envio->fecha_entrega."</td>";
            echo "<td>".count($envio->bultos)."</td>";
            echo "<td><a href=\"".site_url()."/cliente/sinaceptar/aniadirbulto/$envio->id"."\">Añadir Bulto</a></td>";
        echo "</tr>";
    }
    echo "</table>";
}

?>

<?=  $this->endSection() ?>