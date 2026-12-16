<?php
defined('BASEPATH') OR exit('No direct script access allowed');

class Facturacionfelservice 
{
    public function facturar___() // pruebas
    {
        // FORZAR LA HORA DE GUATEMALA (Para evitar el rechazo por la zona horaria de Bolivia)
        date_default_timezone_set('America/Guatemala');
        $fecha = date("Y-m-d H:i:s");
        
        $datos = [
            // DATOS EXACTOS DE LA SUCURSAL PARA PRUEBAS (De tu amigo)
            'tipo_contribuyente'    => 'FACT', 
            'moneda'                => 'GTQ',
            'cuitsucursal'          => '1514318', 
            'nomencargado'          => 'MENFIL',
            'CodigoEstablecimiento' => '1',
            'nombrecomercial'       => 'PRUEBA BOLSONES', 
            'correosucursal'        => 'FARMACIAELAHORRO@GMAIL.COM',
            'afiliacioniva'         => 'GEN', 
            'direcsucursal'         => '3 AVENIDA, 4-028, ZONA 1, CANTÓN SAN MIGUEL, MALACATÁN, SAN MARCOS',
            'codigopostal'          => '12015',
            'municipioS'            => 'MALACATáN',
            'departamentoS'         => 'SAN MARCOS',
            'frase'                 => '1', 
            'escenario'             => '1', 
            'apiKey'                => '23f06f925afa9437d056accee185d8c2d74cc0c4', // Llave de desarrollo
            'ambiente'              => '0', // 0 = Entorno DEV / Pruebas
            'fecha'                 => $fecha,
            // Como armamos el XML a mano, SÍ le ponemos el -06:00
            'fechaHoraEmision'      => date("Y-m-d\TH:i:s", strtotime($fecha)) . '-06:00',
            
            // VARIABLES DEL CLIENTE
            'documcliente'          => 'NIT',
            'dnicliente'            => 'CF',
            'nomcliente'            => 'CONSUMIDOR FINAL',
            'emailcliente'          => 'correo@receptor.com',
            'direccliente'          => 'CIUDAD',
            'municipio'             => 'MALACATáN',
            'departamento'          => 'SAN MARCOS',
            'tipoEspecial'          => '0',

            // VARIABLES DE TOTALES
            'txtTotal'              => 40.00,

            // DETALLE DE LA VENTA
            'detalleFEL' => [
                [
                    'tipodetalle'      => 1,
                    'cantidad'         => 1,
                    'producto'         => 'FILTRO DE ACEITE MODERNO',
                    'precio2'          => 40.00,
                    'descproducto'     => 0,
                    'tipoimpuesto'     => 'EXENTO', 
                    'ivaproducto'      => 0,
                    'codigoimpuestoBD' => '0' 
                ]
            ]
        ];

        // 1. Armamos tu XML de forma NATIVA (Nos saltamos el conversor JSON)
        $xmlBase64 = $this->armarXml($datos);

        // 2. Enviamos a TotalDoc directo a la firma en el entorno DEV
        $respuesta = $this->enviarFactura($xmlBase64, $datos);

        return $respuesta;
    }

    // para producccion 
    public function facturar()
    {
        
        date_default_timezone_set('America/Guatemala');
        $fecha = date("Y-m-d H:i:s");
        
        $datos = [
            // DATOS ACTUALIZADOS PARA PRODUCCIÓN SEGÚN IMAGEN
            'tipo_contribuyente'    => 'FACT', 
            'moneda'                => 'GTQ',
            'cuitsucursal'          => '112599869', // ¡OJO! Verifica si el NIT de esta empresa es el mismo.
            'nomencargado'          => 'CORPORACION FARMACEUTICA DIAZ ORTIZ SOCIEDAD ANONIMA', // Extraído del título del modal
            'CodigoEstablecimiento' => '1',
            'nombrecomercial'       => 'FARMACIA Y DROGUERÍA EL AHORRO', 
            'correosucursal'        => 'FARMACIAELAHORRO@GMAIL.COM', // Verifica si el correo cambió
            'afiliacioniva'         => 'GEN', 
            'direcsucursal'         => '3 AVENIDA, 4-028, ZONA 1, CANTÓN SAN MIGUEL, MALACATÁN, SAN MARCOS', // Verifica la dirección
            'codigopostal'          => '12015',
            'municipioS'            => 'MALACATáN',
            'departamentoS'         => 'SAN MARCOS',
            'frase'                 => '1', 
            'escenario'             => '1', 
            'apiKey'                => 'fb1a75c13aacd2a4e21fd555be1fd499276f71c4', // NUEVO TOKEN DE PRODUCCIÓN
            'ambiente'              => '1', // 1 = Entorno de PRODUCCIÓN
            'fecha'                 => $fecha,
            'fechaHoraEmision'      => date("Y-m-d\TH:i:s", strtotime($fecha)) . '-06:00',
            
            // VARIABLES DEL CLIENTE (Mantenidas para la prueba)
            'documcliente'          => 'NIT',
            'dnicliente'            => '33491232',
            'nomcliente'            => 'ANGEL VITTORIO LÓPEZ ROBLES',
            'emailcliente'          => 'correo@receptor.com',
            'direccliente'          => 'CIUDAD',
            'municipio'             => 'MALACATáN',
            'departamento'          => 'SAN MARCOS',
            'tipoEspecial'          => '0',

            // VARIABLES DE TOTALES
            'txtTotal'              => 40.00,

            // DETALLE DE LA VENTA
            'detalleFEL' => [
                [
                    'tipodetalle'      => 1,
                    'cantidad'         => 1,
                    'producto'         => 'FILTRO DE ACEITE MODERNO',
                    'precio2'          => 40.00,
                    'descproducto'     => 0,
                    'tipoimpuesto'     => 'EXENTO', 
                    'ivaproducto'      => 0,
                    'codigoimpuestoBD' => '1' // Cambiado a 1 para evitar el error del esquema XSD
                ]
            ]
        ];

        // 1. Armamos tu XML de forma NATIVA
        $xmlBase64 = $this->armarXml($datos);

        // 2. Enviamos a TotalDoc directo a la firma en el entorno PRODUCCIÓN
        $respuesta = $this->enviarFactura($xmlBase64, $datos);

        return $respuesta;
    }

    public function facturarOficial($parametros)
    {
        // 1. Extraemos los bloques de datos que nos mandó el controlador
        $venta    = $parametros['venta'];
        $cliente  = $parametros['cliente'];
        $sucursal = $parametros['sucursal'];
        $detalles = $parametros['detalles'];

        // FORZAR LA HORA DE GUATEMALA
        date_default_timezone_set('America/Guatemala');
        $fecha = date("Y-m-d H:i:s");

        // 2. ARMADO DINÁMICO DEL DETALLE DE PRODUCTOS
        $detalleFEL_dinamico = [];
        foreach ($detalles as $item) {
            // Evaluamos si el producto está exento o paga IVA según el tax_rate_id 
            // (Si en tu sistema el tax_rate_id es 0 o está vacío, asumimos exento)
            $porcentaje_impuesto = isset($item['porcentaje_impuesto']) ? (int)$item['porcentaje_impuesto'] : 0;
            $esExento = ($porcentaje_impuesto == 0);
            
            $detalleFEL_dinamico[] = [
                'tipodetalle'      => ($item['product_type'] == 'service') ? 2 : 1, // 1: Bien (B), 2: Servicio (S)
                'cantidad'         => $item['quantity'],
                'producto'         => $item['product_name'] . (isset($item['imeis_asociados']) && $item['imeis_asociados'] ? ' IMEI:'.$item['imeis_asociados'] : ''),
                'precio2'          => $item['unit_price'], // Precio unitario final
                'descproducto'     => $item['discount'] ?? 0, 
                'tipoimpuesto'     => $esExento ? 'EXENTO' : 'IVA',
                'ivaproducto'      => $esExento ? 0 : 12, // 12% es el IVA estándar en GT
                'codigoimpuestoBD' => $esExento ? '2' : '1' // 1: Estándar, 2: Exento
            ];
        }

        // 3. MAPEO DINÁMICO DE LOS DATOS AL FORMATO DEL XML
        $datos = [
            // DATOS DE LA SUCURSAL / EMISOR (Desde la BD config FEL)
            'tipo_contribuyente'    => $sucursal->tipo_contribuyente, 
            'moneda'                => 'GTQ', // Moneda por defecto
            'cuitsucursal'          => $sucursal->nit_emisor, 
            'nomencargado'          => $sucursal->nombre_emisor,
            'CodigoEstablecimiento' => $sucursal->codigo_establecimiento,
            'nombrecomercial'       => $sucursal->nombre_comercial, 
            'correosucursal'        => $sucursal->correo_emisor,
            'afiliacioniva'         => $sucursal->afiliacion_iva, 
            'direcsucursal'         => $sucursal->direccion,
            'codigopostal'          => $sucursal->codigo_postal,
            'municipioS'            => $sucursal->municipio,
            'departamentoS'         => $sucursal->departamento,
            'frase'                 => $sucursal->codigo_frase, 
            'escenario'             => $sucursal->codigo_escenario, 
            'apiKey'                => $sucursal->api_key,
            'ambiente'              => $sucursal->ambiente, 
            
            'fecha'                 => $fecha,
            'fechaHoraEmision'      => date("Y-m-d\TH:i:s", strtotime($fecha)) . '-06:00',
            
            // VARIABLES DEL CLIENTE (Mapeado a los nuevos campos que creamos)
            'documcliente'          => !empty($cliente->documcliente) ? $cliente->documcliente : 'NIT',
            'dnicliente'            => !empty($cliente->dnicliente) ? $cliente->dnicliente : 'CF',
            'nomcliente'            => $cliente->name,
            'emailcliente'          => !empty($cliente->email) ? $cliente->email : 'correo@receptor.com',
            'direccliente'          => !empty($cliente->address) ? $cliente->address : 'CIUDAD',
            'municipio'             => !empty($cliente->city) ? $cliente->city : 'CIUDAD',
            'departamento'          => !empty($cliente->state) ? $cliente->state : 'GUATEMALA',
            'tipoEspecial'          => (!empty($cliente->documcliente) && $cliente->documcliente == 'CUI') ? 'CUI' : '0',

            // TOTALES Y DETALLE
            'txtTotal'              => $venta['grand_total'],
            'detalleFEL'            => $detalleFEL_dinamico
        ];

        // 4. Armamos el XML y enviamos
        $xmlBase64 = $this->armarXml($datos);
        $respuesta = $this->enviarFactura($xmlBase64, $datos);

        return $respuesta;
    }
    private function armarXml($datos)
    {
        $stringReplace = array("'", "&", '"','(',')');
        
        $xml_data = '<?xml version="1.0" encoding="utf-8"?>
        <dte:GTDocumento xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance"
            xsi:schemaLocation="http://www.sat.gob.gt/dte/fel/0.2.0"
            Version="0.1"
            xmlns:dte="http://www.sat.gob.gt/dte/fel/0.2.0">
        <dte:SAT ClaseDocumento="dte">
        <dte:DTE ID="DatosCertificados">
        <dte:DatosEmision ID="DatosEmision">
        <dte:DatosGenerales Tipo="'.$datos['tipo_contribuyente'].'" FechaHoraEmision="'.$datos['fechaHoraEmision'].'" CodigoMoneda="'.$datos['moneda'].'"/>
        <dte:Emisor NITEmisor="'.$datos['cuitsucursal'].'"
        NombreEmisor="'.str_replace($stringReplace, '', $datos['nomencargado']).'"
        CodigoEstablecimiento="'.$datos['CodigoEstablecimiento'].'"
        NombreComercial="'.str_replace($stringReplace, '', $datos['nombrecomercial']).'"
        CorreoEmisor="'.str_replace($stringReplace, '', $datos['correosucursal']).'"
        AfiliacionIVA="'.$datos['afiliacioniva'].'">
        <dte:DireccionEmisor>
        <dte:Direccion>'.$datos['direcsucursal'].'</dte:Direccion>
        <dte:CodigoPostal>'.$datos['codigopostal'].'</dte:CodigoPostal>
        <dte:Municipio>'.$datos['municipioS'].'</dte:Municipio>
        <dte:Departamento>'.$datos['departamentoS'].'</dte:Departamento>
        <dte:Pais>GT</dte:Pais>
        </dte:DireccionEmisor>
        </dte:Emisor>';
        
        if($datos['documcliente'] == 'CUI' || $datos['tipoEspecial'] == '2'){
            $xml_data.='<dte:Receptor IDReceptor="'.$datos['dnicliente'].'" TipoEspecial="CUI" NombreReceptor="'.$datos['nomcliente'].'" CorreoReceptor="'.str_replace($stringReplace, '', $datos['emailcliente']).'">';
        } else {
            $xml_data.='<dte:Receptor IDReceptor="'.$datos['dnicliente'].'" NombreReceptor="'.$datos['nomcliente'].'" CorreoReceptor="'.str_replace($stringReplace, '', $datos['emailcliente']).'">';
        }
        
        $xml_data.='<dte:DireccionReceptor>
        <dte:Direccion>'.$datos['direccliente'].'</dte:Direccion>
        <dte:CodigoPostal>0</dte:CodigoPostal>
        <dte:Municipio>'.$datos['municipio'].'</dte:Municipio>
        <dte:Departamento>'.$datos['departamento'].'</dte:Departamento>
        <dte:Pais>GT</dte:Pais>
        </dte:DireccionReceptor>
        </dte:Receptor>
        <dte:Frases>
        <dte:Frase TipoFrase="'.$datos['frase'].'" CodigoEscenario="'.$datos['escenario'].'"/>
        </dte:Frases>
        <dte:Items>';
        
        $TotalImpuesto = 0;
        
        for($i=0; $i < count($datos['detalleFEL']); $i++){
            $item = $datos['detalleFEL'][$i];
            
            $precioconivaFE    = ($item['tipoimpuesto'] == "EXENTO" ? "0.00" : $item['precio2']);
            $DescuentoFE       = $item['descproducto']/100;
            $ValorTotalFE      = number_format($item['precio2']*$item['cantidad'], 2, '.', '');
            $TotalDescuentoVFE = number_format($ValorTotalFE*$DescuentoFE, 2, '.', '');
            $ValorNetoFE       = number_format($ValorTotalFE-$TotalDescuentoVFE, 2, '.', '');

            if($item['tipoimpuesto'] == "EXENTO"){
                $SubTotalImpuestos    = "0.00";
                $RestoDescuento       = $item['precio2'] * $item['descproducto'] / 100;
                $SubTotalSinImpuesto  = (($item['precio2']-$RestoDescuento)*$item['cantidad'])-$SubTotalImpuestos;
            } else {
                $ValorImpuesto        = 1+($item['ivaproducto']/100);
                $RestoDescuento       = $precioconivaFE * $item['descproducto'] / 100;
                $PrecioIvaDescuento   = $precioconivaFE - $RestoDescuento;
                $Discriminado         = $PrecioIvaDescuento/$ValorImpuesto;
                $SubtotalDiscriminado = $PrecioIvaDescuento-$Discriminado;
                $BaseDiscriminado     = $SubtotalDiscriminado * $item['cantidad'];
                $SubTotalImpuestos    = number_format($BaseDiscriminado, 2, '.', '');
                $SubTotalSinImpuesto  = (($item['precio2']-$RestoDescuento)*$item['cantidad'])-$SubTotalImpuestos;
            }
            
            $TotalImpuesto += $SubTotalImpuestos;
            
            $xml_data .= '<dte:Item BienOServicio="'.($item['tipodetalle'] == 3 ? 'S' : 'B').'" NumeroLinea="'.($i+1).'">
            <dte:Cantidad>'.$item['cantidad'].'</dte:Cantidad>
            <dte:UnidadMedida>UND</dte:UnidadMedida>
            <dte:Descripcion>'.$item['producto'].'</dte:Descripcion>
            <dte:PrecioUnitario>'.number_format($item['precio2'], 2, '.', '').'</dte:PrecioUnitario>
            <dte:Precio>'.number_format($ValorTotalFE, 2, '.', '').'</dte:Precio>
            <dte:Descuento>'.number_format($TotalDescuentoVFE, 2, '.', '').'</dte:Descuento>';
            
            if($datos['tipo_contribuyente'] != "FPEQ"){
                $xml_data.='<dte:Impuestos>
                <dte:Impuesto>
                <dte:NombreCorto>'.($item['tipoimpuesto'] == 'EXENTO' ? 'IVA' : $item['tipoimpuesto']).'</dte:NombreCorto>
                <dte:CodigoUnidadGravable>'.($item['tipoimpuesto'] == 'EXENTO' ? '2' : $item['codigoimpuestoBD']).'</dte:CodigoUnidadGravable>
                <dte:MontoGravable>'.number_format($SubTotalSinImpuesto, 2, '.', '').'</dte:MontoGravable>
                <dte:MontoImpuesto>'.number_format($SubTotalImpuestos, 2, '.', '').'</dte:MontoImpuesto>
                </dte:Impuesto>
                </dte:Impuestos>';
            }
            
            $xml_data.='<dte:Total>'.number_format($ValorNetoFE, 2, '.', '').'</dte:Total>
            </dte:Item>';
        }
        
        $xml_data.='</dte:Items>
        <dte:Totales>';
        
        if($datos['tipo_contribuyente'] != "FPEQ"){
            $xml_data.='<dte:TotalImpuestos>
            <dte:TotalImpuesto NombreCorto="IVA" TotalMontoImpuesto="'.number_format($TotalImpuesto, 2, '.', '').'"/>
            </dte:TotalImpuestos>';
        }
        
        $xml_data.='<dte:GranTotal>'.number_format($datos['txtTotal'], 2, '.', '').'</dte:GranTotal>
        </dte:Totales>
        </dte:DatosEmision>
        </dte:DTE>
        </dte:SAT>
        </dte:GTDocumento>';

        return base64_encode($xml_data);
    }

    private function enviarFactura($xmlBase64, $datos)
    {
        // APUNTANDO A LAS URLs DE DESARROLLO (DEV)
        $URL  = ($datos['ambiente'] == '1' ? 'https://ingestor.totaldoc.io/v1.0/signature' : 'https://ingestor-dev.totaldoc.io/v1.0/signature');
        $URL2 = ($datos['ambiente'] == '1' ? 'https://ingestor.totaldoc.io/v1.0/dte' : 'https://ingestor-dev.totaldoc.io/v1.0/dte');
        
        /* DETALLES DE ENVIO 1: FIRMA */
        $post = array('dte'=> array('nit_transmitter' => $datos['cuitsucursal'], 'xml_dte' => $xmlBase64));
        $ch = curl_init($URL);
        curl_setopt($ch, CURLOPT_SSL_VERIFYHOST, 0);
        curl_setopt($ch, CURLOPT_SSL_VERIFYPEER, 0);
        curl_setopt($ch, CURLOPT_POST, 1);
        curl_setopt($ch, CURLOPT_HTTPHEADER, array('Content-Type: application/json','apiKey: '.$datos['apiKey']));
        curl_setopt($ch, CURLOPT_POSTFIELDS, json_encode($post));
        curl_setopt($ch, CURLOPT_RETURNTRANSFER, 1);
        $output   = curl_exec($ch);
        curl_close($ch);
        $response = json_decode($output, true);
        
        // CORTAFUEGOS: Si la Fase 1 falla
        if (!isset($response['xmlSigned']) || empty($response['xmlSigned'])) {
            return [
                'status'    => 'error',
                'fase'      => 'Firma (Fase 1)',
                'message'   => 'El PAC rechazó la firma del XML. Revisa NIT y API Key.',
                'raw_fase1' => $response
            ];
        }

        /* DETALLES DE ENVIO 2: CERTIFICACIÓN */ 
        $post2 = array(
            'dte'=> array(
                'nit_transmitter' => $datos['cuitsucursal'], 
                'xml_dte' => $response['xmlSigned'],
                'serie'=> $datos['tipo_contribuyente'], 
                'number'=> date('Ymd H:i:s')
            )
        );

        $ch2   = curl_init($URL2);
        curl_setopt($ch2, CURLOPT_SSL_VERIFYHOST, 0);
        curl_setopt($ch2, CURLOPT_SSL_VERIFYPEER, 0);
        curl_setopt($ch2, CURLOPT_POST, 1);
        curl_setopt($ch2, CURLOPT_HTTPHEADER, array('Content-Type: application/json','apiKey: '.$datos['apiKey']));
        curl_setopt($ch2, CURLOPT_POSTFIELDS, json_encode($post2));
        curl_setopt($ch2, CURLOPT_RETURNTRANSFER, 1);
        $output2   = curl_exec($ch2);
        curl_close($ch2);
        $response2 = json_decode($output2, true);       


        log_message('info', "FACTURA: " . print_r($response2, true));
        $urlcomprobante = 'https://print-dev.totaldoc.io/pdf?uuid=';
        if($datos['ambiente'] == '1')
        {
            $urlcomprobante = 'https://print.totaldoc.io/pdf?uuid=';
        }

        if (isset($response2['uuid']) && $response2['uuid']) {
            return [
                'status' => 'success',
                'serie'  => isset($response2['serie']) ? $response2['serie'] : 'Serie no disponible',
                'number' => isset($response2['number']) ? $response2['number'] : 'Correlativo no disponible',
                'uuid'   => $response2['uuid'],
                'date'   => isset($response2['dateCert']) ? date('Y-m-d H:i:s', ($response2['dateCert']/1000)) : 'Fecha no disponible',
                'pdf_url'=> $urlcomprobante . $response2['uuid'] // URL del PDF DEV
            ];
        } else {
            return [
                'status'    => 'error',
                'fase'      => 'Certificación (Fase 2)',
                'message'   => isset($response2['message']) ? $response2['message'] : 'Error en la certificación.',
                'raw_fase1' => $response,
                'raw_fase2' => $response2
            ];
        }
    }


    public function validarCliente($numero_documento, $tipo_documento)
    {
        // Si es "CF", es válido automáticamente por defecto para TotalDoc
        if (strtoupper(str_replace('-', '', $numero_documento)) === 'CF') {
            return [
                'valido'    => true,
                'nombre'    => 'CONSUMIDOR FINAL',
                'direccion' => 'CIUDAD',
                'documento' => 'CF'
            ];
        }

        // Llave de consulta (La que usabas en tu código anterior)
        $appKey = "7qVF42D5z7KGN4.R07Jn9AUB-Zy0pON1zIy9FJOdy.slmr;W1Lr1BZOkAMz3Tx.2dkw9VorBY1KidCAi._C_V6JfZH468AzwB8W7bX96R;;i649wIAK34qzB";  //DEL ANTERIOR SISTEMA

        // Determinamos la URL según si es NIT o CUI
        if ($tipo_documento === 'NIT') {
            $URL = "https://info.totaldoc.io/api/nit/" . str_replace('-', '', $numero_documento);
        } else {
            $URL = "https://info.totaldoc.io/api/cui/" . str_replace('-', '', $numero_documento);
        }

        $ch = curl_init($URL);
        curl_setopt($ch, CURLOPT_SSL_VERIFYHOST, 0);
        curl_setopt($ch, CURLOPT_SSL_VERIFYPEER, 0);
        curl_setopt($ch, CURLOPT_HTTPHEADER, array('appKey: ' . $appKey));
        curl_setopt($ch, CURLOPT_RETURNTRANSFER, 1);
        $output   = curl_exec($ch);
        curl_close($ch);
        
        $response = json_decode($output, true);
        $stringReplace = array("'", '"', '(', ')');

        // Evaluamos la respuesta tal como lo hacía tu sistema anterior
        if (!empty($response) && (!isset($response['message']) || $response['message'] !== 'Not Found')) {
            return [
                'valido'    => true,
                'nombre'    => !empty($response['name']) ? trim(str_replace($stringReplace, '', $response['name'])) : 'CONSUMIDOR FINAL',
                'direccion' => !empty($response['address']) ? trim(str_replace($stringReplace, '', $response['address'])) : 'CIUDAD',
                'documento' => $numero_documento
            ];
        } else {
            return [
                'valido'  => false,
                'mensaje' => 'EL NIT/CUI NO FUE ENCONTRADO EN LA SAT'
            ];
        }
    }
}