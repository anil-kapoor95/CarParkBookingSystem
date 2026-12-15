<?php 
$get = $controller->_get->raw();
?>
<div class="container-fluid pjCpbContainer<?php echo $controller->t11Cls(5);?>">
	<?php $t11_step = 5; include PJ_VIEWS_PATH . 'pjFront/elements/theme11_head.php'; ?>
	<div class="panel panel-default pjCpbPanel">
		<div class="panel-heading clearfix pjCpbHead">
			<h1 class="panel-title pull-left pjCpbTitle"><?php __('front_review_confirm')?></h1><!-- /.panel-title pull-left pjCpbTitle -->
			<div class="btn-group pull-right pjCpbLanguage">
				<?php
				include_once PJ_VIEWS_PATH . 'pjFront/elements/locale.php';
				?>
			</div><!-- /.btn-group pull-right pjCpbLanguage -->
		</div><!-- /.panel-heading clearfix pjCpbHead -->
		<?php
		if($tpl['status'] == 'OK')
		{ 
			?>
			<form id="pjCpbPreviewForm_<?php echo $get['index']?>" class="pjCpbCheckoutform" action="#" method="post">
				<input type="hidden" name="cp_preview" value="1" />
				<?php $t11 = $controller->isTheme11(); ?>
				<?php if ($t11) { ?><div class="t11Main"><div class="t11Left"><?php } ?>
    			<div class="panel-body pjCpbBody">
    				<?php
    				
    				$STORE = @$_SESSION[$controller->defaultStore];
    				$FORM = @$_SESSION[$controller->defaultForm];
    				
    				$from = date($tpl['option_arr']['o_date_format'], strtotime($STORE['from'])) . ', ' . date($tpl['option_arr']['o_time_format'], strtotime($STORE['from']));
    				$to = date($tpl['option_arr']['o_date_format'], strtotime($STORE['to'])) . ', ' . date($tpl['option_arr']['o_time_format'], strtotime($STORE['to']));
    							
    				?>
    				<div class="pjCpbRentalDetails">
        				<p class="pjCpbFromPrev">
        					<?php
        					if($tpl['rental_days'] != 1)
        					{
        					    echo sprintf($tpl['option_arr']['o_price_based_on'] == 'Night' ? __('front_date_night_range', true) : __('front_date_range', true), $tpl['rental_days'], $from, $to);
        					}else{
        					    echo sprintf($tpl['option_arr']['o_price_based_on'] == 'Night' ? __('front_date_night_range_singluar', true) : __('front_date_range_singluar', true), $tpl['rental_days'], $from, $to);
        					}
        					?>
        					<a href="#" class="btn-link pjCpbChangeDates"><i class="glyphicon glyphicon-cog"></i> <?php __('front_change_dates');?></a>
        				</p><!-- /.pull-left pjCpbFromPrev -->
        				<p class="pjCpbFromPrev">
        					<?php __('front_space');?>: <?php echo pjSanitize::html($tpl['space']['name']);?>
        					<a href="#" class="btn-link pjCpbChangeSpace"><i class="glyphicon glyphicon-cog"></i> <?php __('front_change');?></a>
        				</p><!-- /.pjCpbFromPrev -->
        				<?php
        				if(!empty($tpl['extras']))
        				{ 
        					?>
        					<p class="pjCpbFromPrev">
        						<?php __('front_extras');?>: <?php echo join("; ", $tpl['extras']);?>
        						<a href="#" class="btn-link pjCpbChangeExtras" data-space_id="<?php echo $tpl['space']['id'];?>"><i class="glyphicon glyphicon-cog"></i> <?php __('front_change');?></a>
        					</p><!-- /.pjCpbFromPrev -->
        					<?php
        				} 
        				?>
    				</div>
    				<br/>
    				<ul class="list-group pjCpbForm pjCpbFormConfirm">
    					<li class="list-group-item pjCpbFormSection">
    						<p class="pjCpbFormConfirmTitle"><?php __('front_read_booking_review')?></p><!-- /.pjCpbFormConfirmTitle -->
    						
    						<p class="pjCpbFormSectionTitle"><?php __('front_personal_details');?></p><!-- /.pjCpbFormSectionTitle -->
    						
    						<?php
    						if (in_array((int) $tpl['option_arr']['o_bf_include_title'], array(2,3)))
    						{
    							$personal_titles = __('personal_titles', true);
    							?>
    							<dl class="dl-horizontal">
    								<dt><?php __('front_title'); ?><?php echo $controller->t11Colon();?></dt>
    								<dd><?php echo isset($FORM['c_title']) ? @$personal_titles[$FORM['c_title']] : null;?></dd>
    							</dl><!-- /.dl-horizontal -->
    							<?php
    						}
    						if (in_array((int) $tpl['option_arr']['o_bf_include_name'], array(2,3)))
    						{
    							?>
    							<dl class="dl-horizontal">
    								<dt><?php __('front_name'); ?><?php echo $controller->t11Colon();?></dt>
    								<dd><?php echo pjSanitize::html(@$FORM['c_name']); ?></dd>
    							</dl><!-- /.dl-horizontal -->
    							<?php
    						}
    						if (in_array((int) $tpl['option_arr']['o_bf_include_email'], array(2,3)))
    						{
    							?>
    							<dl class="dl-horizontal">
    								<dt><?php __('front_email'); ?><?php echo $controller->t11Colon();?></dt>
    								<dd><?php echo pjSanitize::html(@$FORM['c_email']); ?></dd>
    							</dl><!-- /.dl-horizontal -->
    							<?php
    						}
    						if (in_array((int) $tpl['option_arr']['o_bf_include_phone'], array(2,3)))
    						{
    							?>
    							<dl class="dl-horizontal">
    								<dt><?php __('front_phone'); ?><?php echo $controller->t11Colon();?></dt>
    								<dd><?php echo pjSanitize::html(@$FORM['c_phone']); ?></dd>
    							</dl><!-- /.dl-horizontal -->
    							<?php
    						}
    						if (in_array((int) $tpl['option_arr']['o_bf_include_company'], array(2,3)))
    						{
    							?>
    							<dl class="dl-horizontal">
    								<dt><?php __('front_company'); ?><?php echo $controller->t11Colon();?></dt>
    								<dd><?php echo pjSanitize::html(@$FORM['c_company']); ?></dd>
    							</dl><!-- /.dl-horizontal -->
    							<?php
    						}
    						if (in_array((int) $tpl['option_arr']['o_bf_include_address'], array(2,3)))
    						{
    							?>
    							<dl class="dl-horizontal">
    								<dt><?php __('front_address'); ?><?php echo $controller->t11Colon();?></dt>
    								<dd><?php echo pjSanitize::html(@$FORM['c_address']); ?></dd>
    							</dl><!-- /.dl-horizontal -->
    							<?php
    						}
    						if (in_array((int) $tpl['option_arr']['o_bf_include_country'], array(2,3)))
    						{
    							?>
    							<dl class="dl-horizontal">
    								<dt><?php __('front_country'); ?><?php echo $controller->t11Colon();?></dt>
    								<dd><?php echo isset($tpl['country_arr']) ? pjSanitize::html($tpl['country_arr']['name']) : null; ?></dd>
    							</dl><!-- /.dl-horizontal -->
    							<?php
    						}
    						if (in_array((int) $tpl['option_arr']['o_bf_include_state'], array(2,3)))
    						{
    							?>
    							<dl class="dl-horizontal">
    								<dt><?php __('front_state'); ?><?php echo $controller->t11Colon();?></dt>
    								<dd><?php echo pjSanitize::html(@$FORM['c_state']); ?></dd>
    							</dl><!-- /.dl-horizontal -->
    							<?php
    						}
    						if (in_array((int) $tpl['option_arr']['o_bf_include_city'], array(2,3)))
    						{
    							?>
    							<dl class="dl-horizontal">
    								<dt><?php __('front_city'); ?><?php echo $controller->t11Colon();?></dt>
    								<dd><?php echo pjSanitize::html(@$FORM['c_city']); ?></dd>
    							</dl><!-- /.dl-horizontal -->
    							<?php
    						}
    						if (in_array((int) $tpl['option_arr']['o_bf_include_zip'], array(2,3)))
    						{
    							?>
    							<dl class="dl-horizontal">
    								<dt><?php __('front_zip'); ?><?php echo $controller->t11Colon();?></dt>
    								<dd><?php echo pjSanitize::html(@$FORM['c_zip']); ?></dd>
    							</dl><!-- /.dl-horizontal -->
    							<?php
    						}
    						if (in_array((int) $tpl['option_arr']['o_bf_include_notes'], array(2,3)))
    						{
    							?>
    							<dl class="dl-horizontal">
    								<dt><?php __('front_notes'); ?><?php echo $controller->t11Colon();?></dt>
    								<dd><?php echo pjSanitize::html(nl2br(@$FORM['c_notes'])); ?></dd>
    							</dl><!-- /.dl-horizontal -->
    							<?php
    						}
    						ob_start();
    						if (in_array((int) $tpl['option_arr']['o_bf_include_regno'], array(2,3)))
    						{
    							?>
    							<dl class="dl-horizontal">
    								<dt><?php __('front_regno'); ?><?php echo $controller->t11Colon();?></dt>
    								<dd><?php echo pjSanitize::html(@$FORM['c_regno']); ?></dd>
    							</dl><!-- /.dl-horizontal -->
    							<?php
    						}
    						if (in_array((int) $tpl['option_arr']['o_bf_include_model'], array(2,3)))
    						{
    							?>
    							<dl class="dl-horizontal">
    								<dt><?php __('front_model'); ?><?php echo $controller->t11Colon();?></dt>
    								<dd><?php echo pjSanitize::html(@$FORM['c_model']); ?></dd>
    							</dl><!-- /.dl-horizontal -->
    							<?php
    						}
    						if (in_array((int) $tpl['option_arr']['o_bf_include_make'], array(2,3)))
    						{
    							?>
    							<dl class="dl-horizontal">
    								<dt><?php __('front_make'); ?><?php echo $controller->t11Colon();?></dt>
    								<dd><?php echo pjSanitize::html(@$FORM['c_make']); ?></dd>
    							</dl><!-- /.dl-horizontal -->
    							<?php
    						}
    						$ob_fields = ob_get_contents();
    						ob_end_clean();
    						?>
    					</li><!-- /.list-group-item pjCpbFormSection -->
    					<?php
    					if(!empty($ob_fields))
    					{ 
    						?>
    						<li class="list-group-item pjCpbFormSection">
    							<p class="pjCpbFormSectionTitle"><?php __('front_car_details');?></p><!-- /.pjCpbFormSectionTitle -->
    			
    							<?php if ($controller->isTheme11()) { ?>
    							<div class="t11CarDetails"><?php echo $ob_fields;?></div>
    							<?php } else { ?>
    							<dl class="dl-horizontal">
    								<?php echo $ob_fields;?>
    							</dl><!-- /.dl-horizontal -->
    							<?php } ?>
    						</li><!-- /.list-group-item pjCpbFormSection -->
    						<?php
    					}
    					if ($tpl['option_arr']['o_payment_disable'] == 'No')
    					{ 
    						$payment_methods = $tpl['payment_titles'];
    						?>
    						<li class="list-group-item pjCpbFormSection">
    							<p class="pjCpbFormSectionTitle"><?php __('front_payment_details');?></p><!-- /.pjCpbFormSectionTitle -->
    			
    							<dl class="dl-horizontal">
    								<dt><?php __('front_payment_method')?></dt>
    								<dd><?php echo @$payment_methods[$FORM['payment_method']]; ?></dd>
    							</dl><!-- /.dl-horizontal -->
    							<?php
    							if($FORM['payment_method'] == 'bank')
    							{
    								?>
    								<dl class="dl-horizontal">
    									<dt><?php __('front_bank_account'); ?></dt>
    									<dd><?php echo nl2br(pjSanitize::clean($tpl['bank_account']));?></dd>
    								</dl><!-- /.dl-horizontal -->
    								<?php
    							}
    							?>
    						</li><!-- /.list-group-item pjCpbFormSection -->
    						<?php
    					} 
    					?>
    					<?php ob_start(); ?>
    					<li class="list-group-item pjCpbFormSection">
    						<p class="pjCpbFormSectionTitle"><?php __('front_price');?>:</p><!-- /.pjCpbFormSectionTitle -->
    						<?php
    						$extra_price = isset($tpl['price']['extra_compilation']) ? (!empty($tpl['price']['extra_compilation']) ? $tpl['price']['extra_compilation']['extra_price'] : 0) : 0; 
    						?>
    						<dl class="dl-horizontal">
    							<dt><?php __('front_car_space');?><?php echo $controller->t11Colon();?></dt>
    							<dd><?php echo $tpl['price']['rental_price_formatted'];?></dd>
    		
    							<dt><?php __('front_extras');?><?php echo $controller->t11Colon();?></dt>
    							<dd><?php echo pjCurrency::formatPrice($extra_price);?></dd>
    							<?php
    							if(isset($STORE['code']) && !empty($STORE['code']))
    							{ 
    								?>
    								<dt><?php __('front_sub_total');?><?php echo $controller->t11Colon();?></dt>
    								<dd><?php echo $tpl['price']['price_after_formatted'];?></dd>
    								<?php
    							}else{
    								?>
    								<dt><?php __('front_sub_total');?><?php echo $controller->t11Colon();?></dt>
    								<dd><?php echo $tpl['price']['price_formatted'];?></dd>
    								<?php
    							}
    							if($tpl['price']['tax'] > 0)
    							{ 
    								?>
    								<dt><?php __('front_tax');?><?php echo $controller->t11Colon();?></dt>
    								<dd><?php echo $tpl['price']['tax_formatted'];?></dd>
    								<?php
    							} 
    							?>
    							<dt class="pjCpbTotalDt"><?php __('front_total');?><?php echo $controller->t11Colon();?></dt>
    							<dd class="pjCpbTotalDd"><?php echo $tpl['price']['total_formatted'];?></dd>
    							<?php
    							if($tpl['price']['deposit'] > 0)
    							{ 
    								?>
    								<dt><?php __('front_deposit');?><?php echo $controller->t11Colon();?></dt>
    								<dd><?php echo $tpl['price']['deposit_formatted'];?></dd>
    								<?php
    							} 
    							?>
    						</dl><!-- /.dl-horizontal -->
    					</li><!-- /.list-group-item pjCpbFormSection -->
    					<?php
    					$t11_price_li = ob_get_clean();
    					if (!$t11)
    					{
    						echo $t11_price_li;
    					}
    					?>
    				</ul><!-- /.list-group pjCpbForm pjCpbFormConfirm -->
    			</div><!-- /.panel-body pjCpbBody -->
			
				<div class="panel-footer clearfix text-right pjCpbFooter">
					<a href="#" class="btn btn-default pjCpbBtn pjCpbBtnPrimary pull-left pjCpbSelectorButton pjCpbBackToCheckout" data-space_id="<?php echo $tpl['space']['id'];?>"><i class="fa fa-angle-double-left"></i> <?php __('front_btn_back');?></a>
					<input type="submit" class="btn btn-default pjCpbBtn pjCpbBtnPrimary pull-right pjCpbSelectorButton" value="<?php __('front_btn_confirm_booking')?>" />					
				</div><!-- /.panel-footer clearfix text-right pjCpbFooter -->
				<?php
				if ($t11)
				{
					?>
					</div><!-- /.t11Left -->
					<div class="t11Right">
						<div class="t11Receipt">
							<span class="t11RcptTitle"><?php __('front_t11_receipt');?></span>
							<?php
							$P = $tpl['price'];
							$P_extra_arr = $tpl['extra_arr'];
							$P_days = $tpl['rental_days'];
							$t11_space_name = $tpl['space']['name'];
							include PJ_VIEWS_PATH . 'pjFront/elements/theme11_receipt.php';
							?>
						</div>
					</div><!-- /.t11Right -->
					</div><!-- /.t11Main -->
					<?php
				}
				?>
			</form>
			
			<div class="modal fade pjTbModal" id="pjCpbPreviewModal" tabindex="-1" role="dialog" aria-labelledby="myModalLabel" aria-hidden="true">
			  	<div class="modal-dialog">
			    	<div class="modal-content">
			      		
					    <div id="pjCpbPreviewMessage" class="modal-body text-danger"></div>
				      	<div class="modal-footer">
				        	<button type="button" class="btn btn-default pjTbBtn pjTbBtnPrimary" data-pj-dismiss="modal"><?php __('front_btn_close');?></button>
				      	</div>
			    	</div>
			  	</div>
			</div>
			<?php
		}else{
			?>
			<div class="panel-body pjCpbBody">
				<p class="text-warning"><?php __('front_missing_parameters');?></p>
			</div>
			<div class="panel-footer clearfix text-right pjCpbFooter">
				<input type="button" class="btn btn-default pjCpbBtn pjCpbBtnPrimary pjCpbSelectorButton pjCpbBtnStartOver" value="<?php __('front_btn_start_over')?>" />
			</div><!-- /.panel-footer clearfix text-right pjCpbFooter -->
			<?php 
		} 
		?>
	</div><!-- /.panel panel-default pjCpbPanel -->
</div>