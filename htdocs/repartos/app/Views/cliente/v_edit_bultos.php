<div class="container">
    <div class="row justify-content-center">
        <div class="col">
            <?php

                /**
                 * @var array $bultos
                **/

                echo "<h2>Bultos actuales</h2>";
                echo "<table class=\"table table-striped\">";
                echo "<tr><th>PESO</th><th>URGENTE</th><th>FRÁGIL</th></tr>";
                $peso = 0;
                foreach($bultos as $bulto) {
                    $peso += $bulto->peso;
                    echo "<tr>";
                        echo "<td>$bulto->peso</td>";
                        if($bulto->urgente) {
                            echo "<td>SI</td>";
                        }
                        else {
                            echo "<td>NO</td>";
                        }

                        if($bulto->fragil) {
                            echo "<td>SI</td>";
                        }
                        else {
                            echo "<td>NO</td>";
                        }
                    echo "</tr>";
                }
                echo "</table>";
                echo "<p>TOTAL: $peso kg</p>";
            ?>
        </div>
        <div class="col">
            <?php
            echo "<h2>Bulto nuevo</h2>";
            if(session()->getFlashdata("pesoMal")) {
                echo "<p>".session()->getFlashdata("pesoMal")."</p>";
            }
            echo form_open();
            echo "<table class=\"table\">";
                echo "<tr>";
                    echo "<th>".form_label("PESO")."</th>";
                    echo "<td>".form_input("peso", "", "", "number")."</td>";
                echo "</tr>";
                echo "<tr>";
                    echo "<th>".form_label("URGENTE")."</th>";
                    echo "<td>".form_checkbox("urgente", "urgente")."</td>";
                echo "</tr>";
                echo "<tr>";
                    echo "<th>".form_label("FRÁGIL")."</th>";
                    echo "<td>".form_checkbox("fragil", "urgente")."</td>";
                echo "</tr>";
                echo "<tr>";
                echo "<td colspan=\"2\">".form_submit("submitBulto", "AÑADIR")."</td>";
                echo "</tr>";
            echo "</table>";

            
            ?>
        </div>
    </div>
</div>



