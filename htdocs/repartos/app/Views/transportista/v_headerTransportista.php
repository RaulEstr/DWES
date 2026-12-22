<nav class="navbar navbar-expand mb-4 border-bottom">
    <div class="container-fluid">
        <ul class="navbar-nav w-100 align-items-center gap-2">
            <?php 

                if(url_is("transportista/panel*")) {
                    echo "<li class=\"nav-item\"><a class=\"nav-link active fw-bold\" href=\"".site_url()."/transportista/panel"."\">Paquetes aceptados</a></li>";
                }
                else {
                    echo "<li class=\"nav-item\"><a class=\"nav-link\" href=\"".site_url()."/transportista/panel"."\">Paquetes aceptados</a></li>";
                }

                if(url_is("transportista/poraceptar*")) {
                    echo "<li class=\"nav-item\"><a class=\"nav-link active fw-bold\" href=\"".site_url()."/transportista/poraceptar"."\">Paquetes por aceptar</a></li>";
                }
                else{
                    echo "<li class=\"nav-item\"><a class=\"nav-link\" href=\"".site_url()."/transportista/poraceptar"."\">Paquetes por aceptar</a></li>";
                }
                
                if(url_is("transportista/historial*")) {
                    echo "<li class=\"nav-item\"><a class=\"nav-link active fw-bold\" href=\"".site_url()."/transportista/historial"."\">Historial</a></li>";
                }
                else{
                    echo "<li class=\"nav-item\"><a class=\"nav-link\" href=\"".site_url()."/transportista/historial"."\">Historial</a></li>";
                }

                if(url_is("transportista/revocar*")) {
                    echo "<li class=\"nav-item\"><a class=\"nav-link active fw-bold\" href=\"".site_url()."/transportista/revocar"."\">REVOCAR ENVÍOS</a></li>";
                }
                else {
                    echo "<li class=\"nav-item\"><a class=\"nav-link\" href=\"".site_url()."/transportista/revocar"."\">REVOCAR ENVÍOS</a></li>";
                }
                
                echo "<li class=\"nav-item ms-auto\"><a class=\"nav-link\" href=\"".site_url()."/transportista/logout"."\">Cerrar sesion</a></li>";
            ?>
        </ul>
    </div>
</nav>