<?php defined('BASEPATH') or exit('No direct script access allowed'); ?>
<div class="modal-dialog modal-lg">
    <div class="modal-content">
        <div class="modal-header">
            <button type="button" class="close" data-dismiss="modal" aria-hidden="true"><i class="fa fa-2x">&times;</i></button>
            <h4 class="modal-title" id="myModalLabel"><?php echo lang('add_customer'); ?></h4>
        </div>
        
        <?php $attrib = ['data-toggle' => 'validator', 'role' => 'form', 'id' => 'add-customer-form'];
        echo admin_form_open('customers/add', $attrib); ?>
        
        <div class="modal-body">

            <input type="hidden" name="valido_fel" id="valido_fel" value="0">
            <p><?= lang('enter_info'); ?></p>

            <div class="row">
                <div class="col-md-6">
                    <div class="form-group">
                        <label class="control-label" for="customer_group"><?php echo $this->lang->line('customer_group'); ?></label>
                        <?php
                        foreach ($customer_groups as $customer_group) {
                            $cgs[$customer_group->id] = $customer_group->name;
                        }
                        echo form_dropdown('customer_group', $cgs, $Settings->customer_group, 'class="form-control select" id="customer_group" style="width:100%;" required="required"');
                        ?>
                    </div>
                </div>
                <div class="col-md-6">
                    <div class="form-group">
                        <label class="control-label" for="price_group"><?php echo $this->lang->line('price_group'); ?></label>
                        <?php
                        $pgs[''] = lang('select') . ' ' . lang('price_group');
                        foreach ($price_groups as $price_group) {
                            $pgs[$price_group->id] = $price_group->name;
                        }
                        echo form_dropdown('price_group', $pgs, $Settings->price_group, 'class="form-control select" id="price_group" style="width:100%;"');
                        ?>
                    </div>
                </div>
            </div>

            <div class="row">
                <div class="col-md-6">
                    
                    <div class="form-group">
                        <label class="control-label" for="documcliente">Tipo de Documento</label>
                        <?php 
                        $opts_doc = ['NIT' => 'NIT', 'CUI' => 'CUI', 'CF' => 'Consumidor Final (CF)'];
                        echo form_dropdown('documcliente', $opts_doc, 'NIT', 'class="form-control select" id="documcliente" required="required" style="width:100%;"'); 
                        ?>
                    </div>
                    <div class="form-group">
                        <label class="control-label" for="dnicliente">Número de Documento</label>
                        <?php echo form_input('dnicliente', '', 'class="form-control" id="dnicliente" required="required"'); ?>
                    </div>
                    <div class="form-group person">
                        <label class="control-label" for="name">Nombre / Razón Social</label>
                        <?php echo form_input('name', '', 'class="form-control tip" id="name" required="required"'); ?>
                    </div>
                    <div class="form-group">
                        <label class="control-label" for="email_address"><?= lang('email_address'); ?></label>
                        <input type="email" name="email" class="form-control" id="email_address"/>
                    </div>
                    <div class="form-group">
                        <label class="control-label" for="phone"><?= lang('phone'); ?></label>
                        <input type="tel" name="phone" class="form-control" id="phone"/>
                    </div>
                </div>
                <div class="col-md-6">
                    <div class="form-group">
                        <label class="control-label" for="address"><?= lang('address'); ?></label>
                        <?php echo form_input('address', '', 'class="form-control" id="address"'); ?>
                    </div>
                    <div class="form-group">
                        <label class="control-label" for="state">Departamento</label>
                        <?php echo form_input('state', '', 'class="form-control" id="state"'); ?>
                    </div>
                    <div class="form-group">
                        <label class="control-label" for="city">Municipio</label>
                        <?php echo form_input('city', '', 'class="form-control" id="city"'); ?>
                    </div>
                </div>
            </div>
        </div>
        <div class="modal-footer">
            <?php echo form_submit('add_customer', lang('add_customer'), 'class="btn btn-primary"'); ?>
        </div>
    </div>
    <?php echo form_close(); ?>
</div>
<script type="text/javascript">
    $(document).ready(function (e) {
        $('#add-customer-form').bootstrapValidator({
            feedbackIcons: {
                valid: 'fa fa-check',
                invalid: 'fa fa-times',
                validating: 'fa fa-refresh'
            }, excluded: [':disabled']
        });
        $('select.select').select2({minimumResultsForSearch: 7});
        fields = $('.modal-content').find('.form-control');
        $.each(fields, function () {
            var id = $(this).attr('id');
            var iname = $(this).attr('name');
            var iid = '#' + id;
            if (!!$(this).attr('data-bv-notempty') || !!$(this).attr('required')) {
                $("label[for='" + id + "']").append(' *');
                $(document).on('change', iid, function () {
                    $('form[data-toggle="validator"]').bootstrapValidator('revalidateField', iname);
                });
            }
        });



        // El evento 'blur' asegura que solo busque al presionar Tabulador o hacer clic fuera del campo DIEGO DAZA
        $('#dnicliente').on('blur', function() {
            var numero = $(this).val().replace(/-/g, "").toUpperCase();
            var tipo = $('#documcliente').val();
            
            if (numero === '') return;
            
            // Reemplazamos el valor en el input por el número limpio y en mayúsculas
            $(this).val(numero);

            // Si es CF, es válido por defecto
            if (numero === 'CF') {
                $('#name').val('CONSUMIDOR FINAL');
                $('#address').val('CIUDAD');
                $('#valido_fel').val('1');
                $('form[data-toggle="validator"]').bootstrapValidator('revalidateField', 'name');
                return;
            }
            
            // --- 1. EFECTO VISUAL DE "VERIFICANDO" ---
            $('#name').val('VERIFICANDO EN SAT...');
            var btnSubmit = $('#add-customer-form').find(':submit');
            btnSubmit.attr('disabled', true); // Bloqueamos el botón de guardar temporalmente
            
            // Consultamos al backend usando GET y la URL nativa de CodeIgniter
            $.ajax({
                url: '<?= admin_url("customers/validar_documento_fel") ?>',
                type: 'GET',
                data: {
                    dnicliente: numero,
                    documcliente: tipo
                },
                dataType: 'json',
                success: function(data) {
                    btnSubmit.attr('disabled', false); // Desbloqueamos el botón
                    
                    if (data.valido) {
                        $('#name').val(data.nombre);
                        $('#address').val(data.direccion);
                        $('#valido_fel').val('1'); // Marcamos como apto para Facturar
                        
                        // Revalidamos el campo nombre
                        $('form[data-toggle="validator"]').bootstrapValidator('revalidateField', 'name');
                        
                        // --- 2. MENSAJE DE ÉXITO ---
                        bootbox.alert('<span style="color:#00a65a; font-weight:bold;"><i class="fa fa-check-circle"></i> ¡Cliente válido para facturación!</span><br>Los datos fueron recuperados correctamente.');
                        
                    } else {
                        $('#name').val('CONSUMIDOR FINAL');
                        $('#address').val('CIUDAD');
                        $('#valido_fel').val('0'); // Marcamos como NO apto
                        
                        // Mostramos alerta de error al usuario
                        bootbox.alert('<span style="color:#a94442; font-weight:bold;"><i class="fa fa-warning"></i> ' + data.mensaje + '</span><br>El cliente se guardará, pero solo será apto para emisión de Tickets.');
                    }
                },
                error: function(jqXHR, textStatus, errorThrown) {
                    btnSubmit.attr('disabled', false); // Desbloqueamos el botón en caso de error
                    $('#name').val(''); // Limpiamos el texto de verificando
                    console.error("Error en AJAX:", textStatus, errorThrown);
                    bootbox.alert('Error de conexión al validar el documento. Intente de nuevo.');
                }
            });
        });


    });


</script>