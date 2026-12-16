<?php defined('BASEPATH') or exit('No direct script access allowed'); ?>
<div class="modal-dialog modal-lg">
    <div class="modal-content">
        <div class="modal-header">
            <button type="button" class="close" data-dismiss="modal" aria-hidden="true"><i class="fa fa-2x">&times;</i></button>
            <h4 class="modal-title" id="myModalLabel"><?php echo lang('edit_customer'); ?></h4>
        </div>
        
        <?php $attrib = ['data-toggle' => 'validator', 'role' => 'form'];
        echo admin_form_open('customers/edit/' . $customer->id, $attrib); ?>
        
        <div class="modal-body">
            <p><?= lang('enter_info'); ?></p>

            <div class="row">
                <div class="col-md-6">
                    <div class="form-group">
                        <label class="control-label" for="customer_group"><?php echo $this->lang->line('customer_group'); ?></label>
                        <?php
                        foreach ($customer_groups as $customer_group) {
                            $cgs[$customer_group->id] = $customer_group->name;
                        }
                        echo form_dropdown('customer_group', $cgs, $customer->customer_group_id, 'class="form-control select" id="customer_group" style="width:100%;" required="required"');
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
                        echo form_dropdown('price_group', $pgs, $customer->price_group_id, 'class="form-control select" id="price_group" style="width:100%;"');
                        ?>
                    </div>
                </div>
            </div>

            <div class="row">
                <div class="col-md-6">
                    <div class="form-group person">
                        <label class="control-label" for="name">Nombre / Razón Social</label>
                        <?php echo form_input('name', $customer->name, 'class="form-control tip" id="name" required="required"'); ?>
                    </div>
                    <div class="form-group">
                        <label class="control-label" for="documcliente">Tipo de Documento</label>
                        <?php 
                        $opts_doc = ['NIT' => 'NIT', 'CUI' => 'CUI', 'CF' => 'Consumidor Final (CF)'];
                        $doc_actual = isset($customer->documcliente) ? $customer->documcliente : 'NIT';
                        echo form_dropdown('documcliente', $opts_doc, $doc_actual, 'class="form-control select" id="documcliente" required="required" style="width:100%;"'); 
                        ?>
                    </div>
                    <div class="form-group">
                        <label class="control-label" for="dnicliente">Número de Documento</label>
                        <?php 
                        $dni_actual = isset($customer->dnicliente) ? $customer->dnicliente : '';
                        echo form_input('dnicliente', $dni_actual, 'class="form-control" id="dnicliente" required="required"'); 
                        ?>
                    </div>
                    <div class="form-group">
                        <label class="control-label" for="email_address"><?= lang('email_address'); ?></label>
                        <input type="email" name="email" class="form-control" id="email_address" value="<?= $customer->email ?>"/>
                    </div>
                    <div class="form-group">
                        <label class="control-label" for="phone"><?= lang('phone'); ?></label>
                        <input type="tel" name="phone" class="form-control" id="phone" value="<?= $customer->phone ?>"/>
                    </div>
                </div>
                <div class="col-md-6">
                    <div class="form-group">
                        <label class="control-label" for="address"><?= lang('address'); ?></label>
                        <?php echo form_input('address', $customer->address, 'class="form-control" id="address"'); ?>
                    </div>
                    <div class="form-group">
                        <label class="control-label" for="state">Departamento</label>
                        <?php echo form_input('state', $customer->state, 'class="form-control" id="state"'); ?>
                    </div>
                    <div class="form-group">
                        <label class="control-label" for="city">Municipio</label>
                        <?php echo form_input('city', $customer->city, 'class="form-control" id="city"'); ?>
                    </div>
                    
                    <div class="form-group">
                        <label class="control-label" for="award_points"><?= lang('award_points'); ?></label>
                        <?= form_input('award_points', set_value('award_points', $customer->award_points), 'class="form-control tip" id="award_points"'); ?>
                    </div>
                </div>
            </div>
        </div>
        <div class="modal-footer">
            <?php echo form_submit('edit_customer', lang('edit_customer'), 'class="btn btn-primary"'); ?>
        </div>
    </div>
    <?php echo form_close(); ?>
</div>
<?= $modal_js ?>