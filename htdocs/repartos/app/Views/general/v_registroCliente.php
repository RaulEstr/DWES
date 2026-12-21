<?= $this->extend("plantillas/v_plantilla") ?>
<?=  $this->section("principal") ?>

<?php 

    if(session()->getFlashdata("exiteEmail")) {
        echo "<p>".session()->getFlashdata("exiteEmail")."</p>";
    }

    echo form_open();
    echo form_label("Nombre: ");
    echo form_input("nombre");
    echo "<br>";
    echo form_label("Direccion: ");
    echo form_input("direccion");
    echo "<br>";
    echo form_label("Email: ");
    echo form_input("email", session()->get("email"));
    echo form_label("Password: ");
    echo form_password("password", session()->get("password"));
    echo "<br>";
    echo form_submit("submitRegistroCliente", "REGISTRAR CLIENTE");
    echo form_close();
?>

<?=  $this->endSection() ?>