<?php
/**
 * Theme 11 ("Boarding pass"): route stepper. Set $t11_step (1-6) before including.
 */
if (!isset($controller) || !$controller->isTheme11())
{
	return;
}
$t11_step = isset($t11_step) ? (int) $t11_step : 1;
$t11_names = array(
	1 => __('front_t11_step_dates', true),
	2 => __('front_t11_step_space', true),
	3 => __('front_t11_step_extras', true),
	4 => __('front_t11_step_pay', true),
	5 => __('front_t11_step_review', true),
	6 => __('front_t11_step_done', true)
);
?>
<div class="t11Route">
	<?php
	foreach ($t11_names as $k => $name)
	{
		$cls = $k == $t11_step ? ' on' : ($k < $t11_step ? ' dn' : '');
		?><div class="t11Step<?php echo $cls;?>"><i><?php echo $k < $t11_step ? '&#10003;' : $k;?></i><span><?php echo pjSanitize::html($name);?></span></div><?php
	}
	?>
</div>
