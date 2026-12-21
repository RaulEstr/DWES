<?= $this->extend("plantillas/v_plantilla") ?>
<?= $this->section("principal") ?>

<div class="d-flex justify-content-end p-3 border-bottom">
    <?php
        echo form_open(site_url()."/login");
        echo form_submit("submitIrALogin", "IDENTIFICARSE", ["class" => "btn btn-outline-primary"]);
        echo form_close();
    ?>
</div>

<div class="container py-5">
    <div class="row justify-content-center">
        <div class="col-12 col-md-7 col-lg-5">
            <div class="card shadow-sm">
                <div class="card-body p-4">
                    <h2 class="h4 mb-3 text-center">Seguimiento</h2>
                    <?php
                        echo form_open(site_url());
                        echo '<div class="input-group">';
                            echo form_input("codigo", "", ["class" => "form-control"]);
                            echo form_submit("submitSeguimiento", "VER SEGUIMIENTO", ["class" => "btn btn-primary"]);
                        echo '</div>';
                        echo form_close();
                    ?>
                </div>
            </div>
        </div>
    </div>
</div>

<?= $this->endSection() ?>