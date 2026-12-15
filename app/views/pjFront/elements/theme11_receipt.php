<?php
/**
 * Theme 11: itemised booking breakdown (receipt).
 * Expects: $P (price array from pjAppController::getPrice), $P_extra_arr, $P_days and optionally $t11_space_name.
 * The first group is the car space (name, days x unit price), then the extras, then sub-total, discount, tax, total and deposit.
 */
$opt = $tpl['option_arr'];
$days = (float) $P_days;
$rental = (float) $P['rental_price'];
$unit = $days > 0 ? round($rental / $days, 2) : 0;
$show_unit = $days > 0 && abs($unit * $days - $rental) < 0.01;
$has_code = isset($P['price_before_discount']);
$sub_total = $has_code ? $P['price_before_formatted'] : $P['price_formatted'];
$discount = $has_code ? round($P['price_before_discount'] - $P['price_after_discount'], 2) : 0;
$code = '';
if ($has_code)
{
	$st = isset($STORE) ? $STORE : @$_SESSION[$controller->defaultStore];
	$code = isset($st['code']) ? $st['code'] : '';
}
$days_label = $opt['o_price_based_on'] == 'Night' ? __('front_rental_nights', true) : __('front_rental_days', true);
$space_name = isset($t11_space_name) ? $t11_space_name : (isset($tpl['space']['name']) ? $tpl['space']['name'] : '');
?>
<div class="t11Rc">
	<div class="t11RcHd"><?php __('front_car_space');?></div>
	<div class="t11RcRow t11RcMain"><span><?php echo pjSanitize::html($space_name);?></span><b><?php echo $P['rental_price_formatted'];?></b></div>
	<div class="t11RcRow t11RcSub"><span><?php echo pjSanitize::html($days_label);?></span><span><?php echo $show_unit ? (float) $P_days . ' &times; ' . pjCurrency::formatPrice($unit) : (float) $P_days;?></span></div>
	<?php
	if (!empty($P_extra_arr))
	{
		?><div class="t11RcHd"><?php __('front_extras');?></div><?php
		foreach ($P_extra_arr as $extra)
		{
			$line = (float) $extra['price'] * (int) $extra['qty'] * ($extra['per'] == 'day' ? $days : 1);
			?>
			<div class="t11RcRow t11RcMain"><span><?php echo pjSanitize::html($extra['name']);?></span><b><?php echo pjCurrency::formatPrice($line);?></b></div>
			<div class="t11RcRow t11RcSub"><span><?php echo pjSanitize::html($extra['per_text']);?></span><span><?php echo (int) $extra['qty'] . ' &times; ' . pjCurrency::formatPrice($extra['price']) . ($extra['per'] == 'day' ? ' &times; ' . (float) $P_days : '');?></span></div>
			<?php
		}
	}
	?>
	<div class="t11RcRule"></div>
	<div class="t11RcRow"><span><?php __('front_sub_total');?></span><b><?php echo $sub_total;?></b></div>
	<?php if ($has_code && $discount > 0) { ?>
		<div class="t11RcRow t11RcDisc"><span><?php echo pjSanitize::html($code);?> &middot; <?php echo pjSanitize::html(isset($P['discount_text']) ? $P['discount_text'] : $P['discount_formatted']);?></span><b>&minus;<?php echo pjCurrency::formatPrice($discount);?></b></div>
	<?php } ?>
	<?php if ($P['tax'] > 0) { ?>
		<div class="t11RcRow"><span><?php __('front_tax');?> (<?php echo (float) $opt['o_tax_payment'];?>%)</span><b><?php echo $P['tax_formatted'];?></b></div>
	<?php } ?>
	<div class="t11RcRow t11RcTotal"><span><?php __('front_total');?></span><b><?php echo $P['total_formatted'];?></b></div>
	<?php if ($P['deposit'] > 0) { ?>
		<div class="t11RcRow t11RcDep"><span><?php __('front_deposit');?> (<?php echo (float) $opt['o_deposit_payment'];?>%)</span><b><?php echo $P['deposit_formatted'];?></b></div>
	<?php } ?>
</div>
