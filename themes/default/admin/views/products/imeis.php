<?php defined('BASEPATH') or exit('No direct script access allowed'); ?>

<div class="box">
    <div class="box-header">
        <h2 class="blue"><i class="fa-fw fa fa-mobile"></i>Administración y Control de Códigos IMEI</h2>
        <div class="box-icon">
            <ul class="btn-tasks">
                <li class="dropdown">
                    <button type="button" class="btn btn-primary btn-sm" id="btn_abrir_modal_nuevo" style="margin-right:15px; margin-top:5px;">
                        <i class="fa fa-plus-circle"></i> Registrar Nuevo IMEI
                    </button>
                </li>
            </ul>
        </div>
    </div>
    <div class="box-content">
        <div class="row">
            <div class="col-lg-12">
                <p class="introtext">Listado general de números IMEI registrados en el sistema. Los equipos vendidos figuran como solo lectura para preservar el histórico de cajas.</p>
                <div class="table-responsive">
                    <table id="ImeiDataTable" class="table table-bordered table-hover table-striped table-condensed" style="width:100%;">
                        <thead>
                            <tr class="primary">
                                <th style="width: 10%;">ID</th>
                                <th style="width: 30%;">Número IMEI</th>
                                <th style="width: 40%;">Observaciones / Comentarios</th>
                                <th style="width: 15%;">Estado Venta</th>
                                <th style="width: 5%; text-align:center;">Acciones</th>
                            </tr>
                        </thead>
                        <tbody>
                            <tr>
                                <td colspan="5" class="dataTables_empty"><?= lang('loading_data_from_server') ?></td>
                            </tr>
                        </tbody>
                    </table>
                </div>
            </div>
        </div>
    </div>
</div>

<div class="modal fade" id="modalFormImei" tabindex="-1" role="dialog" aria-labelledby="modalFormImeiLabel" aria-hidden="true">
    <div class="modal-dialog modal-md">
        <div class="modal-content">
            <div class="modal-header">
                <button type="button" class="close" data-dismiss="modal" aria-hidden="true">
                    <i class="fa fa-2x">&times;</i>
                </button>
                <h4 class="modal-title" id="modalFormImeiLabel"></h4>
            </div>
            <form id="formImeiTransaccional" autocomplete="off">
                <div class="modal-body">
                    <input type="hidden" name="imei_id" id="imei_id" value="">
                    
                    <input type="hidden" name="<?= $this->security->get_csrf_token_name(); ?>" value="<?= $this->security->get_csrf_hash(); ?>" />

                    <div class="form-group">
                        <label for="numeroimei" class="control-label bold">Número del IMEI *</label>
                        <input type="text" name="numeroimei" id="numeroimei" class="form-control" maxlength="20" required placeholder="Ej: 860293048592013">
                    </div>

                    <div class="form-group">
                        <label for="observaciones" class="control-label bold">Observaciones / Detalles</label>
                        <textarea name="observaciones" id="observaciones" class="form-control skip" rows="3" placeholder="Ingrese comentarios adicionales sencillos..."></textarea>
                    </div>
                </div>
                <div class="modal-footer">
                    <button type="button" class="btn btn-default" data-dismiss="modal">Cancelar</button>
                    <button type="submit" class="btn btn-primary" id="btnGuardarImei">Guardar Registro</button>
                </div>
            </form>
        </div>
    </div>
</div>

<script type="text/javascript">
    $(document).ready(function () {
        
        // Inicialización vinculada al objeto global oTable de SMA
        oTable = $('#ImeiDataTable').dataTable({
            "aaSorting": [[0, "desc"]],
            "bProcessing": true, 
            "bServerSide": true,
            "sAjaxSource": '<?= admin_url('imeis/getImeis') ?>',
            "fnServerData": function (sSource, aoData, fnCallback) {
                aoData.push({
                    "name": "<?= $this->security->get_csrf_token_name() ?>",
                    "value": "<?= $this->security->get_csrf_hash() ?>"
                });
                $.ajax({
                    'dataType': 'json', 
                    'type': 'POST', 
                    'url': sSource, 
                    'data': aoData, 
                    'success': fnCallback
                });
            },
            "aoColumns": [
                null, // Index 0: ID
                null, // Index 1: Número IMEI
                null, // Index 2: Observaciones
                {     // Index 3: Estado Venta
                    "mRender": function (data, type, row) {
                        if (parseInt(data) === 1) return '<span class="label label-success">Disponible</span>';
                        if (parseInt(data) === 2) return '<span class="label label-info">Vendido</span>';
                        return '<span class="label label-danger">Inactivo</span>';
                    },
                    "className": "text-center"
                },
                {     // Index 4: Columna de Acciones Personalizada
                    "bSortable": false, 
                    "className": "text-center",
                    "mRender": function (data, type, row) {
                        var id = row[0];       // Recupera ID
                        var estado = parseInt(row[3]); // Recupera Estado Venta (ahora en la posición 3)

                        if (estado === 2) {
                            return '<div class="text-center"><span class="label label-default"><i class="fa fa-lock"></i> Histórico</span></div>';
                        } else {
                            return '<div class="text-center">' +
                                '<button type="button" class="btn btn-warning btn-xs btn-editar-imei" data-id="'+id+'" title="Editar IMEI" style="margin-right:3px;"><i class="fa fa-edit"></i></button>' +
                                '<button type="button" class="btn btn-danger btn-xs btn-eliminar-imei" data-id="'+id+'" title="Eliminar IMEI"><i class="fa fa-trash-o"></i></button>' +
                            '</div>';
                        }
                    }
                }
            ]
        });

        // Abrir Modal - Registro Nuevo
        $('#btn_abrir_modal_nuevo').click(function () {
            $('#formImeiTransaccional')[0].reset();
            $('#imei_id').val('');
            $('#observaciones').val(''); 
            $('#modalFormImeiLabel').html('<i class="fa fa-plus"></i> Registrar Nuevo Equipo IMEI');
            $('#modalFormImei').modal('show');
        });

        // Abrir Modal - Editar Registro
        $(document).on('click', '.btn-editar-imei', function () {
            var id = $(this).data('id');
            $.ajax({
                url: '<?= admin_url('imeis/obtener_registro/') ?>' + id,
                type: 'GET',
                dataType: 'json',
                success: function (res) {
                    if (res.status === 'success') {
                        $('#formImeiTransaccional')[0].reset();
                        $('#imei_id').val(res.data.id);
                        $('#numeroimei').val(res.data.numeroimei);
                        
                        var obs = (res.data.observaciones != null) ? res.data.observaciones : '';
                        $('#observaciones').val(obs);

                        $('#modalFormImeiLabel').html('<i class="fa fa-edit"></i> Modificar Registro de IMEI');
                        $('#modalFormImei').modal('show');
                    } else {
                        bootbox.alert(res.message);
                    }
                }
            });
        });

        // Envío por AJAX POST del Formulario
        $('#formImeiTransaccional').submit(function (e) {
            e.preventDefault();
            $('#btnGuardarImei').attr('disabled', true).text('Procesando...');

            $.ajax({
                url: '<?= admin_url('imeis/guardar') ?>',
                type: 'POST',
                data: $(this).serialize(),
                dataType: 'json',
                success: function (res) {
                    $('#btnGuardarImei').attr('disabled', false).text('Guardar Registro');
                    
                    if (res.status === 'success') {
                        $('#modalFormImei').modal('hide');
                        oTable.fnDraw(); 
                        
                        bootbox.alert({
                            title: "<i class='fa fa-check-circle text-success'></i> Operación Exitosa",
                            message: res.message
                        });
                    } else {
                        bootbox.alert(res.message);
                    }
                },
                error: function() {
                    $('#btnGuardarImei').attr('disabled', false).text('Guardar Registro');
                    bootbox.alert('Error crítico de red o de comunicación con el servidor.');
                }
            });
        });

        // Eliminación Lógica
        $(document).on('click', '.btn-eliminar-imei', function () {
            var id = $(this).data('id');
            var token_name = "<?= $this->security->get_csrf_token_name() ?>";
            var token_hash = "<?= $this->security->get_csrf_hash() ?>";
            
            bootbox.confirm("¿Dar de baja este código IMEI del inventario activo?", function (result) {
                if (result) {
                    var postData = {};
                    postData[token_name] = token_hash;
                    
                    $.ajax({
                        url: '<?= admin_url('imeis/eliminar/') ?>' + id,
                        type: 'POST',
                        data: postData,
                        dataType: 'json',
                        success: function (res) {
                            if (res.status === 'success') {
                                oTable.fnDraw();
                                bootbox.alert(res.message);
                            } else {
                                bootbox.alert(res.message);
                            }
                        }
                    });
                }
            });
        });
    });
</script>