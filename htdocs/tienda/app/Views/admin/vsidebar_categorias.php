<style>  .nav-item.active  {
  background: pink;  color: rebeccapurple;
}</style>


<nav id="sidebarMenu" class="col-md-3 col-lg-2 d-md-block bg-light sidebar collapse">
      <div class="position-sticky pt-3">
        <ul class="nav flex-column">         
            <h4>CATEGORIAS</h4>
            <?php 
                $s = session();
                /** @var array $categorias */
                $claseLink=(!($s->get("idcat")))?"nav-item active":"nav-item";
                $enlace=site_url()."/admin";
                
                echo "<li class='$claseLink'>";       
                echo "<a class=\"nav-item \" aria-current=\"page\" href=\"$enlace\">";                   
                  echo "TODAS";
                echo "</a>";
                echo "</li>";
                
                
                foreach ($categorias as $categoria) {
                    $claseLink=($s->get("idcat") == $categoria->id)?"nav-item active":"nav-item";
                    $enlace=site_url()."/admin/$categoria->id";
                    echo "<li class='$claseLink'>";
                    echo "<a class=\"nav-link \" aria-current=\"page\" href=\"$enlace\">";                   
                            echo $categoria->nombre;                    
                    echo "</a>";
                    echo "</li>";
                }
            ?>       
        </ul>
      </div>
    </nav>

