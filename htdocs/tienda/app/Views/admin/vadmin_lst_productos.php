<?= $this->extend("admin/vlayout") ?>

<?=  $this->section("principal") ?>

<?php 

    /**
     * @var array $productos
       // array de objetos MProductos
    **/

    if(count($productos) == 0) {
        echo "<p>No hay productos</p>";
    }
    else {
        echo "<table>";
        echo "<tr><th>ID</th><th>Nombre</th><th>Precio</th><th>Stock</th><th></th></tr>";
        foreach($productos as $producto) {
            echo "<tr>";
                echo "<td>$producto->id</td>";
                echo "<td>$producto->nombre</td>";
                echo "<td>".$producto->precio."€</td>";
                echo "<td>$producto->stock</td>";
                echo "<td>".anchor(site_url()."/admin/editarproducto/$producto->id", "EDITAR")."</td>";
            echo "</tr>";
        }
        echo "</table>";
    }
    
?>

<?=  $this->endSection() ?>