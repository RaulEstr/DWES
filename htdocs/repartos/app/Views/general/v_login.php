<?= $this->extend("plantillas/v_plantilla") ?>
<?=  $this->section("principal") ?>


<div class="container py-5">
    <div class="row justify-content-center">
        <div class="col-5">
            <div class="card shadow-sm">
                <div class="card-body p-4">
                    <h2 class="h4 mb-3 text-center">IDENTIFICARSE</h2>
                        <?php 
                            if(session()->getFlashdata("usuarioRegistrado")) {
                                echo "<p>".session()->getFlashdata("usuarioRegistrado")."</p>";
                            }

                            if(session()->getFlashdata("loginIncorrecto")) {
                                echo "<p>".session()->getFlashdata("loginIncorrecto")."</p>";
                            }

                            echo form_open("");
                            echo form_input("email", "", ["type"=>"email","placeholder"=>"ejemplo@gmail.com", "class" => "form-control"]);
                            echo form_password("password", "", ["class" => "form-control"]);
                            echo form_submit("submitLogin", "LOGIN", ["class" => "btn btn-primary"]);
                            echo form_submit("submitRegistro", "REGISTRARSE", ["class" => "btn btn-primary"]);
                            echo form_close();
                        ?>
                </div>
            </div>
        </div>
    </div>
</div>


<?=  $this->endSection() ?>