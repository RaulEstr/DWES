<?php

namespace App\Controllers;

use App\Models\MClientes;
use App\Models\MEnvios;
use App\Models\MTipos;
use App\Models\MTransportistas;
use App\Models\MUsuarios;
use stdClass;

class GeneralController extends BaseController
{
    protected MEnvios $enviosModel;
    protected MUsuarios $usuariosModel;
    protected MTipos $tiposModel;
    protected MClientes $clientesModel;
    protected MTransportistas $transModel;
    
    public function __construct() {
        $this->enviosModel = new MEnvios();
        $this->usuariosModel = new MUsuarios();
        $this->tiposModel = new MTipos();
        $this->clientesModel = new MClientes();
        $this->transModel = new MTransportistas();
    }

    public function index() {
        if($this->request->getPost("submitSeguimiento")) {
            $codigo = $this->request->getPost("codigo");
            if($this->enviosModel->existeEnvio($codigo)) {
                return redirect()->to("/seguimiento/$codigo");
            }
        }
        return view('general/v_index');
    }

    public function seguimiento(string $codigo) {
        $datos["envio"] = $this->enviosModel->where("codigo", $codigo)->find();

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
            $email = $this->request->getPost("email");
            if($this->usuariosModel->existeUsuario($email)) {
                $this->session->setFlashData("exiteEmail", "Ya existe un usuario con este email");
            }
            else {
                $this->session->set("email", $email);
                $this->session->set("password", $this->request->getPost("password"));
                $datos["tipos"] = $this->tiposModel->findAll();
                return view("general/v_registroBase", $datos);
            }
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
        }

        if($this->request->getPost("submitRegistroTransportista")) {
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
        }

        $this->session->remove("email");
        $this->session->remove("password");
        return view("general/v_login");
    }
}
