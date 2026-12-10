<table id="tblSpacesClone" style="display: none">
	<tbody>
		<tr data-idx="{INDEX}">
			<td>
				<div class="form-group">
					<div class="input-group"> 
						<input type="text" name="date_from[{INDEX}]" id="date_from_{INDEX}" value="<?php echo $today;?>" class="form-control datepick required" readonly="readonly" data-msg-required="<?php __('lblFieldRequired');?>" /> 
						<span class="input-group-addon"><i class="fa fa-calendar"></i></span>
					</div>
				</div>
			</td>
			
			<td>
				<div class="form-group">
					<div class="input-group"> 
						<input type="text" name="date_to[{INDEX}]" id="date_to_{INDEX}" value="<?php echo $next_year;?>" class="form-control datepick required" readonly="readonly" data-msg-required="<?php __('lblFieldRequired');?>" /> 
						<span class="input-group-addon"><i class="fa fa-calendar"></i></span>
					</div>
				</div>
			</td>

			<td>
				<div class="form-group">
					<input class="required" type="text" name="spaces[{INDEX}]" id="spaces_{INDEX}" data-msg-required="<?php __('lblFieldRequired');?>" />
				</div>
			</td>

			<td>
				<div class="m-t-xs text-right">
					<div class="form-group">
						<a href="javascript:void(0);" class="btn btn-danger btn-outline btn-sm cpRemoveDate"><i class="fa fa-trash"></i></a>
					</div>
				</div>
			</td>
		</tr>
	</tbody>
</table>