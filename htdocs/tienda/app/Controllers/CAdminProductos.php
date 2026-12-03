<?php

namespace App\Controllers;

use App\Controllers\BaseController;
use App\Models\MCategorias;
use App\Models\MImagenes;
use App\Models\MProductos;
use CodeIgniter\HTTP\Files\UploadedFile;
use stdClass;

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

        if($this->request->getPost("submitUpload")) {
            if($this->subirImagen($this->request->getFile("userfile"))) {
                $nuevaImg = new stdClass();
                $nuevaImg->producto = $idProd;
                $nuevaImg->nombre = $this->request->getFile("userfile")->getName();
                $this->imgModel->insert($nuevaImg);
            }
            else {
                $this->session->setFlashData("errorUpload", "No se ha podido subir la imagen");
            }
        }

        $datos["categorias"] = $this->catModel->findAll();
        $producto = $this->prodModel->find($idProd);
        $producto->imagenes = $this->imgModel->where("producto", $idProd)->findAll();
        $datos["producto"] = $producto;
        return view("admin/vadmin_edit_producto", $datos);
    }

    private function subirImagen(UploadedFile $file) {

        $reglas = ["userfile" => 
                    [
                        "label" => "Image file",
                        "rules"=> [
                            "uploaded[userfile]",
                            "is_image[userfile]",
                            "mime_in[userfile, image/jpg, image/jpeg, image/gif, image/png, imagen/webp]",
                            "max_size[usefile,300]",
                            "max_dims[userfile,1024,768]"
                        ]
                    ]
                ];

        if(!$this->validate($reglas)) {
            return $this->validator->getErrors();
        }

        if(!$file->hasMoved()) {
            $ruta = ROOTPATH."/public/imgs";
            $file->move($ruta, $file->getName(), true);
            return true;
        }

        return false;
    }
}
