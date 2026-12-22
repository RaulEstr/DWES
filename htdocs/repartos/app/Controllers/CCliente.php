<?php

namespace App\Controllers;

use App\Models\MBultos;
use App\Models\MClientes;
use App\Models\MEnvios;
use App\Models\MEstados;
use App\Models\MIncidencias;
use stdClass;

class CCliente extends BaseController
{
    protected MClientes $clienteModel;
    protected MEnvios $envioModel;
    protected MBultos $bultoModel;
    protected MEstados $estadoModel;
    protected MIncidencias $inciModel;

    public function __construct() {
        $this->clienteModel = new MClientes();
        $this->envioModel = new MEnvios();
        $this->bultoModel = new MBultos();
        $this->estadoModel = new MEstados();
        $this->inciModel = new MIncidencias();
    }

    public function index() {

        if($this->request->getPost("submitEditar"))  {
            return redirect()->to(site_url()."/cliente/panel/editar/".$this->request->getPost("id"));
        }

        if($this->request->getPost("submitBorrar"))  {
            $bultos = $this->bultoModel->where("envio", $this->request->getPost("id"))->find();
            foreach($bultos as $bulto) {
                $this->bultoModel->delete($bulto->id);
            }
            $this->envioModel->delete($this->request->getPost("id"));
        }

        $estadoId = $this->estadoModel->where("estado", "Creado")->find()[0]->id;
        $envios = $this->envioModel->where("cliente", $this->session->get("cliente"))->where("estado", $estadoId)->orderBy("fecha_entrega")->findAll();
        foreach($envios as $envio) {
            $envio->bultos = $this->bultoModel->where("envio", $envio->id)->find();
        }
        $datos["envios"] = $envios;

        return view("cliente/v_panel", $datos);
    }

    public function editar(int $id) {
        if($this->request->getPost("submitEditarEnvio")) {
            $this->envioModel->update($this->request->getPost("id"), (object) $_POST);
            return redirect()->to(site_url()."/cliente/panel");
        }

        $estadoId = $this->estadoModel->where("estado", "Creado")->find()[0]->id;
        $envios = $this->envioModel->where("cliente", $this->session->get("cliente"))->where("estado", $estadoId)->orderBy("fecha_entrega")->findAll();
        foreach($envios as $envio) {
            $envio->bultos = $this->bultoModel->where("envio", $envio->id)->find();
        }
        $datos["envios"] = $envios;
        $datos["envioAEeditar"] = $this->envioModel->find($id);

        return view("cliente/v_panel", $datos);
    }

    public function aniadir() {
        // $this->session->remove("bultos");
        $bultos = $this->session->get("bultos");
        if(!$bultos) {
            $this->session->set("bultos", []);
        }

        if($this->request->getPost("submitAniadirBulto")) {
            if($this->request->getPost("peso") == "" || $this->request->getPost("peso") <= 0) {
                $this->session->setFlashData("errorBulto", "El bulto tiene que tener un peso mayor a 0");
            }
            else{
                $bulto = new stdClass();
                $bulto->peso = $this->request->getPost("peso");
                if($this->request->getPost("fragil")) {
                    $bulto->fragil = true;
                }
                else {
                    $bulto->fragil = false;
                }
                if($this->request->getPost("urgente")) {
                    $bulto->urgente = true;
                }
                else {
                    $bulto->urgente = false;
                }

                $bultos[] = $bulto;
                $this->session->set("bultos", $bultos);
            }
        }

        if($this->request->getPost("submitAniadirEnvio")) {
            $enviar = true;
            if(count($this->session->get("bultos")) == 0) {
                $this->session->setFlashData("error", "Tienes que crear al menos un bulto para hacer un envio");
                $enviar = false;
            }
            else {
                $bultos = $this->session->get("bultos");
                foreach($bultos as $bulto) {
                    if($bulto->urgente && $this->request->getPost("comision") < 5) {
                        $this->session->setFlashData("error", "Hay al menos un bulto urgente, la comisión tiene que ser de al menos 5€");
                        $enviar = false;
                    }
                }
            }

            if(trim($this->request->getPost("direccion")) == "" || trim($this->request->getPost("email")) == "" 
                ||  trim($this->request->getPost("telefono")) == "" || trim($this->request->getPost("fecha_entrega")) == "") {
                $enviar = false;
                $this->session->setFlashData("error", "No puede haber campos vacios");
            }

            if($enviar) {
                $envio = new stdClass();
                $envio->direccion = trim($this->request->getPost("direccion"));
                $envio->email = trim($this->request->getPost("email"));
                $envio->telefono = trim($this->request->getPost("telefono"));
                $envio->fecha_entrega = trim($this->request->getPost("fecha_entrega"));
                $envio->comision = $this->request->getPost("comision");
                $envio->estado = $this->estadoModel->where("estado", "Creado")->find()[0]->id;
                $envio->cliente = $this->session->get("cliente");
                $envio->codigo = $this->generarCodigo();

                $envioId = $this->envioModel->insert($envio);
                foreach($bultos as $bulto) {
                    $bulto->envio = $envioId;
                    $this->bultoModel->insert($bulto);
                }
                $this->session->remove("bultos");
                return redirect()->to(site_url()."/cliente/panel");
            }
            
        }

        $estadoId = $this->estadoModel->where("estado", "Creado")->find()[0]->id;
        $envios = $this->envioModel->where("cliente", $this->session->get("cliente"))->where("estado", $estadoId)->orderBy("fecha_entrega")->findAll();
        foreach($envios as $envio) {
            $envio->bultos = $this->bultoModel->where("envio", $envio->id)->find();
        }
        $datos["envios"] = $envios;

        $datos["aniadir"] = true;
        return view("cliente/v_panel", $datos);
    }

    private function generarCodigo() {
        $codigo = "";
        $letras = ["A","B","C","D","E","F","G","H","I","J","K","L","M","N","O","P","Q","R","S","T","U","V","W","X","Y","Z","0","1","2","3","4","5","6","7","8","9"];
        for($i = 1; $i <= 20; $i++) {
            $codigo .= $letras[array_rand($letras)];
        }
        return $codigo;
    }

    public function enCurso() {
        $estados = $this->estadoModel->where("estado", "Aceptado")->orWhere("estado", "En reparto")->find();
        $estadosId = [$estados[0]->id, $estados[1]->id];

        $envios = $this->envioModel->where("cliente", $this->session->get("cliente"))->where("estado", $estadosId[0])->orWhere("estado", $estadosId[1])->orderBy("fecha_entrega")->findAll();
        foreach($envios as $envio) {
            $envio->bultos = $this->bultoModel->where("envio", $envio->id)->find();
            $envio->textoEstado = $this->estadoModel->find($envio->estado)->estado;
            $envio->incidencias = $this->inciModel->where("envio", $envio->id)->find();
        }
        $datos["envios"] = $envios;
        return view("cliente/v_enCurso", $datos);
    }

    public function historial() {
        $estadoId = $this->estadoModel->where("estado", "Entregado")->find()[0]->id;
        $envios = $this->envioModel->where("cliente", $this->session->get("cliente"))->where("estado", $estadoId)->orderBy("fecha_entrega")->findAll();
        foreach($envios as $envio) {
            $envio->bultos = $this->bultoModel->where("envio", $envio->id)->find();
            $envio->incidencias = $this->inciModel->where("envio", $envio->id)->find();
        }
        $datos["envios"] = $envios;
        return view("cliente/v_historial", $datos);
    }

    public function sinAceptar() {
        $estadoId = $this->estadoModel->where("estado", "Creado")->find()[0]->id;
        $envios = $this->envioModel->where("cliente", $this->session->get("cliente"))->where("estado", $estadoId)->orderBy("fecha_entrega")->findAll();
        foreach($envios as $envio) {
            $envio->bultos = $this->bultoModel->where("envio", $envio->id)->find();
        }
        $datos["envios"] = $envios;

        return view("cliente/v_envios_sin_aceptar", $datos);
    }

    public function aniadirbulto(int $id) {
        if($this->request->getPost("submitBulto")) {
            if($this->request->getPost("peso") <= 0) {
                $this->session->setFlashData("pesoMal", "El peso tiene que ser mayor a 0");
            }
            else {
                $bulto = new stdClass();
                $bulto->envio = $id;
                $bulto->peso = $this->request->getPost("peso");
                if($this->request->getPost("urgente")) {
                    $bulto->urgente = true;
                }
                if($this->request->getPost("fragil")) {
                    $bulto->fragil = true;
                }

                $this->bultoModel->insert($bulto);
            }
        }

        $datos["bultos"] = $this->bultoModel->where("envio", $id)->find();
        return $this->sinAceptar().view("cliente/v_edit_bultos", $datos);
    }

    public function cerrarSesion() {
        $this->session->remove("cliente");
        return redirect()->to(site_url());
    }
}
