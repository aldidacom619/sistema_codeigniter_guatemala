<?php defined('BASEPATH') or exit('No direct script access allowed'); ?>
<div class="modal-dialog">
    <div class="modal-content">
        <div class="modal-header">
            <button type="button" class="close" data-dismiss="modal" aria-hidden="true"><i class="fa fa-2x">&times;</i></button>
            <h4 class="modal-title" id="myModalLabel">Datos de FEL (<?= $warehouse->name ?>)</h4>
        </div>
        
        <?php $attrib = ['data-toggle' => 'validator', 'role' => 'form'];
        echo admin_form_open('system_settings/edit_fel_config/' . $id, $attrib); ?>
        
        <div class="modal-body">
            <p><?= lang('enter_info'); ?></p>

            <!-- INICIO DE LOS 3 CAMPOS NUEVOS -->
            <div class="row">
                <div class="col-md-6">
                    <div class="form-group">
                        <label class="control-label" for="nit_emisor">NIT Emisor: *</label>
                        <?php echo form_input('nit_emisor', (isset($fel_config->nit_emisor) ? $fel_config->nit_emisor : ''), 'class="form-control" id="nit_emisor" required="required"'); ?>
                    </div>
                </div>
                <div class="col-md-6">
                    <div class="form-group">
                        <label class="control-label" for="codigo_establecimiento">Cód. Establecimiento: *</label>
                        <?php echo form_input('codigo_establecimiento', (isset($fel_config->codigo_establecimiento) ? $fel_config->codigo_establecimiento : '1'), 'class="form-control" id="codigo_establecimiento" type="number" required="required"'); ?>
                    </div>
                </div>
            </div>

            <div class="form-group">
                <label class="control-label" for="nombre_emisor">Nombre Emisor : </label>
                <?php echo form_input('nombre_emisor', (isset($fel_config->nombre_emisor) ? $fel_config->nombre_emisor : ''), 'class="form-control" id="nombre_emisor" required="required"'); ?>
            </div>
            <!-- FIN DE LOS 3 CAMPOS NUEVOS -->


            <div class="form-group">
                <label class="control-label" for="nombre_comercial">Nombre Comercial (Razón Social): </label>
                <?php echo form_input('nombre_comercial', (isset($fel_config->nombre_comercial) ? $fel_config->nombre_comercial : $warehouse->name), 'class="form-control" id="nombre_comercial" required="required"'); ?>
            </div>
                
            <div class="form-group">
                <label class="control-label" for="ambiente">Ambiente: </label>
                <?php 
                $opt_ambiente = ['0' => 'PRUEBAS (SANDBOX)', '1' => 'PRODUCCIÓN'];
                echo form_dropdown('ambiente', $opt_ambiente, (isset($fel_config->ambiente) ? $fel_config->ambiente : '0'), 'class="form-control tip select" id="ambiente" required="required" style="width:100%;"'); 
                ?>
            </div>

            <div class="form-group">
                <label class="control-label" for="tipo_contribuyente">Tipo de Contribuyente:</label>
                <select name="tipo_contribuyente" id="tipo_contribuyente" class="form-control tip select" style="width:100%;">
                    <option value=""> -- SELECCIONE -- </option>
                    <?php foreach ($tipos_dte as $tipo) {
                        $selected = (isset($fel_config->tipo_contribuyente) && $fel_config->tipo_contribuyente == $tipo->codigo) ? 'selected' : '';
                        echo "<option value='{$tipo->codigo}' {$selected}>{$tipo->codigo}</option>";
                    } ?>
                </select>
            </div>

            <div class="form-group">
                <label class="control-label" for="afiliacion_iva">Afiliación Iva:</label>
                <select name="afiliacion_iva" id="afiliacion_iva" class="form-control tip select" style="width:100%;">
                    <option value=""> -- SELECCIONE -- </option>
                    <?php foreach ($afiliaciones as $afil) {
                        $selected = (isset($fel_config->afiliacion_iva) && $fel_config->afiliacion_iva == $afil->codigoafiliacion) ? 'selected' : '';
                        echo "<option value='{$afil->codigoafiliacion}' {$selected}>{$afil->codigoafiliacion} | {$afil->nomafiliacion}</option>";
                    } ?>
                </select>
            </div>

            <div class="form-group">
                <label class="control-label" for="codigo_frase">Frases:</label>
                <select name="codigo_frase" id="codigo_frase" class="form-control tip select" style="width:100%;">
                    <option value=""> -- SELECCIONE -- </option>
                    <?php foreach ($frases as $frase) {
                        $selected = (isset($fel_config->codigo_frase) && $fel_config->codigo_frase == $frase->codigo_frase) ? 'selected' : '';
                        echo "<option value='{$frase->codigo_frase}' {$selected}>{$frase->codigo_frase} | {$frase->nombre}</option>";
                    } ?>
                </select>
            </div>

            <div class="form-group">
                <label class="control-label" for="codigo_escenario">Escenarios:</label>
                <select name="codigo_escenario" id="codigo_escenario" class="form-control tip select" style="width:100%;">
                    <option value=""> -- SELECCIONE -- </option>
                </select>
            </div>

            <div class="form-group">
                <label class="control-label" for="api_key">Ingrese Token API: *</label>
                <?php echo form_input('api_key', (isset($fel_config->api_key) ? $fel_config->api_key : ''), 'class="form-control" id="api_key" required="required"'); ?>
            </div>

        </div>
        <div class="modal-footer">
            <?php echo form_submit('edit_fel_config', 'Actualizar', 'class="btn btn-primary"'); ?>
        </div>
    </div>
    <?php echo form_close(); ?>
</div>
<script type="text/javascript" src="<?= $assets ?>js/custom.js"></script>
<?= $modal_js ?>

<script type="text/javascript">
    $(document).ready(function () {
        // Recuperamos los valores directamente con PHP para evitar retrasos del DOM
        var saved_escenario = '<?= isset($fel_config->codigo_escenario) ? $fel_config->codigo_escenario : "" ?>';
        var initial_frase = '<?= isset($fel_config->codigo_frase) ? $fel_config->codigo_frase : "" ?>';

        function cargarEscenarios(codigo_frase, preselected_escenario = null) {
            // Mostramos "Cargando" y forzamos la actualización visual del combo
            $('#codigo_escenario').html('<option value="">CARGANDO...</option>').trigger('change');
            
            if(codigo_frase) {
                $.ajax({
                    url: '<?= admin_url('system_settings/get_escenarios_ajax/') ?>' + codigo_frase,
                    type: 'GET',
                    dataType: 'json',
                    success: function(data) {
                        $('#codigo_escenario').empty();
                        $('#codigo_escenario').append('<option value=""> -- SELECCIONE -- </option>');
                        
                        if(data) {
                            $.each(data, function(key, value) {
                                $('#codigo_escenario').append('<option value="'+ value.codigo_escenario +'">'+ value.codigo_escenario + ' | ' + value.escenario +'</option>');
                            });
                        }
                        
                        // Asignamos el valor guardado y FORZAMOS al plugin visual a actualizarse
                        if (preselected_escenario) {
                            $('#codigo_escenario').val(preselected_escenario);
                        }
                        $('#codigo_escenario').trigger('change');
                    }
                });
            } else {
                $('#codigo_escenario').html('<option value=""> -- SELECCIONE -- </option>').trigger('change');
            }
        }

        // Si hay una frase guardada al abrir el modal, cargamos sus escenarios
        if(initial_frase != "") {
            cargarEscenarios(initial_frase, saved_escenario);
        }

        // Al cambiar de frase manualmente
        $('#codigo_frase').change(function() {
            var codigo_frase = $(this).val();
            cargarEscenarios(codigo_frase); // Se manda sin 'preselected' para que el usuario elija de cero
        });
    });
</script>