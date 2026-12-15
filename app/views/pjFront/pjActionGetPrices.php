<?php
// Receipt data: Theme 11 passes its own data on the Extras step, everywhere else it comes from the controller
$P = isset($t11_rcpt) ? $t11_rcpt['price'] : $tpl['price'];
$P_extra_arr = isset($t11_rcpt) ? $t11_rcpt['extra_arr'] : (isset($tpl['extra_arr']) ? $tpl['extra_arr'] : array());
$P_extra_price = isset($t11_rcpt) ? $t11_rcpt['extra_price'] : (isset($tpl['extra_price']) ? $tpl['extra_price'] : 0);
$P_days = isset($t11_rcpt) ? $t11_rcpt['rental_days'] : $tpl['rental_days'];
$t11_rc = $controller->isTheme11();
?>
<?php
if($t11_rc)
{
	?><span class="t11RcptTitle"><?php __('front_t11_receipt');?></span><?php
	if (!isset($t11_space_name))
	{
		$t11_space_name = isset($tpl['space']['name']) ? $tpl['space']['name'] : $controller->t11SpaceName();
	}
	include PJ_VIEWS_PATH . 'pjFront/elements/theme11_receipt.php';
	return;
}
?>
<p class="pjCpbFormSectionTitle"><?php __('front_price');?>:</p><!-- /.pjCpbFormSectionTitle -->
	<?php
	if(!isset($STORE))
	{
		$STORE = @$_SESSION[$controller->defaultStore];
	}
	?>
	
	<div class="row">
		<div class="col-lg-4 col-md-4 col-sm-4 col-xs-12">
			<p>
				<strong><?php __('front_car_space');?>:</strong>
			</p>
		</div><!-- /.col-lg-4 col-md-4 col-sm-4 col-xs-12 -->

		<div class="col-lg-4 col-md-4 col-sm-4 col-xs-12">
			<p class="pjCpbFinalPrice">
				<strong><?php echo $P['rental_price_formatted'];?></strong>
			</p>
		</div><!-- /.col-lg-4 col-md-4 col-sm-4 col-xs-12 -->

	</div><!-- /.row -->
	<div class="row">
		<div class="col-lg-4 col-md-4 col-sm-4 col-xs-12">
			<p>
				<span>&nbsp;&nbsp;&nbsp;&nbsp;<?php echo $tpl['option_arr']['o_price_based_on'] == 'Night' ? __('front_rental_nights', true) : __('front_rental_days', true);?></span>
			</p>
		</div><!-- /.col-lg-4 col-md-4 col-sm-4 col-xs-12 -->

		<div class="col-lg-4 col-md-4 col-sm-4 col-xs-12">
			<p class="pjCpbFinalPrice">
				<span><?php echo $P_days;?></span>
			</p>
		</div><!-- /.col-lg-4 col-md-4 col-sm-4 col-xs-12 -->

	</div><!-- /.row -->
	<?php
	if(!empty($P_extra_arr))
	{
		?>
		<div class="row">
			<div class="col-lg-4 col-md-4 col-sm-4 col-xs-12">
				<p>
					<strong><?php __('front_extras');?>:</strong>
				</p>
			</div><!-- /.col-lg-4 col-md-4 col-sm-4 col-xs-12 -->
		</div><!-- /.row -->
		<?php
		foreach($P_extra_arr as $extra)
		{
			?>
			<div class="row">
				<div class="col-lg-4 col-md-4 col-sm-4 col-xs-12">
					<p>
						<span>&nbsp;&nbsp;&nbsp;&nbsp;<?php echo pjSanitize::html($extra['name']);?></span>
					</p>
				</div><!-- /.col-lg-4 col-md-4 col-sm-4 col-xs-12 -->

				<div class="col-lg-4 col-md-4 col-sm-4 col-xs-12">
					<p class="pjCpbFinalPrice">
						<strong><?php echo pjCurrency::formatPrice($extra['price']);?><small> <?php echo pjSanitize::html($extra['per_text']);?><?php echo $extra['qty'] > 1 ? ' x ' . $extra['qty'] : null;?></small></strong>
					</p>
				</div><!-- /.col-lg-4 col-md-4 col-sm-4 col-xs-12 -->

			</div><!-- /.row -->
			<?php
		}
		?>
		<div class="row">
			<div class="col-lg-4 col-md-4 col-sm-4 col-xs-12">
				<p>
					<span>&nbsp;</span>
				</p>
			</div><!-- /.col-lg-4 col-md-4 col-sm-4 col-xs-12 -->

			<div class="col-lg-4 col-md-4 col-sm-4 col-xs-12">
				<p class="pjCpbFinalPrice">
					<strong><?php echo pjCurrency::formatPrice($P_extra_price);?></strong>
				</p>
			</div><!-- /.col-lg-4 col-md-4 col-sm-4 col-xs-12 -->

		</div><!-- /.row -->
		<?php
	}
	if(isset($STORE['code']) && !empty($STORE['code']))
	{ 
		?>
		<div class="row">
			<div class="col-lg-4 col-md-4 col-sm-4 col-xs-12">
				<p>
					<strong><?php __('front_sub_total');?></strong>
				</p>
			</div><!-- /.col-lg-4 col-md-4 col-sm-4 col-xs-12 -->

			<div class="col-lg-4 col-md-4 col-sm-4 col-xs-12">
				<p class="pjCpbFinalPrice pjCpbPriceStrike">
					<strong><?php echo $P['price_before_formatted'];?></strong>
				</p>
			</div><!-- /.col-lg-4 col-md-4 col-sm-4 col-xs-12 -->
		</div><!-- /.row -->
		<div class="row">
			<div class="col-lg-4 col-md-4 col-sm-4 col-xs-12">
				<p>
					<strong>&nbsp;</strong>
				</p>
			</div><!-- /.col-lg-4 col-md-4 col-sm-4 col-xs-12 -->

			<div class="col-lg-4 col-md-4 col-sm-4 col-xs-12">
				<p class="pjCpbFinalPrice">
					<strong><?php echo $P['price_after_formatted'];?></strong>
				</p>
			</div><!-- /.col-lg-4 col-md-4 col-sm-4 col-xs-12 -->
		</div><!-- /.row -->
		<?php
	}else{
		?>
		<div class="row">
			<div class="col-lg-4 col-md-4 col-sm-4 col-xs-12">
				<p>
					<strong><?php __('front_sub_total');?></strong>
				</p>
			</div><!-- /.col-lg-4 col-md-4 col-sm-4 col-xs-12 -->

			<div class="col-lg-4 col-md-4 col-sm-4 col-xs-12">
				<p class="pjCpbFinalPrice">
					<strong><?php echo $P['price_formatted'];?></strong>
				</p>
			</div><!-- /.col-lg-4 col-md-4 col-sm-4 col-xs-12 -->
		</div><!-- /.row -->
		<?php
	}
	if($P['tax'] > 0)
	{
		?>
		<div class="row">
			<div class="col-lg-4 col-md-4 col-sm-4 col-xs-12">
				<p>
					<strong><?php __('front_tax');?></strong>
				</p>
			</div><!-- /.col-lg-4 col-md-4 col-sm-4 col-xs-12 -->

			<div class="col-lg-4 col-md-4 col-sm-4 col-xs-12">
				<p class="pjCpbFinalPrice">
					<strong><?php echo $P['tax_formatted'];?></strong>
				</p>
			</div><!-- /.col-lg-4 col-md-4 col-sm-4 col-xs-12 -->
		</div><!-- /.row -->
		<?php
	}
	?>
	<div class="row pjCpbRowTotal">
		<div class="col-lg-4 col-md-4 col-sm-4 col-xs-12">
			<p>
				<strong><?php __('front_total');?></strong>
			</p>
		</div><!-- /.col-lg-4 col-md-4 col-sm-4 col-xs-12 -->

		<div class="col-lg-4 col-md-4 col-sm-4 col-xs-12">
			<p class="pjCpbFinalPrice">
				<strong><?php echo $P['total_formatted'];?></strong>
			</p>
		</div><!-- /.col-lg-4 col-md-4 col-sm-4 col-xs-12 -->
	</div><!-- /.row -->
	<?php
	if($P['deposit'] > 0)
	{
		?>
		<div class="row">
			<div class="col-lg-4 col-md-4 col-sm-4 col-xs-12">
				<p>
					<strong><?php __('front_deposit');?></strong>
				</p>
			</div><!-- /.col-lg-4 col-md-4 col-sm-4 col-xs-12 -->

			<div class="col-lg-4 col-md-4 col-sm-4 col-xs-12">
				<p class="pjCpbFinalPrice">
					<strong><?php echo $P['deposit_formatted'];?></strong>
				</p>
			</div><!-- /.col-lg-4 col-md-4 col-sm-4 col-xs-12 -->
		</div><!-- /.row -->
		<?php
	}
	?>