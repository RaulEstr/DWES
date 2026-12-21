<?php

namespace App\Controllers;

use App\Models\MClientes;
use App\Models\MEnvios;
use App\Models\MEstados;
use App\Models\MIncidencias;
use App\Models\MTipos;
use App\Models\MTransportistas;
use App\Models\MUsuarios;
use stdClass;

class CGeneral extends BaseController
{
    protected MEnvios $enviosModel;
    protected MUsuarios $usuariosModel;
    protected MTipos $tiposModel;
    protected MClientes $clientesModel;
    protected MTransportistas $transModel;
    protected MEstados $estadoModel;
    protected MIncidencias $inciModel;
    
    public function __construct() {
        $this->enviosModel = new MEnvios();
        $this->usuariosModel = new MUsuarios();
        $this->tiposModel = new MTipos();
        $this->clientesModel = new MClientes();
        $this->transModel = new MTransportistas();
        $this->estadoModel = new MEstados();
        $this->inciModel = new MIncidencias();
    }

    public function index() {
        $this->session->remove("transportista");
        $this->session->remove("cliente");
        if($this->request->getPost("submitSeguimiento")) {
            $codigo = $this->request->getPost("codigo");
            if($this->enviosModel->existeEnvio($codigo)) {
                return redirect()->to("/seguimiento/$codigo");
            }
        }
        return view('general/v_index');
    }

    public function seguimiento(string $codigo) {
        if($this->request->getPost("submitInstrucciones")) {
            $instrucciones = new stdClass();
            $instrucciones->instrucciones = $this->request->getPost("instrucciones");
            $this->enviosModel->update($this->request->getPost("id"), $instrucciones);
        }


        $envio = $this->enviosModel->where("codigo", $codigo)->find()[0];
        $envio->textoEstado = $this->estadoModel->find($envio->estado)->estado;
        $envio->incidencias = $this->inciModel->where("envio", $envio->id)->find();
        $datos["envio"] = $envio;
    
        return view("general/v_seguimiento", $datos);
    }

    public function login() {
        if($this->request->getPost("submitLogin")) {
            $email = $this->request->getPost("email");
            $password = $this->request->getPost("password");
            $usuario = $this->usuariosModel->where("email", $email)->where("password", $password)->find();
            if($usuario) {
                $usuario = $usuario[0];
                if($this->tiposModel->find($usuario->tipo)->tipo == "Cliente") {
                    $this->session->set("cliente", $this->clientesModel->where("usuario", $usuario->id)->find()[0]->id);
                    return redirect()->to("/cliente/panel");
                }
                if($this->tiposModel->find($usuario->tipo)->tipo == "Transportista") {
                    $this->session->set("transportista", $this->transModel->where("usuario", $usuario->id)->find()[0]->id);
                    return redirect()->to("/transportista/panel");
                }
            }
            else{
                $this->session->setFlashData("loginIncorrecto", "Email o contraseña incorrectos");
            }
        }

        if($this->request->getPost("submitRegistro")) {
            $this->session->set("email", $this->request->getPost("email"));
            $this->session->set("password", $this->request->getPost("password"));
            $datos["tipos"] = $this->tiposModel->findAll();
            return view("general/v_registroBase", $datos);
        }

        if($this->request->getPost("submitPaso1")) {
            if($this->request->getPost("tipo") == "Cliente") {
                return view("general/v_registroCliente");
            }

            if($this->request->getPost("tipo") == "Transportista") {
                return view("general/v_registroTransportista");
            }
        }

        if($this->request->getPost("submitRegistroCliente")) {
            $email = $this->request->getPost("email");
            if($this->usuariosModel->existeUsuario($email)) {
                $this->session->setFlashData("exiteEmail", "Ya existe un usuario con este email");
                return view("general/v_registroCliente");
            }
            else {
                $usuario = new stdClass();
                $usuario->email = $this->request->getPost("email");
                $usuario->password = $this->request->getPost("password");
                $tipo = $this->tiposModel->where("tipo", "Cliente")->find();
                $usuario->tipo = $tipo[0]->id;
                $usuarioID = $this->usuariosModel->insert($usuario);

                $cliente = new stdClass();
                $cliente->usuario = $usuarioID;
                $cliente->nombre = $this->request->getPost("nombre");
                $cliente->direccion = $this->request->getPost("direccion");
                $this->clientesModel->insert($cliente);
                $this->session->setFlashData("usuarioRegistrado", "Cliente registrado con éxito, ya puedes iniciar sesión");
                $this->session->remove("email");
                $this->session->remove("password");
            }
        }

        if($this->request->getPost("submitRegistroTransportista")) {
            $email = $this->request->getPost("email");
            if($this->usuariosModel->existeUsuario($email)) {
                $this->session->setFlashData("exiteEmail", "Ya existe un usuario con este email");
                return view("general/v_registroTransportista");
            }
            else{
                $usuario = new stdClass();
                $usuario->email = $this->request->getPost("email");
                $usuario->password = $this->request->getPost("password");
                $tipo = $this->tiposModel->where("tipo", "Transportista")->find();
                $usuario->tipo = $tipo[0]->id;
                $usuarioID = $this->usuariosModel->insert($usuario);

                $transportista = new stdClass();
                $transportista->usuario = $usuarioID;
                $transportista->nombre = $this->request->getPost("nombre");
                $transportista->comision_minima = $this->request->getPost("comision_minima");
                $this->transModel->insert($transportista);
                $this->session->setFlashData("usuarioRegistrado", "Transportista registrado con éxito, ya puedes iniciar sesión");
                $this->session->remove("email");
                $this->session->remove("password");
            }
        }
        return view("general/v_login");
    }
}
