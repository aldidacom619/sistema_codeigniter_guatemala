$(document).ready(function () {
    var editRowIndex = null;

    // 1. CARGA INICIAL
    if (typeof presentacionesExistentes !== 'undefined' && presentacionesExistentes !== null) {
        renderizarTabla(presentacionesExistentes);
    }

    // --- FUNCIONES DE APOYO ---  DIEGO DAZA

    function limpiarModal() {
        $('#p_id_m, #p_unit_m_hidden, #p_tipo_m_hidden, #p_name_m, #p_factor_m, #p_price_m').val('');
        $('#p_limit_m').val('0');
        $('#p_unit_m').val('').prop('disabled', false).trigger('change.select2');
        $('#p_tipo_m').val('PRE').prop('disabled', false).trigger('change.select2');
        $('#div_limit').hide();
        $('#lbl_factor').text('Cantidad (Factor) *');
    }

    function generarNombreAutomatico() {
        var unidad_txt = $("#p_unit_m option:selected").text();
        var tipo = $('#p_tipo_m').val();
        var factor = parseFloat($('#p_factor_m').val()) || 0;
        var limite = parseFloat($('#p_limit_m').val()) || 0;
        var nombre_auto = "";
        var mayorista = "";
        if (unidad_txt != 'MAYORISTA' && unidad_txt != 'MINORISTA')
        {
            if (unidad_txt !== "" && unidad_txt !== "Seleccionar Unidad" && unidad_txt !== "Seleccionar Unidad primero") {
                if (tipo === 'PRE') {
                    nombre_auto = unidad_txt + " - " + factor;
                } else {
                    nombre_auto = unidad_txt + " (" + factor + " - " + limite + ")";
                }
            }
            mayorista = "SI";
            $('#costo_Factor').show();
            $('#p_mayorista_m').val(mayorista).trigger('change.select2');
        }
        else
        {
            mayorista = "NO";
            $('#p_mayorista_m').val(mayorista).trigger('change.select2');
            $('#costo_Factor').hide();
           
            nombre_auto = unidad_txt;
            $('#p_factor_m').val(1);
        }

        $('#p_name_m').val(nombre_auto);
    }

    function construirFilaHTML(id, tipo, name, unit_id, unit_nm, factor, limit, price, mayorista) {
        var rowClass = (id === "" || id === null) ? 'success' : '';
        var tipoLabel = (tipo === 'ESTC') ? '<span class="label label-warning">ESCALA</span>' : '<span class="label label-info">PRESENTACIÓN</span>';
        var botonEliminar = (tipo === 'ESTC' || unit_id != "1") ? `<i class="fa fa-trash-o btn-del-p pointer text-danger" title="Eliminar"></i>` : '';

        return `
            <tr class="${rowClass}" data-name="${name}">
                <td>
                    <input type="hidden" class="row-tipo" value="${tipo}">
                    ${tipoLabel}
                </td>
                <td>
                    <input type="hidden" class="row-id" value="${id || ''}">
                    <input type="hidden" class="row-name" value="${name}">
                    ${name}
                </td>
                <td><input type="hidden" class="row-unit-id" value="${unit_id}">${unit_nm}</td>
                <td><input type="hidden" class="row-factor" value="${factor}">${parseFloat(factor)}</td>
                <td><input type="hidden" class="row-limit" value="${limit}">${parseFloat(limit)}</td>
                <td>
                    <input type="hidden" class="row-price" value="${price}">
                    <span class="row-price-text">${parseFloat(price).toFixed(2)}</span>
                </td>               
                <td><input type="hidden" class="row-mayorista" value="${mayorista}">${mayorista}</td>
                <td class="text-center">
                    <i class="fa fa-edit btn-edit-p pointer text-primary" style="margin-right:10px;"></i>
                    ${botonEliminar}
                </td>
            </tr>`;
    }

    function renderizarTabla(datos) {
        $('#p-body').empty();
        $.each(datos, function (i, p) {
            var limite = p.factor_limit ? p.factor_limit : 0;
            $('#p-body').append(construirFilaHTML(p.id, p.tipo, p.name, p.unit_id, p.name_unit, p.factor, limite, p.price, p.calculo_mayorista));
        });
        actualizarVistaPreviaJson();
    }

    // --- FUNCIÓN CLAVE: CONSTRUCCIÓN DEL JSON ---
        // --- FUNCIÓN CLAVE: CONSTRUCCIÓN DEL JSON ---
    function actualizarVistaPreviaJson() 
    {
        var estado = { "existentes": [], "nuevos": [], "eliminados": [] };
        
        // 1. Capturamos los IDs eliminados
        var delids = $('#p_deleted_ids').val();
        if (delids) {
            estado.eliminados = delids.split(',').filter(x => x !== "").map(Number);
        }

        // NUEVO: Obtenemos el precio que está escrito actualmente en el formulario principal
        var precioFormulario = parseFloat($('#price').val()) || 0;

        // 2. Recorremos la tabla
        $('#p-body tr').each(function() {
            var row = $(this);
            if(row.hasClass('empty-row')) return;
            
            var id   = row.find('.row-id').val();
            var tipo = row.find('.row-tipo').val();
            var factor = row.find('.row-factor').val();
            var precioFila = row.find('.row-price').val();
            var unitId = row.find('.row-unit-id').val(); // <-- CAPTURAMOS EL UNIT ID

            // CORRECCIÓN: Si esta fila es la UNIDAD (tipo PRE y unit_id = 1), forzamos el precio del formulario.
            // Ya NO usamos el factor, porque MAYORISTA también puede tener factor 1.
            if (tipo === 'PRE' && unitId == '1') {
                precioFila = precioFormulario;
            }

            var item = {
                "tipo":         tipo, 
                "name":         row.find('.row-name').val(),
                "unit_id":      unitId, // Usamos la variable capturada
                "factor":       factor,
                "factor_limit": row.find('.row-limit').val(), 
                "price":        precioFila,
                "calculo_mayorista": row.find('.row-mayorista').val() 
            };

            if (id !== "" && id !== null && id !== undefined) {
                item.id = id;
                estado.existentes.push(item);
            } else {
                estado.nuevos.push(item);
            }
        });

        var jsonFinal = JSON.stringify(estado);
        $('#presentations_package').val(jsonFinal);
        console.log("JSON GENERADO:", estado);
    }

    // --- EVENTOS DE INTERFAZ ---

    $(document).on('change keyup', '#p_unit_m, #p_tipo_m, #p_factor_m, #p_limit_m, #p_price_m', function() {
        generarNombreAutomatico();
        calcular_precio_unitario();
    });

    $('#p_unit_m').change(function () {
        var unidad = $(this).val();
        if (unidad == "1") {
            $('#p_tipo_m').val('ESTC').prop('disabled', true).trigger('change.select2');
            $('#div_limit').show();
             $('#precio_aplicado').hide();
            $('#lbl_factor').text('Cantidad Desde *');

        } else if (unidad != "") {
            $('#p_tipo_m').val('PRE').prop('disabled', true).trigger('change.select2');
            $('#div_limit').hide();
            $('#precio_aplicado').show();
            $('#p_limit_m').val('0');
            $('#lbl_factor').text('Cantidad (Factor) *');
        }
    });

    function calcular_precio_unitario()
    {
        var p_tipo    = $('#p_tipo_m').val();
        var p_factor  = parseFloat($('#p_factor_m').val()) || 0;
        var p_price   = parseFloat($('#p_price_m').val()) || 0;
        var p_limit   = parseFloat($('#p_limit_m').val()) || 0;
        var precio_unitario_real = 0;
        if(p_tipo === 'PRE') {
            if(p_factor > 0) { precio_unitario_real = (p_price / p_factor); }
        } else {
            if(p_limit > 0) { precio_unitario_real = (p_price / p_limit); }
        }
        $('#p_price_aplicado').val(precio_unitario_real);
    }
    
    // --- EVENTOS DE MODAL ---

    $('#btn-add-presentation').off('click').on('click', function (e) {
        e.preventDefault();
        var scrollPos = $(window).scrollTop();
        editRowIndex = null; 
        limpiarModal();

        var costo_actual = $('#cost').val()|| 0;
        $('#p_costo_actual').val(costo_actual);

        $('#mModalLabel').text("Agregar Presentación o Escala");
        $('#modal-presentation').modal({backdrop: 'static', keyboard: false, show: true});
        setTimeout(function() { $(window).scrollTop(scrollPos); }, 100);
    });

    $(document).on('click', '.btn-edit-p', function (e) {
        e.preventDefault();
        var scrollPos = $(window).scrollTop();
        var row = $(this).closest('tr');
        editRowIndex = row.index();
        
        var id = row.find('.row-id').val();
        var tipo = row.find('.row-tipo').val();
        var unit_id = row.find('.row-unit-id').val();
        var mayorista = row.find('.row-mayorista').val();

        var costo_actual = $('#cost').val()|| 0;
        $('#p_costo_actual').val(costo_actual);

        $('#p_id_m').val(id);
        $('#p_factor_m').val(parseFloat(row.find('.row-factor').val()));
        $('#p_limit_m').val(parseFloat(row.find('.row-limit').val()));
        $('#p_price_m').val(parseFloat(row.find('.row-price').val()));
        
        $('#p_unit_m').val(unit_id).prop('disabled', true).trigger('change.select2');
        $('#p_tipo_m').val(tipo).prop('disabled', true).trigger('change.select2');

        $('#p_mayorista_m').val(mayorista).trigger('change.select2');
        $('#p_unit_m_hidden').val(unit_id);
        $('#p_tipo_m_hidden').val(tipo);

        (tipo === 'ESTC') ? $('#div_limit').show() : $('#div_limit').hide();
        
        setTimeout(generarNombreAutomatico, 50);
        calcular_precio_unitario();
        
        $('#mModalLabel').text("Editar Registro");
        $('#modal-presentation').modal({backdrop: 'static', keyboard: false, show: true});
        setTimeout(function() { $(window).scrollTop(scrollPos); }, 100);
    });

    // --- GUARDAR Y VALIDAR ---

    $('#add-presentation-item').off('click').on('click', function (e) {
        e.preventDefault();

        var p_tipo = ($('#p_tipo_m').is(':disabled')) ? $('#p_tipo_m_hidden').val() : $('#p_tipo_m').val();
        if (!p_tipo) { p_tipo = $('#p_tipo_m').val(); }

        var p_id      = $('#p_id_m').val();
        var p_unit_id = ($('#p_unit_m').is(':disabled')) ? $('#p_unit_m_hidden').val() : $('#p_unit_m').val();
        var p_unit_nm = $("#p_unit_m option:selected").text();
        var p_name    = $('#p_name_m').val();
        var p_factor  = parseFloat($('#p_factor_m').val()) || 0;
        var p_limit   = parseFloat($('#p_limit_m').val()) || 0;
        var p_price   = parseFloat($('#p_price_m').val()) || 0;
        var p_mayorista = $('#p_mayorista_m').val();

        var cost_clean = ($('#cost').val() || "0").replace(/[^0-9.]/g, ''); 
        var p_costo_base = parseFloat(cost_clean) || 0;
        var unitario_real = (p_tipo === 'PRE') ? (p_price / p_factor) : p_price;

        if (p_name === '' || p_unit_id === '' || p_factor <= 0 || p_price <= 0) {
            bootbox.alert("Faltan datos obligatorios.");
            return false;
        }

        if (unitario_real <= p_costo_base) {
            bootbox.dialog({
                title: "<i class='fa fa-exclamation-triangle' style='color:red;'></i> ¡ALERTA DE PÉRDIDA!",
                message: "El precio unitario (<b>" + unitario_real.toFixed(2) + "</b>) es menor o igual al costo (<b>" + p_costo_base.toFixed(2) + "</b>).",
                buttons: { danger: { label: "Corregir", className: "btn-danger" } }
            });
            return false;
        }

        // Sincronización con el precio principal al editar la unidad
        if (p_unit_id == "1" && p_tipo === 'PRE') {
            $('#price').val(p_price).trigger('change');
        }

        var filaHTML = construirFilaHTML(p_id, p_tipo, p_name, p_unit_id, p_unit_nm, p_factor, p_limit, p_price, p_mayorista);
    
        if (editRowIndex !== null) {
            $('#p-body tr').eq(editRowIndex).replaceWith(filaHTML);
        } else {
            $('.empty-row').remove();
            $('#p-body').append(filaHTML);
        }
        
        actualizarVistaPreviaJson();
        $('#modal-presentation').modal('hide');
    });

    $(document).on('click', '.btn-del-p', function () {
        var row = $(this).closest('tr');
        var id = row.find('.row-id').val();
        bootbox.confirm("¿Eliminar registro?", function(res) {
            if(res) {
                if (id) {
                    var cur = $('#p_deleted_ids').val();
                    $('#p_deleted_ids').val(cur + (cur ? ',' : '') + id);
                }
                row.remove();
                actualizarVistaPreviaJson();
            }
        });
    });

        // NUEVO: Sincronizar el precio del formulario con la fila de unidad en la tabla
    $(document).on('input change keyup', '#price', function () {
        var nuevoPrecio = parseFloat($(this).val()) || 0;
        console.log("Precio escrito en el campo principal:", nuevoPrecio);

        // Buscamos la fila cuyo nombre sea exactamente "UNIDAD" (como viene de la BD)
        var filaUnidad = $('#p-body tr').filter(function () {
            var nombreFila = $(this).find('.row-name').val();
            return nombreFila === 'UNIDAD';
        });

        // Si por alguna razón no se encuentra por nombre, tomamos la primera fila (que siempre es la unidad)
        if (filaUnidad.length === 0) {
            filaUnidad = $('#p-body tr').first();
            console.log("No se encontró por nombre, usando la primera fila.");
        }

        if (filaUnidad.length > 0) {
            // Actualizamos el input oculto (que es el que arma el JSON)
            filaUnidad.find('.row-price').val(nuevoPrecio);
            
            // Actualizamos el texto visible
            filaUnidad.find('.row-price-text').text(nuevoPrecio.toFixed(2));
            
            // Reconstruimos el JSON
            actualizarVistaPreviaJson();
            console.log("Fila UNIDAD actualizada a:", nuevoPrecio);
        } else {
            console.log("No se encontró ninguna fila en la tabla de presentaciones.");
        }
    });
});