<?php

namespace App\Controllers;

use App\Models\MBultos;
use App\Models\MClientes;
use App\Models\MEnvios;
use App\Models\MEstados;
use App\Models\MIncidencias;
use App\Models\MTransportistas;
use stdClass;

class CTransportista extends BaseController
{
    protected MClientes $clienteModel;
    protected MEnvios $envioModel;
    protected MBultos $bultoModel;
    protected MEstados $estadoModel;
    protected MIncidencias $inciModel;
    protected MTransportistas $transModel;

    public function __construct() {
        $this->clienteModel = new MClientes();
        $this->envioModel = new MEnvios();
        $this->bultoModel = new MBultos();
        $this->estadoModel = new MEstados();
        $this->inciModel = new MIncidencias();
        $this->transModel = new MTransportistas();
    }

    public function index() {
        if($this->request->getPost("submitRepartir")) {
            $envio = new stdClass();
            $envio->estado = $this->estadoModel->where("estado", "En reparto")->find()[0]->id;
            $this->envioModel->update($this->request->getPost("id"), $envio);
        }

        if($this->request->getPost("submitEntregar")) {
            $envio = new stdClass();
            $envio->estado = $this->estadoModel->where("estado", "Entregado")->find()[0]->id;
            $this->envioModel->update($this->request->getPost("id"), $envio);
        }

        if($this->request->getPost("submitIncidencia")) {
            $datos["abrirIncidencia"] = true;
            $datos["envioId"] = $this->request->getPost("id");
        }

        if($this->request->getPost("submitGuardarIncidencia")) {
            $incidencia = new stdClass();
            $incidencia->incidencia = $this->request->getPost("incidencia");
            $incidencia->envio = $this->request->getPost("id");
            $this->inciModel->insert($incidencia);
        }

        $estados = $this->estadoModel->where("estado", "Aceptado")->orWhere("estado", "En reparto")->find();
        $estadosId = [$estados[0]->id, $estados[1]->id];

        $envios = $this->envioModel->where("transportista", $this->session->get("transportista"))->where("estado", $estadosId[0])->orWhere("estado", $estadosId[1])->orderBy("fecha_entrega")->findAll();
        foreach($envios as $envio) {
            $envio->bultos = $this->bultoModel->where("envio", $envio->id)->find();
            $envio->textoEstado = $this->estadoModel->find($envio->estado)->estado;
            $envio->indicencias = $this->inciModel->where("envio", $envio->id)->find();
        }
        $datos["envios"] = $envios;

        return view("transportista/v_panel", $datos);
    }

    public function indexContacto(int $envioId) {
        $estados = $this->estadoModel->where("estado", "Aceptado")->orWhere("estado", "En reparto")->find();
        $estadosId = [$estados[0]->id, $estados[1]->id];

        $envios = $this->envioModel->where("transportista", $this->session->get("transportista"))->where("estado", $estadosId[0])->orWhere("estado", $estadosId[1])->orderBy("fecha_entrega")->findAll();
        foreach($envios as $envio) {
            $envio->bultos = $this->bultoModel->where("envio", $envio->id)->find();
            $envio->textoEstado = $this->estadoModel->find($envio->estado)->estado;
            $envio->indicencias = $this->inciModel->where("envio", $envio->id)->find();
        }
        $datos["envios"] = $envios;
        $datos["envioId"] = $envioId;

        return view("transportista/v_panel", $datos);
    }

    public function porAceptar() {

        if($this->request->getPost("submitAceptar")) {
            $envio = new stdClass();
            $envio->transportista = $this->session->get("transportista");
            $envio->estado = $this->estadoModel->where("estado", "Aceptado")->find()[0]->id;

            $this->envioModel->update($this->request->getPost("id"), $envio);
        }

        $comisionMin = $this->transModel->find($this->session->get("transportista"))->comision_minima;
        $estadoId = $this->estadoModel->where("estado", "Creado")->find()[0]->id;
        $enviosBien = $this->envioModel->where("estado", $estadoId)->where("comision >=", $comisionMin)->orderBy("comision", "desc")->findAll();
        $enviosMal = $this->envioModel->where("estado", $estadoId)->where("comision <", $comisionMin)->orderBy("comision", "desc")->findAll();
        foreach($enviosBien as $envio) {
            $envio->bultos = $this->bultoModel->where("envio", $envio->id)->find();
        }
        foreach($enviosMal as $envio) {
            $envio->bultos = $this->bultoModel->where("envio", $envio->id)->find();
        }
        $datos["enviosBien"] = $enviosBien;
        $datos["enviosMal"] = $enviosMal;
        return view("transportista/v_porAceptar", $datos);
    }

    public function historial() {
        $estadoId = $this->estadoModel->where("estado", "Entregado")->find()[0]->id;
        $envios = $this->envioModel->where("transportista", $this->session->get("transportista"))->where("estado", $estadoId)->orderBy("fecha_entrega")->findAll();
        foreach($envios as $envio) {
            $envio->bultos = $this->bultoModel->where("envio", $envio->id)->find();
            $envio->incidencias = $this->inciModel->where("envio", $envio->id)->find();
        }
        $datos["envios"] = $envios;
        return view("transportista/v_historial", $datos);
    }

    public function revocar() {
        if($this->request->getPost("submitRevocar")) {
            if(!$this->request->getPost("aRevocar")) {
                $this->session->setFlashData("cantidadRevocados", "No se ha seleccionado ningún envío a revocar");
            }
            else {
                foreach($this->request->getPost("aRevocar") as $envioId) {
                    $estadoId = $this->estadoModel->where("estado", "Creado")->find()[0]->id;
                    $envio = new stdClass();
                    $envio->estado = $estadoId;
                    $this->envioModel->update($envioId, $envio);
                }
                $this->session->setFlashData("cantidadRevocados", "Se han revocado ".count($this->request->getPost("aRevocar"))." envios");
            }
            
        }

        $estadoId = $this->estadoModel->where("estado", "Aceptado")->find()[0]->id;
        $envios = $this->envioModel->where("transportista", $this->session->get("transportista"))->where("estado", $estadoId)->find();
        foreach($envios as $envio) {
            $envio->bultos = $this->bultoModel->where("envio", $envio->id)->find();
            $envio->incidencias = $this->inciModel->where("envio", $envio->id)->find();
        }
        $datos["envios"] = $envios;
        return view("transportista/v_revocar", $datos);
    }

    public function cerrarSesion() {
        $this->session->remove("transportista");
        return redirect()->to(site_url());
    }
}
