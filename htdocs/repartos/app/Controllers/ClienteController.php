<?php

namespace App\Controllers;

use App\Models\MClientes;
use App\Models\MEnvios;
use stdClass;

class ClienteController extends BaseController
{
    protected MClientes $clienteModel;
    protected MEnvios $envioModel;

    public function __construct() {
        $this->clienteModel = new MClientes();
        $this->envioModel = new MEnvios();
    }

    public function index() {

        if($this->request->getPost("submitEditar"))  {
            return redirect()->to(site_url()."/cliente/panel/editar/".$this->request->getPost("id"));
        }

        if($this->request->getPost("submitBorrar"))  {
            $this->envioModel->delete($this->request->getPost("id"));
        }

        $datos["envios"] = $this->envioModel->where("cliente", $this->session->get("cliente"))->orderBy("fecha_entrega")->findAll();

        return view("cliente/v_panel", $datos);
    }

    public function editar(int $id) {
        if($this->request->getPost("submitEditarEnvio")) {
            $this->envioModel->update($this->request->getPost("id"), (object) $_POST);
            return redirect()->to(site_url()."/cliente/panel");
        }

        $datos["envios"] = $this->envioModel->where("cliente", $this->session->get("cliente"))->orderBy("fecha_entrega")->findAll();
        $datos["envioAEeditar"] = $this->envioModel->find($id);

        return view("cliente/v_panel", $datos);
    }

    public function aniadir() {
        $bultos = $this->session->get("bultos");
        if(!$bultos) {
            $this->session->set("bultos", []);
        }

        if($this->request->getPost("submitAniadirBulto")) {
            $bulto = new stdClass();
            $bulto->peso = $this->request->getPost("peso");
            if($this->request->getPost("fragil")) {
                $bulto->fragil = true;
            }
            else {
                $bulto->fragil = falsE;
            }
            if($this->request->getPost("urgente")) {
                $bulto->urgente = true;
            }
            else {
                $bulto->urgente = falsE;
            }

            $bultos[] = $bulto;
            $this->session->set("bultos", $bultos);
        }

        if($this->request->getPost("submitAniadirEnvio")) {
            if(count($this->session->get("bultos")) == 0) {
                $this->session->setFlashData("error", "Tienes que crear al menos un bulto para hacer un envio");
            }
            else {
                $bultos = $this->session->get("bultos");
                foreach($bultos as $bulto) {
                    if($bulto->urgente && $this->request->getPost("comision") < 5) {
                        $this->session->setFlashData("error", "Hay al menos un bulto urgente, la comisión tiene que ser de al menos 5€");
                    }
                }
            }
            $this->session->remove("bultos");
        }

        $datos["envios"] = $this->envioModel->where("cliente", $this->session->get("cliente"))->orderBy("fecha_entrega")->findAll();
        $datos["aniadir"] = true;
        return view("cliente/v_panel", $datos);
    }


    
}
