<?php

namespace App\Controllers;

use App\Controllers\BaseController;
use App\Models\MCategorias;
use App\Models\MImagenes;
use App\Models\MProductos;

class CAdminProductos extends BaseController
{

    protected MProductos $prodModel;
    protected MCategorias $catModel;
    protected MImagenes $imgModel;

    public function __construct() {
        $this->prodModel = new MProductos();
        $this->catModel = new MCategorias();
        $this->imgModel = new MImagenes();
    }

    public function index(int $idCat = 0) {
        $datos["categorias"] = $this->catModel->findAll();
        if($idCat == 0) {
            $datos["productos"] = $this->prodModel->findAll();
            $this->session->remove("idcat");
        }
        else {
            $datos["productos"] = $this->prodModel->where("categoria", $idCat)->orderBy("precio")->findAll();
            $this->session->set("idcat", $idCat);
        }
        return view("admin/vadmin_lst_productos", $datos);
    }

    public function editarProducto(int $idProd) {
        if($this->request->getPost("updateProducto")) {
            $post = $this->request->getPost(["nombre", "precio", "stock", "categoria"]);
            $this->prodModel->update($idProd, (object) $post);
            $this->session->setFlashData("prodActualizado", "Producto Actualizado");
        }

        $datos["categorias"] = $this->catModel->findAll();
        $producto = $this->prodModel->find($idProd);
        $producto->imagenes = $this->imgModel->where("producto", $idProd)->findAll();
        $datos["producto"] = $producto;
        return view("admin/vadmin_edit_producto", $datos);
    }
}
