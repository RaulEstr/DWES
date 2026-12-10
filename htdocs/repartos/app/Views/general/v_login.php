<?= $this->extend("plantillas/v_plantilla") ?>
<?=  $this->section("principal") ?>


<?php 
    if(session()->getFlashdata("exiteEmail")) {
        echo "<p>".session()->getFlashdata("exiteEmail")."</p>";
    }

    if(session()->getFlashdata("usuarioRegistrado")) {
        echo "<p>".session()->getFlashdata("usuarioRegistrado")."</p>";
    }

    if(session()->getFlashdata("loginIncorrecto")) {
        echo "<p>".session()->getFlashdata("loginIncorrecto")."</p>";
    }

    echo form_open("");
    echo form_input("email", "", ["type"=>"email","placeholder"=>"ejemplo@gmail.com"]);
    echo form_password("password");
    echo form_submit("submitLogin", "LOGIN");
    echo form_submit("submitRegistro", "REGISTRARSE");
    echo form_close();
?>


<?=  $this->endSection() ?>