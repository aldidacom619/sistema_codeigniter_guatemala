<?php

defined('BASEPATH') or exit('No direct script access allowed');

// =========================================================================================
// CONTROLADOR OPERATIVO DE IMEIs CORREGIDO - MANTENIMIENTO: DIEGO DAZA
// =========================================================================================
class Imeis extends MY_Controller
{
    public function __construct()
    {
        parent::__construct();

        if (!$this->loggedIn) {
            $this->session->set_userdata('requested_page', $this->uri->uri_string());
            $this->sma->md('login');
        }
        if ($this->Customer || $this->Supplier) {
            $this->session->set_flashdata('warning', lang('access_denied'));
            redirect($_SERVER['HTTP_REFERER']);
        }
        
        $this->load->admin_model('products_model');
        $this->load->library('form_validation');
    }

    public function index()
    {
        // Dejamos checkPermissions comentado temporalmente para desarrollo ágil
        // $this->sma->checkPermissions();

        $this->data['error'] = (validation_errors()) ? validation_errors() : $this->session->flashdata('error');
        
        $bc   = [['link' => base_url(), 'page' => lang('home')], ['link' => admin_url('products'), 'page' => lang('products')], ['link' => '#', 'page' => 'Administración IMEIs']];
        $meta = ['page_title' => 'Gestión de Códigos IMEI', 'bc' => $bc];
        
        $this->page_construct('products/imeis', $meta, $this->data);
    }

    /**
     * Pipeline Server-Side DataTables sin columna de Sucursal - Diego Daza
     */
    public function getImeis()
    {
        $this->load->library('datatables');
        $this->datatables
            // Seleccionamos exactamente los campos en orden: 
            // 0: id, 1: numeroimei, 2: observaciones, 3: estadoimei
            ->select("id, numeroimei, observaciones, estadoimei")
            ->from("sma_imei")
            ->where("estadoimei >", 0);

        // Agregamos la columna vacía de acciones vinculada al ID ($1)
        $this->datatables->add_column("Actions", "$1", "id");

        echo $this->datatables->generate();
    }

    public function guardar()
    {
        $this->form_validation->set_rules('numeroimei', 'Número IMEI', 'required|trim|max_length[20]');
        $this->form_validation->set_rules('observaciones', 'Observaciones', 'trim');

        if ($this->form_validation->run() == true) {
            $id = $this->input->post('imei_id');
            
            $data = [
                'numeroimei'    => $this->input->post('numeroimei'),
                'observaciones' => $this->input->post('observaciones'),
            ];

            if (empty($id)) {
                if ($this->products_model->addImei($data)) {
                    $this->res_json(['status' => 'success', 'message' => 'Código IMEI registrado exitosamente.']);
                } else {
                    $this->res_json(['status' => 'error', 'message' => 'No se pudo guardar el registro.']);
                }
            } else {
                if ($this->products_model->updateImei($id, $data)) {
                    $this->res_json(['status' => 'success', 'message' => 'Código IMEI actualizado correctamente.']);
                } else {
                    $this->res_json(['status' => 'error', 'message' => 'No se realizaron cambios.']);
                }
            }
        } else {
            $this->res_json(['status' => 'error', 'message' => validation_errors()]);
        }
    }

    public function obtener_registro($id)
    {
        $id = (int)$id;
        $imei = $this->products_model->getImeiByID($id);
        if ($imei) {
            $this->res_json(['status' => 'success', 'data' => $imei]);
        } else {
            $this->res_json(['status' => 'error', 'message' => 'Registro no encontrado.']);
        }
    }

    public function eliminar($id)
    {
        $id = (int)$id;
        if ($this->products_model->deleteImeiLogico($id)) {
            $this->res_json(['status' => 'success', 'message' => 'Código IMEI deshabilitado correctamente.']);
        } else {
            $this->res_json(['status' => 'error', 'message' => 'Error al procesar la baja.']);
        }
    }

    private function res_json($data)
    {
        header('Content-Type: application/json; charset=utf-8');
        echo json_encode($data);
        exit;
    }
}