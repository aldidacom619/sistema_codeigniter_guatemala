$(document).ready(function () {
    // Función para armar el nombre automático DIEGO DAZA
    function generarNombreAutomatico() {
        var unidad_txt = $("#p_unit_m option:selected").text();
        var tipo = $('#p_tipo_m').val();
        var factor = $('#p_factor_m').val() || 0;
        var limite = $('#p_limit_m').val() || 0;
        var nombre_auto = "";
        var mayorista = "";
        if (unidad_txt != 'MAYORISTA' && unidad_txt != 'MINORISTA')
        {
            if (unidad_txt !== "" && unidad_txt !== "Seleccionar Unidad") {
                if (tipo === 'PRE') {
                    // Formato: Caja - 50
                    nombre_auto = unidad_txt + " - " + factor;
                } else {
                    // Formato: Unidad (1 - 20)
                    nombre_auto = unidad_txt + " (" + factor + " - " + limite + ")";
                }
            }
            mayorista = "SI";
            $('#p_mayorista_m').val(mayorista).trigger('change.select2');    
            $('#costo_Factor').show();
            //$('#precio_aplicado').show();
        }
        else
        {
            mayorista = "NO";
            $('#p_mayorista_m').val(mayorista).trigger('change.select2');
            $('#costo_Factor').hide();
            //$('#precio_aplicado').hide();
            
            nombre_auto = unidad_txt;
            $('#p_factor_m').val(1);
        }

        
        $('#p_name_m').val(nombre_auto);

    }

    // Disparar generación de nombre al cambiar valores
    $(document).on('change keyup', '#p_unit_m, #p_tipo_m, #p_factor_m, #p_limit_m, #p_price_m', function() {
        generarNombreAutomatico();
        calcular_precio_unitario();
    });

    // Abrir Modal
    $('#btn-add-presentation').click(function () {
        
        var costo_actual = $('#cost').val()|| 0;

        $('#p_costo_actual').val(costo_actual);

        $('#modal-presentation').modal({
            backdrop: 'static',
            keyboard: false,
            show: true
        });
    });

    // Control de Tipo según Unidad
    $('#p_unit_m').change(function () {
        var unidad = $(this).val();
        $('#p_price_aplicado').val('0');
        if (unidad == "1") {
            $('#p_tipo_m').val('ESTC').trigger('change.select2');
            $('#p_tipo_m').attr('disabled', true);
            $('#div_limit').show();
            $('#precio_aplicado').hide();
        } else {
            $('#p_tipo_m').val('PRE').trigger('change.select2');
            $('#p_tipo_m').attr('disabled', true);
            $('#div_limit').hide();
            $('#p_limit_m').val('0');
            $('#precio_aplicado').show();

        }
        generarNombreAutomatico();
    });


   

    function calcular_precio_unitario()
    {
        var p_tipo    = $('#p_tipo_m').val();
        var p_factor  = parseFloat($('#p_factor_m').val()) || 0;
        var p_price   = parseFloat($('#p_price_m').val()) || 0;
        var p_limit   = parseFloat($('#p_limit_m').val()) || 0;
        var precio_unitario_real = 0;
        if(p_tipo === 'PRE')
        {
            if(p_factor > 0)
            {
                precio_unitario_real = (p_price / p_factor);        
            }
            
        }
        else
        {
            if(p_limit > 0)
            {
                precio_unitario_real = (p_price / p_limit);
            }
        }
        

        $('#p_price_aplicado').val(precio_unitario_real);
    }

    // Agregar ítem a la tabla
    $('#add-presentation-item').click(function (e) {
        e.preventDefault();

        var p_tipo    = $('#p_tipo_m').val();
        var p_unit_id = $('#p_unit_m').val();
        var p_unit_nm = $("#p_unit_m option:selected").text();
        var p_name    = $.trim($('#p_name_m').val()); // El nombre ya viene auto-generado
        var p_factor  = parseFloat($('#p_factor_m').val()) || 0;
        var p_limit   = parseFloat($('#p_limit_m').val()) || 0;
        var p_price   = parseFloat($('#p_price_m').val()) || 0;
        var p_costo_base = parseFloat($('#cost').val()) || 0;

        var p_mayorista = $('#p_mayorista_m').val(); // Captura el valor

        if (p_name === '' || p_unit_id === '' || p_factor <= 0 || p_price <= 0) {
            bootbox.alert("Por favor, complete todos los campos con valores válidos.");
            return false;
        }

        // Validación de margen de utilidad
        var precio_unitario_real = (p_tipo === 'PRE') ? (p_price / p_factor) : p_limit;


        if(p_tipo === 'PRE')
        {
            var precio_unitario_real = (p_price / p_factor);
        }
        else
        {
            var precio_unitario_real = (p_price / p_limit);
        }

        if (precio_unitario_real < p_costo_base) 
        {
            bootbox.alert("¡ALERTA DE PÉRDIDA! El precio resultante ("+precio_unitario_real.toFixed(2)+") es menor al costo."); 
            return false;
        }

        if (p_tipo === 'ESTC' && p_limit <= p_factor) {
            bootbox.alert("En escalas, el límite 'Hasta' debe ser mayor al 'Desde'.");
            return false;
        }

        // Inserción
        $('.empty-row').hide();
        var tipo_label = (p_tipo === 'ESTC') ? '<span class="label label-warning">ESCALA</span>' : '<span class="label label-info">PRESENTACIÓN</span>';
        
        var row = `
            <tr>
                <td><input type="hidden" name="p_tipo[]" value="${p_tipo}">${tipo_label}</td>
                <td><input type="hidden" name="p_name[]" value="${p_name}">${p_name}</td>
                <td><input type="hidden" name="p_unit[]" value="${p_unit_id}">${p_unit_nm}</td>
                <td><input type="hidden" name="p_factor[]" value="${p_factor}">${p_factor}</td>
                <td><input type="hidden" name="p_limit[]" value="${p_limit}">${p_limit}</td>
                <td><input type="hidden" name="p_price[]" value="${p_price}">${p_price.toFixed(2)}</td>
                <td><input type="hidden" name="p_mayorista[]" value="${p_mayorista}">${p_mayorista}</td> <td class="text-center"><i class="fa fa-times tip pointer del-presentation" style="color:red;"></i></td>
            </tr>
        `;

        $('#p-body').append(row);

        // Reset
        $('#p_name_m, #p_factor_m, #p_limit_m, #p_price_m').val('');
        $('#p_unit_m').val('').trigger('change');
        $('#p_tipo_m').attr('disabled', false);
        $('#modal-presentation').modal('hide');
    });

    // ELIMINAR FILA (CORREGIDO: Delegación de evento para elementos dinámicos)
    $(document).on('click', '.del-presentation', function () {
        var fila = $(this).closest('tr');
        fila.remove();
        if ($('#p-body tr:visible').length == 0) {
            $('#p-body').append('<tr class="empty-row"><td colspan="7" class="text-center">No hay presentaciones adicionales.</td></tr>');
        }
    });

   
});