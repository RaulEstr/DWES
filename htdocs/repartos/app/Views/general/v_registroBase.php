<?= $this->extend("plantillas/v_plantilla") ?>
<?=  $this->section("principal") ?>

<?php 

    /**
     * @var array $tipos
    **/

    echo "<h2>¿QUE TIPO DE USUARIO QUIERES CREAR?</h2>";
    echo form_open();
    foreach($tipos as $tipo) {
        echo form_radio("tipo", $tipo->tipo, true);
        echo form_label($tipo->tipo);
        echo "<br>";
    }
    echo form_submit("submitPaso1", "CONTINUAR");
    echo form_close();
?>

<?=  $this->endSection() ?>