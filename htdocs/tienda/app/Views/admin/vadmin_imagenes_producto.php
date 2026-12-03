<?php

/**
 * @var array $imagenes
   // Array de objetos MImagenes
   // (int) ind, (string) nombre, (int) producto
**/

echo "<h2>Imagenes</h2>";

if(count($imagenes) == 0) {
    echo "<p>Sin imagenes</p>";
}
else{
    echo "<table>";
        echo "<tr>";
            foreach($imagenes as $imagen) {
                echo "<td>";
                    $img = base_url()."/imgs/$imagen->nombre";
                    echo "<img src=\"$img\" width=\"70\">";
                echo "</td>";
            }
        echo "</tr>";
    echo "</table>";
}

echo "<hr>";

echo form_open_multipart();
    echo form_upload("userfile");
    echo form_submit("submitUpload", "Subir imagen");
echo form_close();

if(session()->getFlashdata("errorUpload")) {
    echo "<p>".session()->getFlashdata("errorUpload")."</p>";
}

echo "<hr>";