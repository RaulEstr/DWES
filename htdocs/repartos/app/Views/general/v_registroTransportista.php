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
    echo form_label("Comision mínima: ");
    echo form_input("comision_minima", "", "", "number");
    echo "<br>";
    echo form_label("Email: ");
    echo form_input("email", session()->get("email"));
    echo form_label("Password: ");
    echo form_password("password", session()->get("password"));
    echo "<br>";
    echo form_submit("submitRegistroTransportista", "REGISTRAR TRANSPORTISTA");
    echo form_close();
?>

<?=  $this->endSection() ?>