<select name="price_id[<?php echo $tpl['get']['index'];?>]" id="price_id_<?php echo $tpl['get']['index'];?>" class="form-control required" data-msg-required="<?php __('lblFieldRequired');?>">
	<option value="">-- <?php __('lblChoose'); ?> --</option>
	<?php 
	if(!empty($tpl['arr']))
	{
		foreach ($tpl['arr'] as $price)
		{
			?><option value="<?php echo $price['id']; ?>"><?php echo date($tpl['option_arr']['o_date_format'], strtotime($price['date_from'])); ?> - <?php echo date($tpl['option_arr']['o_date_format'], strtotime($price['date_to'])); ?></option><?php
		}
	}
	?>
</select>