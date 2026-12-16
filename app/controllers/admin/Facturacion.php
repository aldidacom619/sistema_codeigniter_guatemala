<?php
defined('BASEPATH') OR exit('No direct script access allowed');

// Importamos el archivo del Service manualmente con la ruta de CI3 (APPPATH apunta a tu carpeta app o application)
require_once APPPATH . 'Services/FacturacionFelService.php';

class Facturacion extends MY_Controller 
{
    public function emitirFacturaFel()
    {
        // 1. Instancias la clase
        $felService = new FacturacionFelService();

        // 2. Llamas a la función principal
        $resultado = $felService->facturar();

        // 3. Imprimes para ver si "da"
        echo "<pre>";
        print_r($resultado);
        echo "</pre>";
    }
}