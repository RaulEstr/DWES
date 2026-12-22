<nav class="navbar navbar-expand mb-4 border-bottom">
    <div class="container-fluid">
        <ul class="navbar-nav w-100 align-items-center gap-2">
            <?php 
                if(url_is("cliente/panel*")) {
                    echo "<li class=\"nav-item \"><a class=\"nav-link active fw-bold\" href=\"".site_url()."/cliente/panel"."\">Paquetes sin aceptar</a></li>";
                }
                else {
                    echo "<li class=\"nav-item\"><a class=\"nav-link\" href=\"".site_url()."/cliente/panel"."\">Paquetes sin aceptar</a></li>";
                }

                if(url_is("cliente/encurso*")) {
                    echo "<li class=\"nav-item\"><a class=\"nav-link active fw-bold\" href=\"".site_url()."/cliente/encurso"."\">Paquetes en curso</a></li>";
                }
                else {
                    echo "<li class=\"nav-item\"><a class=\"nav-link\" href=\"".site_url()."/cliente/encurso"."\">Paquetes en curso</a></li>";
                }

                if(url_is("cliente/historial*")) {
                    echo "<li class=\"nav-item\"><a class=\"nav-link active fw-bold\" href=\"".site_url()."/cliente/historial"."\">Historial</a></li>";
                }
                else {
                    echo "<li class=\"nav-item\"><a class=\"nav-link\" href=\"".site_url()."/cliente/historial"."\">Historial</a></li>";
                }

                if(url_is("cliente/sinaceptar*")) {
                    echo "<li class=\"nav-item\"><a class=\"nav-link active fw-bold\" href=\"".site_url()."/cliente/sinaceptar"."\">ENVÍOS SIN ACEPTAR</a></li>";
                }
                else {
                    echo "<li class=\"nav-item\"><a class=\"nav-link\" href=\"".site_url()."/cliente/sinaceptar"."\">ENVÍOS SIN ACEPTAR</a></li>";
                }
                
                echo "<li class=\"nav-item ms-auto\"><a class=\"nav-link\" href=\"".site_url()."/cliente/logout"."\">Cerrar sesion</a></li>";
            ?>
        </ul>
    </div>
</nav>