<?php 
$get = $controller->_get->raw();
?>
<div class="container-fluid pjCpbContainer<?php echo $controller->t11Cls(1);?>">
	<?php $t11_step = 1; include PJ_VIEWS_PATH . 'pjFront/elements/theme11_head.php'; ?>
	<div class="panel panel-default pjCpbPanel">
		<div class="panel-heading clearfix pjCpbHead">
			<h1 class="panel-title pull-left pjCpbTitle"><?php __('front_select_your_dates')?></h1><!-- /.panel-title pull-left pjCpbTitle -->
			<div class="btn-group pull-right pjCpbLanguage">
				<?php
				include_once PJ_VIEWS_PATH . 'pjFront/elements/locale.php';
				?>
			</div><!-- /.btn-group pull-right pjCpbLanguage -->
		</div><!-- /.panel-heading clearfix pjCpbHead -->
		<div class="panel-body pjCpbBody">
			<div class="row pjCpbForm pjCpbFormChoose">
				<?php
				$time_format = 'HH:mm';
				if((strpos($tpl['option_arr']['o_time_format'], 'a') > -1))
				{
				    $time_format = 'hh:mm a';
				}
				if((strpos($tpl['option_arr']['o_time_format'], 'A') > -1))
				{
				    $time_format = 'hh:mm A';
				}
				$months = __('months', true);
				ksort($months);
				$short_days = __('short_days', true);
								
				$STORE = @$_SESSION[$controller->defaultStore];
				
				if(isset($STORE['from']))
				{
					$from = date($tpl['option_arr']['o_date_format'], strtotime($STORE['from'])) . ' ' . date($tpl['option_arr']['o_time_format'], strtotime($STORE['from']));
					$to = date($tpl['option_arr']['o_date_format'], strtotime($STORE['to'])) . ' ' . date($tpl['option_arr']['o_time_format'], strtotime($STORE['to']));
				} else {
					$tomorrow = date('Y-m-d 10:00:00', strtotime('+1 day'));
					$after_tomorrow = date('Y-m-d 10:00:00', strtotime('+2 day'));					
					$from = date($tpl['option_arr']['o_date_format'], strtotime($tomorrow)) . ' ' . date($tpl['option_arr']['o_time_format'], strtotime($tomorrow));
					$to = date($tpl['option_arr']['o_date_format'], strtotime($after_tomorrow)) . ' ' . date($tpl['option_arr']['o_time_format'], strtotime($after_tomorrow));
				}
				?>
				<form id="pjCpSearchForm_<?php echo $get['index']?>" action="#" method="post">
					<div id="pjCpCalendarLocale_<?php echo $get['index']?>" style="display:none;" data-wstart="<?php echo (int) $tpl['option_arr']['o_week_start']; ?>" data-pricebased="<?php echo pjSanitize::html($tpl['option_arr']['o_price_based_on']); ?>" data-dateformat="<?php echo pjUtil::toMomemtJS($tpl['option_arr']['o_date_format']); ?>" data-format="<?php echo pjUtil::toMomemtJS($tpl['option_arr']['o_date_format']); ?> <?php echo $time_format;?>" data-timeformat="<?php echo $time_format;?>" data-months="<?php echo implode("_", $months);?>" data-days="<?php echo implode("_", $short_days);?>"></div>
					<?php
					$t11 = $controller->isTheme11();
					if ($t11)
					{
						$t11_ph = array(
							'pick-in' => __('front_t11_pick_entry', true),
							'pick-out' => __('front_t11_pick_exit', true),
							'bad' => __('front_t11_exit_error', true),
							'day' => __('front_t11_duration_day', true),
							'days' => __('front_t11_duration_days', true),
							'night' => __('front_t11_duration_night', true),
							'nights' => __('front_t11_duration_nights', true),
							'hour' => __('front_t11_duration_hour', true),
							'hours' => __('front_t11_duration_hours', true),
							'hour-lbl' => __('front_t11_hour_label', true),
							'min-lbl' => __('front_t11_minute_label', true)
						);
						$t11_attr = '';
						foreach ($t11_ph as $k => $v)
						{
							$t11_attr .= ' data-' . $k . '="' . pjSanitize::html($v) . '"';
						}
						?>
						<div class="t11Dates"<?php echo $t11_attr;?>>
							<div class="t11Cards">
								<div class="t11Card" data-pick="in">
									<div class="t11Big"></div>
									<div class="t11CardTx"><small><?php __('front_entry_date_time');?></small><b class="t11Dow"></b><span class="t11TimeBox" data-w="in" role="group" aria-label="<?php __('front_entry_date_time', false, true);?>"></span></div>
								</div>
								<div class="t11Mid" aria-hidden="true"><i>&rarr;</i><span class="t11Days"></span></div>
								<div class="t11Card" data-pick="out">
									<div class="t11Big"></div>
									<div class="t11CardTx"><small><?php __('front_exit_date_time');?></small><b class="t11Dow"></b><span class="t11TimeBox" data-w="out" role="group" aria-label="<?php __('front_exit_date_time', false, true);?>"></span></div>
								</div>
							</div>
							<div class="t11Quick"><em><?php __('front_t11_quick_pick');?></em>
								<?php foreach (array(1, 3, 7, 14, 30) as $n) { ?><button type="button" data-n="<?php echo $n;?>"><?php echo str_replace('%s', $n, __($tpl['option_arr']['o_price_based_on'] == 'Night' ? ($n == 1 ? 'front_t11_duration_night' : 'front_t11_duration_nights') : ($n == 1 ? 'front_t11_duration_day' : 'front_t11_duration_days'), true));?></button><?php } ?>
							</div>
							<div class="t11Alert" role="alert" style="display:none"></div>
							<div class="t11Cal">
								<div class="t11Mnav"><button type="button" class="t11Prev" aria-label="<?php __('front_t11_prev_month', false, true);?>">&lsaquo;</button><b class="t11Month"></b><button type="button" class="t11Next" aria-label="<?php __('front_t11_next_month', false, true);?>">&rsaquo;</button></div>
								<div class="t11Strip"></div>
								<div class="t11Calf"><span class="t11CalHint"></span></div>
							</div>
							<div class="t11Hint"><i>i</i><span><?php __('front_t11_total_time');?>: <b class="t11Total"></b>. <?php __('front_t11_hint');?></span></div>
						</div>
						<?php
					}
					?>
					<div class="col-lg-9 col-md-9 col-sm-12 col-xs-12<?php echo $t11 ? ' t11Native' : '';?>">
						<div class="row">
							<div class="col-lg-6 col-md-6 col-sm-6 col-xs-12">
								<div class="form-group">
									<div class="row pjCbCalendar">
										<label for="" class="col-lg-12 col-md-12 col-sm-12 col-xs-12 control-label"><?php __('front_entry_date_time');?></label>
										<div class="col-lg-12 col-md-12 col-sm-12 col-xs-12">
											<div class="input-group date pjCpbDatePicker">
												<input type="text" name="from" id="from" value="<?php echo $from;?>" data-wt="open" readonly="readonly" class="form-control pjCpbDateTimePicker pjCpbDateTimeFrom required" data-msg-required="<?php __('front_field_required');?>"/>
												
												<span class="input-group-addon pjCpbDateTimeIcon">
													<i class="fa fa-calendar"></i>
												</span>
											</div><!-- /.input-group date pjCpbDatePicker -->
											<div class="help-block with-errors"><ul class="list-unstyled"></ul></div>
										</div><!-- /.col-lg-6 col-md-6 col-sm-6 col-xs-6 -->
									</div>
								</div><!-- /.form-group -->
							</div><!-- /.col-lg-6 col-md-6 col-sm-6 col-xs-12 -->
							<div class="col-lg-6 col-md-6 col-sm-6 col-xs-12">
								<div class="form-group">
									<div class="row pjCbCalendar">
										<label for="" class="col-lg-12 col-md-12 col-sm-12 col-xs-12 control-label"><?php __('front_exit_date_time');?></label>
										<div class="col-lg-12 col-md-12 col-sm-12 col-xs-12">
											<div class="input-group date pjCpbDatePicker">
												<input type="text" name="to" id="to" value="<?php echo $to;?>" data-wt="open" readonly="readonly" data-min="<?php echo date('Y-m-d-H-i-0', strtotime($from));?>" class="form-control pjCpbDateTimePicker pjCpbDateTimeTo required" data-msg-required="<?php __('front_field_required');?>"/>
												
												<span class="input-group-addon pjCpbDateTimeIcon">
													<i class="fa fa-calendar"></i>
												</span>
											</div><!-- /.input-group date pjCpbDatePicker -->
											<div class="help-block with-errors"><ul class="list-unstyled"></ul></div>
										</div><!-- /.col-lg-6 col-md-6 col-sm-6 col-xs-6 -->
									</div>
								</div><!-- /.form-group -->
							</div><!-- /.col-lg-6 col-md-6 col-sm-6 col-xs-12 -->
						</div><!-- /.row -->
					</div><!-- /.col-lg-9 col-md-9 col-sm-12 col-xs-12 -->
					<div class="col-lg-3 col-md-3 col-sm-12 col-xs-12 pjCpbFormActions">
						<input type="submit" class="btn btn-default btn-block pjCpbBtn pjCpbBtnPrimary pjCpbSelectorButton pjCpbBtnSearch" value="<?php __('front_btn_choose_your_space');?>" />
					</div><!-- /.col-lg-3 col-md-3 col-sm-12 col-xs-12 pjCpbFormActions -->
				</form>
			</div><!-- /.row pjCpbForm pjCpbFormChoose -->
		</div><!-- /.panel-body pjCpbBody -->
	</div>
</div>