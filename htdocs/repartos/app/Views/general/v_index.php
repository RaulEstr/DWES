<?= $this->extend("plantillas/v_plantilla") ?>
<?=  $this->section("principal") ?>

<?php 

    
    // Boton para ir al login
    echo form_open(site_url()."/login");
    echo form_submit("submitLogin", "IDENTIFICARSE");
    echo form_close();

    // Formulario para ir al panel de seguimiento
    echo form_open(site_url());
    echo form_input("codigo");
    echo form_submit("submitSeguimiento", "VER SEGUIMIENTO");
    echo form_close();

?>

<?=  $this->endSection() ?>