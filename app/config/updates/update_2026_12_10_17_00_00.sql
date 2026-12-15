-- Theme 11 ("Boarding pass"): option, labels and default theme. Idempotent: safe to run more than once.

UPDATE `options` SET `value`='0|1|2|3|4|5|6|7|8|9|10|11::11', `label`='Default|Theme 1|Theme 2|Theme 3|Theme 4|Theme 5|Theme 6|Theme 7|Theme 8|Theme 9|Theme 10|Theme 11' WHERE `key`='o_theme' AND `value` NOT LIKE '%|11::%';
INSERT INTO `options` (`foreign_id`, `key`, `tab_id`, `value`, `label`, `type`, `order`, `is_visible`, `style`) SELECT 1, 'o_theme11_design', 99, '', NULL, 'string', 1, 0, NULL FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM `options` WHERE `foreign_id`=1 AND `key`='o_theme11_design');

INSERT INTO `plugin_base_fields` (`key`, `type`, `label`, `source`, `modified`) SELECT 'option_themes_ARRAY_11', 'arrays', 'option_themes_ARRAY_11', 'script', NULL FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM `plugin_base_fields` WHERE `key`='option_themes_ARRAY_11');
SET @id := (SELECT `id` FROM `plugin_base_fields` WHERE `key`='option_themes_ARRAY_11' LIMIT 1);
INSERT INTO `plugin_base_multi_lang` (`foreign_id`, `model`, `locale`, `field`, `content`, `source`) SELECT @id, 'pjBaseField', l.`id`, 'title', 'Theme 11', 'script' FROM `plugin_base_locale` l WHERE NOT EXISTS (SELECT 1 FROM `plugin_base_multi_lang` m WHERE m.`foreign_id`=@id AND m.`model`='pjBaseField' AND m.`locale`=l.`id` AND m.`field`='title');

INSERT INTO `plugin_base_fields` (`key`, `type`, `label`, `source`, `modified`) SELECT 'front_t11_brand', 'frontend', 'Label / Theme 11 brand title', 'script', NULL FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM `plugin_base_fields` WHERE `key`='front_t11_brand');
SET @id := (SELECT `id` FROM `plugin_base_fields` WHERE `key`='front_t11_brand' LIMIT 1);
INSERT INTO `plugin_base_multi_lang` (`foreign_id`, `model`, `locale`, `field`, `content`, `source`) SELECT @id, 'pjBaseField', l.`id`, 'title', 'Car Park Booking', 'script' FROM `plugin_base_locale` l WHERE NOT EXISTS (SELECT 1 FROM `plugin_base_multi_lang` m WHERE m.`foreign_id`=@id AND m.`model`='pjBaseField' AND m.`locale`=l.`id` AND m.`field`='title');

INSERT INTO `plugin_base_fields` (`key`, `type`, `label`, `source`, `modified`) SELECT 'front_t11_tagline', 'frontend', 'Label / Theme 11 brand tagline', 'script', NULL FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM `plugin_base_fields` WHERE `key`='front_t11_tagline');
SET @id := (SELECT `id` FROM `plugin_base_fields` WHERE `key`='front_t11_tagline' LIMIT 1);
INSERT INTO `plugin_base_multi_lang` (`foreign_id`, `model`, `locale`, `field`, `content`, `source`) SELECT @id, 'pjBaseField', l.`id`, 'title', 'Reserve your space in a minute', 'script' FROM `plugin_base_locale` l WHERE NOT EXISTS (SELECT 1 FROM `plugin_base_multi_lang` m WHERE m.`foreign_id`=@id AND m.`model`='pjBaseField' AND m.`locale`=l.`id` AND m.`field`='title');

INSERT INTO `plugin_base_fields` (`key`, `type`, `label`, `source`, `modified`) SELECT 'front_t11_step_dates', 'frontend', 'Label / Theme 11 step 1 name', 'script', NULL FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM `plugin_base_fields` WHERE `key`='front_t11_step_dates');
SET @id := (SELECT `id` FROM `plugin_base_fields` WHERE `key`='front_t11_step_dates' LIMIT 1);
INSERT INTO `plugin_base_multi_lang` (`foreign_id`, `model`, `locale`, `field`, `content`, `source`) SELECT @id, 'pjBaseField', l.`id`, 'title', 'Dates', 'script' FROM `plugin_base_locale` l WHERE NOT EXISTS (SELECT 1 FROM `plugin_base_multi_lang` m WHERE m.`foreign_id`=@id AND m.`model`='pjBaseField' AND m.`locale`=l.`id` AND m.`field`='title');

INSERT INTO `plugin_base_fields` (`key`, `type`, `label`, `source`, `modified`) SELECT 'front_t11_step_space', 'frontend', 'Label / Theme 11 step 2 name', 'script', NULL FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM `plugin_base_fields` WHERE `key`='front_t11_step_space');
SET @id := (SELECT `id` FROM `plugin_base_fields` WHERE `key`='front_t11_step_space' LIMIT 1);
INSERT INTO `plugin_base_multi_lang` (`foreign_id`, `model`, `locale`, `field`, `content`, `source`) SELECT @id, 'pjBaseField', l.`id`, 'title', 'Space', 'script' FROM `plugin_base_locale` l WHERE NOT EXISTS (SELECT 1 FROM `plugin_base_multi_lang` m WHERE m.`foreign_id`=@id AND m.`model`='pjBaseField' AND m.`locale`=l.`id` AND m.`field`='title');

INSERT INTO `plugin_base_fields` (`key`, `type`, `label`, `source`, `modified`) SELECT 'front_t11_step_extras', 'frontend', 'Label / Theme 11 step 3 name', 'script', NULL FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM `plugin_base_fields` WHERE `key`='front_t11_step_extras');
SET @id := (SELECT `id` FROM `plugin_base_fields` WHERE `key`='front_t11_step_extras' LIMIT 1);
INSERT INTO `plugin_base_multi_lang` (`foreign_id`, `model`, `locale`, `field`, `content`, `source`) SELECT @id, 'pjBaseField', l.`id`, 'title', 'Extras', 'script' FROM `plugin_base_locale` l WHERE NOT EXISTS (SELECT 1 FROM `plugin_base_multi_lang` m WHERE m.`foreign_id`=@id AND m.`model`='pjBaseField' AND m.`locale`=l.`id` AND m.`field`='title');

INSERT INTO `plugin_base_fields` (`key`, `type`, `label`, `source`, `modified`) SELECT 'front_t11_step_pay', 'frontend', 'Label / Theme 11 step 4 name', 'script', NULL FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM `plugin_base_fields` WHERE `key`='front_t11_step_pay');
SET @id := (SELECT `id` FROM `plugin_base_fields` WHERE `key`='front_t11_step_pay' LIMIT 1);
INSERT INTO `plugin_base_multi_lang` (`foreign_id`, `model`, `locale`, `field`, `content`, `source`) SELECT @id, 'pjBaseField', l.`id`, 'title', 'Pay', 'script' FROM `plugin_base_locale` l WHERE NOT EXISTS (SELECT 1 FROM `plugin_base_multi_lang` m WHERE m.`foreign_id`=@id AND m.`model`='pjBaseField' AND m.`locale`=l.`id` AND m.`field`='title');

INSERT INTO `plugin_base_fields` (`key`, `type`, `label`, `source`, `modified`) SELECT 'front_t11_step_review', 'frontend', 'Label / Theme 11 step 5 name', 'script', NULL FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM `plugin_base_fields` WHERE `key`='front_t11_step_review');
SET @id := (SELECT `id` FROM `plugin_base_fields` WHERE `key`='front_t11_step_review' LIMIT 1);
INSERT INTO `plugin_base_multi_lang` (`foreign_id`, `model`, `locale`, `field`, `content`, `source`) SELECT @id, 'pjBaseField', l.`id`, 'title', 'Review', 'script' FROM `plugin_base_locale` l WHERE NOT EXISTS (SELECT 1 FROM `plugin_base_multi_lang` m WHERE m.`foreign_id`=@id AND m.`model`='pjBaseField' AND m.`locale`=l.`id` AND m.`field`='title');

INSERT INTO `plugin_base_fields` (`key`, `type`, `label`, `source`, `modified`) SELECT 'front_t11_step_done', 'frontend', 'Label / Theme 11 step 6 name', 'script', NULL FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM `plugin_base_fields` WHERE `key`='front_t11_step_done');
SET @id := (SELECT `id` FROM `plugin_base_fields` WHERE `key`='front_t11_step_done' LIMIT 1);
INSERT INTO `plugin_base_multi_lang` (`foreign_id`, `model`, `locale`, `field`, `content`, `source`) SELECT @id, 'pjBaseField', l.`id`, 'title', 'Done', 'script' FROM `plugin_base_locale` l WHERE NOT EXISTS (SELECT 1 FROM `plugin_base_multi_lang` m WHERE m.`foreign_id`=@id AND m.`model`='pjBaseField' AND m.`locale`=l.`id` AND m.`field`='title');

INSERT INTO `plugin_base_fields` (`key`, `type`, `label`, `source`, `modified`) SELECT 'front_t11_receipt', 'frontend', 'Label / Theme 11 receipt title', 'script', NULL FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM `plugin_base_fields` WHERE `key`='front_t11_receipt');
SET @id := (SELECT `id` FROM `plugin_base_fields` WHERE `key`='front_t11_receipt' LIMIT 1);
INSERT INTO `plugin_base_multi_lang` (`foreign_id`, `model`, `locale`, `field`, `content`, `source`) SELECT @id, 'pjBaseField', l.`id`, 'title', 'Your receipt', 'script' FROM `plugin_base_locale` l WHERE NOT EXISTS (SELECT 1 FROM `plugin_base_multi_lang` m WHERE m.`foreign_id`=@id AND m.`model`='pjBaseField' AND m.`locale`=l.`id` AND m.`field`='title');

INSERT INTO `plugin_base_fields` (`key`, `type`, `label`, `source`, `modified`) SELECT 'front_t11_space_stub', 'frontend', 'Label / Theme 11 ticket stub caption', 'script', NULL FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM `plugin_base_fields` WHERE `key`='front_t11_space_stub');
SET @id := (SELECT `id` FROM `plugin_base_fields` WHERE `key`='front_t11_space_stub' LIMIT 1);
INSERT INTO `plugin_base_multi_lang` (`foreign_id`, `model`, `locale`, `field`, `content`, `source`) SELECT @id, 'pjBaseField', l.`id`, 'title', 'Space', 'script' FROM `plugin_base_locale` l WHERE NOT EXISTS (SELECT 1 FROM `plugin_base_multi_lang` m WHERE m.`foreign_id`=@id AND m.`model`='pjBaseField' AND m.`locale`=l.`id` AND m.`field`='title');

INSERT INTO `plugin_base_fields` (`key`, `type`, `label`, `source`, `modified`) SELECT 'front_t11_duration_day', 'frontend', 'Label / Theme 11 duration (1 day)', 'script', NULL FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM `plugin_base_fields` WHERE `key`='front_t11_duration_day');
SET @id := (SELECT `id` FROM `plugin_base_fields` WHERE `key`='front_t11_duration_day' LIMIT 1);
INSERT INTO `plugin_base_multi_lang` (`foreign_id`, `model`, `locale`, `field`, `content`, `source`) SELECT @id, 'pjBaseField', l.`id`, 'title', '%s day', 'script' FROM `plugin_base_locale` l WHERE NOT EXISTS (SELECT 1 FROM `plugin_base_multi_lang` m WHERE m.`foreign_id`=@id AND m.`model`='pjBaseField' AND m.`locale`=l.`id` AND m.`field`='title');

INSERT INTO `plugin_base_fields` (`key`, `type`, `label`, `source`, `modified`) SELECT 'front_t11_duration_days', 'frontend', 'Label / Theme 11 duration (days)', 'script', NULL FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM `plugin_base_fields` WHERE `key`='front_t11_duration_days');
SET @id := (SELECT `id` FROM `plugin_base_fields` WHERE `key`='front_t11_duration_days' LIMIT 1);
INSERT INTO `plugin_base_multi_lang` (`foreign_id`, `model`, `locale`, `field`, `content`, `source`) SELECT @id, 'pjBaseField', l.`id`, 'title', '%s days', 'script' FROM `plugin_base_locale` l WHERE NOT EXISTS (SELECT 1 FROM `plugin_base_multi_lang` m WHERE m.`foreign_id`=@id AND m.`model`='pjBaseField' AND m.`locale`=l.`id` AND m.`field`='title');

INSERT INTO `plugin_base_fields` (`key`, `type`, `label`, `source`, `modified`) SELECT 'front_t11_duration_hour', 'frontend', 'Label / Theme 11 duration (1 hour)', 'script', NULL FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM `plugin_base_fields` WHERE `key`='front_t11_duration_hour');
SET @id := (SELECT `id` FROM `plugin_base_fields` WHERE `key`='front_t11_duration_hour' LIMIT 1);
INSERT INTO `plugin_base_multi_lang` (`foreign_id`, `model`, `locale`, `field`, `content`, `source`) SELECT @id, 'pjBaseField', l.`id`, 'title', '%s hour', 'script' FROM `plugin_base_locale` l WHERE NOT EXISTS (SELECT 1 FROM `plugin_base_multi_lang` m WHERE m.`foreign_id`=@id AND m.`model`='pjBaseField' AND m.`locale`=l.`id` AND m.`field`='title');

INSERT INTO `plugin_base_fields` (`key`, `type`, `label`, `source`, `modified`) SELECT 'front_t11_duration_hours', 'frontend', 'Label / Theme 11 duration (hours)', 'script', NULL FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM `plugin_base_fields` WHERE `key`='front_t11_duration_hours');
SET @id := (SELECT `id` FROM `plugin_base_fields` WHERE `key`='front_t11_duration_hours' LIMIT 1);
INSERT INTO `plugin_base_multi_lang` (`foreign_id`, `model`, `locale`, `field`, `content`, `source`) SELECT @id, 'pjBaseField', l.`id`, 'title', '%s hours', 'script' FROM `plugin_base_locale` l WHERE NOT EXISTS (SELECT 1 FROM `plugin_base_multi_lang` m WHERE m.`foreign_id`=@id AND m.`model`='pjBaseField' AND m.`locale`=l.`id` AND m.`field`='title');

INSERT INTO `plugin_base_fields` (`key`, `type`, `label`, `source`, `modified`) SELECT 'front_promo_code_empty', 'frontend', 'Label / Promo code left empty', 'script', NULL FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM `plugin_base_fields` WHERE `key`='front_promo_code_empty');
SET @id := (SELECT `id` FROM `plugin_base_fields` WHERE `key`='front_promo_code_empty' LIMIT 1);
INSERT INTO `plugin_base_multi_lang` (`foreign_id`, `model`, `locale`, `field`, `content`, `source`) SELECT @id, 'pjBaseField', l.`id`, 'title', 'Please enter a promo code.', 'script' FROM `plugin_base_locale` l WHERE NOT EXISTS (SELECT 1 FROM `plugin_base_multi_lang` m WHERE m.`foreign_id`=@id AND m.`model`='pjBaseField' AND m.`locale`=l.`id` AND m.`field`='title');

INSERT INTO `plugin_base_fields` (`key`, `type`, `label`, `source`, `modified`) SELECT 'lblTheme11Design', 'backend', 'Label / Theme 11 – Customize design', 'script', NULL FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM `plugin_base_fields` WHERE `key`='lblTheme11Design');
SET @id := (SELECT `id` FROM `plugin_base_fields` WHERE `key`='lblTheme11Design' LIMIT 1);
INSERT INTO `plugin_base_multi_lang` (`foreign_id`, `model`, `locale`, `field`, `content`, `source`) SELECT @id, 'pjBaseField', l.`id`, 'title', 'Theme 11 – Customize design', 'script' FROM `plugin_base_locale` l WHERE NOT EXISTS (SELECT 1 FROM `plugin_base_multi_lang` m WHERE m.`foreign_id`=@id AND m.`model`='pjBaseField' AND m.`locale`=l.`id` AND m.`field`='title');

INSERT INTO `plugin_base_fields` (`key`, `type`, `label`, `source`, `modified`) SELECT 'lblTheme11DesignDesc', 'backend', 'Label / Pick a colour palette or choose your own colours, font and corner style. The changes apply to the booking widget while Theme 11 is in use.', 'script', NULL FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM `plugin_base_fields` WHERE `key`='lblTheme11DesignDesc');
SET @id := (SELECT `id` FROM `plugin_base_fields` WHERE `key`='lblTheme11DesignDesc' LIMIT 1);
INSERT INTO `plugin_base_multi_lang` (`foreign_id`, `model`, `locale`, `field`, `content`, `source`) SELECT @id, 'pjBaseField', l.`id`, 'title', 'Pick a colour palette or choose your own colours, font and corner style. The changes apply to the booking widget while Theme 11 is in use.', 'script' FROM `plugin_base_locale` l WHERE NOT EXISTS (SELECT 1 FROM `plugin_base_multi_lang` m WHERE m.`foreign_id`=@id AND m.`model`='pjBaseField' AND m.`locale`=l.`id` AND m.`field`='title');

INSERT INTO `plugin_base_fields` (`key`, `type`, `label`, `source`, `modified`) SELECT 'lblTheme11Palette', 'backend', 'Label / Colour palette', 'script', NULL FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM `plugin_base_fields` WHERE `key`='lblTheme11Palette');
SET @id := (SELECT `id` FROM `plugin_base_fields` WHERE `key`='lblTheme11Palette' LIMIT 1);
INSERT INTO `plugin_base_multi_lang` (`foreign_id`, `model`, `locale`, `field`, `content`, `source`) SELECT @id, 'pjBaseField', l.`id`, 'title', 'Colour palette', 'script' FROM `plugin_base_locale` l WHERE NOT EXISTS (SELECT 1 FROM `plugin_base_multi_lang` m WHERE m.`foreign_id`=@id AND m.`model`='pjBaseField' AND m.`locale`=l.`id` AND m.`field`='title');

INSERT INTO `plugin_base_fields` (`key`, `type`, `label`, `source`, `modified`) SELECT 'lblTheme11Colors', 'backend', 'Label / Colours', 'script', NULL FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM `plugin_base_fields` WHERE `key`='lblTheme11Colors');
SET @id := (SELECT `id` FROM `plugin_base_fields` WHERE `key`='lblTheme11Colors' LIMIT 1);
INSERT INTO `plugin_base_multi_lang` (`foreign_id`, `model`, `locale`, `field`, `content`, `source`) SELECT @id, 'pjBaseField', l.`id`, 'title', 'Colours', 'script' FROM `plugin_base_locale` l WHERE NOT EXISTS (SELECT 1 FROM `plugin_base_multi_lang` m WHERE m.`foreign_id`=@id AND m.`model`='pjBaseField' AND m.`locale`=l.`id` AND m.`field`='title');

INSERT INTO `plugin_base_fields` (`key`, `type`, `label`, `source`, `modified`) SELECT 'lblTheme11Font', 'backend', 'Label / Font', 'script', NULL FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM `plugin_base_fields` WHERE `key`='lblTheme11Font');
SET @id := (SELECT `id` FROM `plugin_base_fields` WHERE `key`='lblTheme11Font' LIMIT 1);
INSERT INTO `plugin_base_multi_lang` (`foreign_id`, `model`, `locale`, `field`, `content`, `source`) SELECT @id, 'pjBaseField', l.`id`, 'title', 'Font', 'script' FROM `plugin_base_locale` l WHERE NOT EXISTS (SELECT 1 FROM `plugin_base_multi_lang` m WHERE m.`foreign_id`=@id AND m.`model`='pjBaseField' AND m.`locale`=l.`id` AND m.`field`='title');

INSERT INTO `plugin_base_fields` (`key`, `type`, `label`, `source`, `modified`) SELECT 'lblTheme11Shape', 'backend', 'Label / Corner style', 'script', NULL FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM `plugin_base_fields` WHERE `key`='lblTheme11Shape');
SET @id := (SELECT `id` FROM `plugin_base_fields` WHERE `key`='lblTheme11Shape' LIMIT 1);
INSERT INTO `plugin_base_multi_lang` (`foreign_id`, `model`, `locale`, `field`, `content`, `source`) SELECT @id, 'pjBaseField', l.`id`, 'title', 'Corner style', 'script' FROM `plugin_base_locale` l WHERE NOT EXISTS (SELECT 1 FROM `plugin_base_multi_lang` m WHERE m.`foreign_id`=@id AND m.`model`='pjBaseField' AND m.`locale`=l.`id` AND m.`field`='title');

INSERT INTO `plugin_base_fields` (`key`, `type`, `label`, `source`, `modified`) SELECT 'lblTheme11Shape_sharp', 'backend', 'Label / Sharp', 'script', NULL FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM `plugin_base_fields` WHERE `key`='lblTheme11Shape_sharp');
SET @id := (SELECT `id` FROM `plugin_base_fields` WHERE `key`='lblTheme11Shape_sharp' LIMIT 1);
INSERT INTO `plugin_base_multi_lang` (`foreign_id`, `model`, `locale`, `field`, `content`, `source`) SELECT @id, 'pjBaseField', l.`id`, 'title', 'Sharp', 'script' FROM `plugin_base_locale` l WHERE NOT EXISTS (SELECT 1 FROM `plugin_base_multi_lang` m WHERE m.`foreign_id`=@id AND m.`model`='pjBaseField' AND m.`locale`=l.`id` AND m.`field`='title');

INSERT INTO `plugin_base_fields` (`key`, `type`, `label`, `source`, `modified`) SELECT 'lblTheme11Shape_soft', 'backend', 'Label / Soft', 'script', NULL FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM `plugin_base_fields` WHERE `key`='lblTheme11Shape_soft');
SET @id := (SELECT `id` FROM `plugin_base_fields` WHERE `key`='lblTheme11Shape_soft' LIMIT 1);
INSERT INTO `plugin_base_multi_lang` (`foreign_id`, `model`, `locale`, `field`, `content`, `source`) SELECT @id, 'pjBaseField', l.`id`, 'title', 'Soft', 'script' FROM `plugin_base_locale` l WHERE NOT EXISTS (SELECT 1 FROM `plugin_base_multi_lang` m WHERE m.`foreign_id`=@id AND m.`model`='pjBaseField' AND m.`locale`=l.`id` AND m.`field`='title');

INSERT INTO `plugin_base_fields` (`key`, `type`, `label`, `source`, `modified`) SELECT 'lblTheme11Shape_round', 'backend', 'Label / Round', 'script', NULL FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM `plugin_base_fields` WHERE `key`='lblTheme11Shape_round');
SET @id := (SELECT `id` FROM `plugin_base_fields` WHERE `key`='lblTheme11Shape_round' LIMIT 1);
INSERT INTO `plugin_base_multi_lang` (`foreign_id`, `model`, `locale`, `field`, `content`, `source`) SELECT @id, 'pjBaseField', l.`id`, 'title', 'Round', 'script' FROM `plugin_base_locale` l WHERE NOT EXISTS (SELECT 1 FROM `plugin_base_multi_lang` m WHERE m.`foreign_id`=@id AND m.`model`='pjBaseField' AND m.`locale`=l.`id` AND m.`field`='title');

INSERT INTO `plugin_base_fields` (`key`, `type`, `label`, `source`, `modified`) SELECT 'lblTheme11Border', 'backend', 'Label / Border width', 'script', NULL FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM `plugin_base_fields` WHERE `key`='lblTheme11Border');
SET @id := (SELECT `id` FROM `plugin_base_fields` WHERE `key`='lblTheme11Border' LIMIT 1);
INSERT INTO `plugin_base_multi_lang` (`foreign_id`, `model`, `locale`, `field`, `content`, `source`) SELECT @id, 'pjBaseField', l.`id`, 'title', 'Border width', 'script' FROM `plugin_base_locale` l WHERE NOT EXISTS (SELECT 1 FROM `plugin_base_multi_lang` m WHERE m.`foreign_id`=@id AND m.`model`='pjBaseField' AND m.`locale`=l.`id` AND m.`field`='title');

INSERT INTO `plugin_base_fields` (`key`, `type`, `label`, `source`, `modified`) SELECT 'lblTheme11Bw_0', 'backend', 'Label / None', 'script', NULL FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM `plugin_base_fields` WHERE `key`='lblTheme11Bw_0');
SET @id := (SELECT `id` FROM `plugin_base_fields` WHERE `key`='lblTheme11Bw_0' LIMIT 1);
INSERT INTO `plugin_base_multi_lang` (`foreign_id`, `model`, `locale`, `field`, `content`, `source`) SELECT @id, 'pjBaseField', l.`id`, 'title', 'None', 'script' FROM `plugin_base_locale` l WHERE NOT EXISTS (SELECT 1 FROM `plugin_base_multi_lang` m WHERE m.`foreign_id`=@id AND m.`model`='pjBaseField' AND m.`locale`=l.`id` AND m.`field`='title');

INSERT INTO `plugin_base_fields` (`key`, `type`, `label`, `source`, `modified`) SELECT 'lblTheme11Bw_1', 'backend', 'Label / Thin', 'script', NULL FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM `plugin_base_fields` WHERE `key`='lblTheme11Bw_1');
SET @id := (SELECT `id` FROM `plugin_base_fields` WHERE `key`='lblTheme11Bw_1' LIMIT 1);
INSERT INTO `plugin_base_multi_lang` (`foreign_id`, `model`, `locale`, `field`, `content`, `source`) SELECT @id, 'pjBaseField', l.`id`, 'title', 'Thin', 'script' FROM `plugin_base_locale` l WHERE NOT EXISTS (SELECT 1 FROM `plugin_base_multi_lang` m WHERE m.`foreign_id`=@id AND m.`model`='pjBaseField' AND m.`locale`=l.`id` AND m.`field`='title');

INSERT INTO `plugin_base_fields` (`key`, `type`, `label`, `source`, `modified`) SELECT 'lblTheme11Bw_2', 'backend', 'Label / Medium', 'script', NULL FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM `plugin_base_fields` WHERE `key`='lblTheme11Bw_2');
SET @id := (SELECT `id` FROM `plugin_base_fields` WHERE `key`='lblTheme11Bw_2' LIMIT 1);
INSERT INTO `plugin_base_multi_lang` (`foreign_id`, `model`, `locale`, `field`, `content`, `source`) SELECT @id, 'pjBaseField', l.`id`, 'title', 'Medium', 'script' FROM `plugin_base_locale` l WHERE NOT EXISTS (SELECT 1 FROM `plugin_base_multi_lang` m WHERE m.`foreign_id`=@id AND m.`model`='pjBaseField' AND m.`locale`=l.`id` AND m.`field`='title');

INSERT INTO `plugin_base_fields` (`key`, `type`, `label`, `source`, `modified`) SELECT 'lblTheme11Save', 'backend', 'Label / Save design', 'script', NULL FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM `plugin_base_fields` WHERE `key`='lblTheme11Save');
SET @id := (SELECT `id` FROM `plugin_base_fields` WHERE `key`='lblTheme11Save' LIMIT 1);
INSERT INTO `plugin_base_multi_lang` (`foreign_id`, `model`, `locale`, `field`, `content`, `source`) SELECT @id, 'pjBaseField', l.`id`, 'title', 'Save design', 'script' FROM `plugin_base_locale` l WHERE NOT EXISTS (SELECT 1 FROM `plugin_base_multi_lang` m WHERE m.`foreign_id`=@id AND m.`model`='pjBaseField' AND m.`locale`=l.`id` AND m.`field`='title');

INSERT INTO `plugin_base_fields` (`key`, `type`, `label`, `source`, `modified`) SELECT 'lblTheme11Reset', 'backend', 'Label / Reset to default', 'script', NULL FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM `plugin_base_fields` WHERE `key`='lblTheme11Reset');
SET @id := (SELECT `id` FROM `plugin_base_fields` WHERE `key`='lblTheme11Reset' LIMIT 1);
INSERT INTO `plugin_base_multi_lang` (`foreign_id`, `model`, `locale`, `field`, `content`, `source`) SELECT @id, 'pjBaseField', l.`id`, 'title', 'Reset to default', 'script' FROM `plugin_base_locale` l WHERE NOT EXISTS (SELECT 1 FROM `plugin_base_multi_lang` m WHERE m.`foreign_id`=@id AND m.`model`='pjBaseField' AND m.`locale`=l.`id` AND m.`field`='title');

INSERT INTO `plugin_base_fields` (`key`, `type`, `label`, `source`, `modified`) SELECT 'lblTheme11Saved', 'backend', 'Label / Design saved.', 'script', NULL FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM `plugin_base_fields` WHERE `key`='lblTheme11Saved');
SET @id := (SELECT `id` FROM `plugin_base_fields` WHERE `key`='lblTheme11Saved' LIMIT 1);
INSERT INTO `plugin_base_multi_lang` (`foreign_id`, `model`, `locale`, `field`, `content`, `source`) SELECT @id, 'pjBaseField', l.`id`, 'title', 'Design saved.', 'script' FROM `plugin_base_locale` l WHERE NOT EXISTS (SELECT 1 FROM `plugin_base_multi_lang` m WHERE m.`foreign_id`=@id AND m.`model`='pjBaseField' AND m.`locale`=l.`id` AND m.`field`='title');

INSERT INTO `plugin_base_fields` (`key`, `type`, `label`, `source`, `modified`) SELECT 'lblTheme11Pal_royal', 'backend', 'Label / Royal', 'script', NULL FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM `plugin_base_fields` WHERE `key`='lblTheme11Pal_royal');
SET @id := (SELECT `id` FROM `plugin_base_fields` WHERE `key`='lblTheme11Pal_royal' LIMIT 1);
INSERT INTO `plugin_base_multi_lang` (`foreign_id`, `model`, `locale`, `field`, `content`, `source`) SELECT @id, 'pjBaseField', l.`id`, 'title', 'Royal', 'script' FROM `plugin_base_locale` l WHERE NOT EXISTS (SELECT 1 FROM `plugin_base_multi_lang` m WHERE m.`foreign_id`=@id AND m.`model`='pjBaseField' AND m.`locale`=l.`id` AND m.`field`='title');

INSERT INTO `plugin_base_fields` (`key`, `type`, `label`, `source`, `modified`) SELECT 'lblTheme11Pal_coral', 'backend', 'Label / Sunset Coral', 'script', NULL FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM `plugin_base_fields` WHERE `key`='lblTheme11Pal_coral');
SET @id := (SELECT `id` FROM `plugin_base_fields` WHERE `key`='lblTheme11Pal_coral' LIMIT 1);
INSERT INTO `plugin_base_multi_lang` (`foreign_id`, `model`, `locale`, `field`, `content`, `source`) SELECT @id, 'pjBaseField', l.`id`, 'title', 'Sunset Coral', 'script' FROM `plugin_base_locale` l WHERE NOT EXISTS (SELECT 1 FROM `plugin_base_multi_lang` m WHERE m.`foreign_id`=@id AND m.`model`='pjBaseField' AND m.`locale`=l.`id` AND m.`field`='title');

INSERT INTO `plugin_base_fields` (`key`, `type`, `label`, `source`, `modified`) SELECT 'lblTheme11Pal_ocean', 'backend', 'Label / Ocean', 'script', NULL FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM `plugin_base_fields` WHERE `key`='lblTheme11Pal_ocean');
SET @id := (SELECT `id` FROM `plugin_base_fields` WHERE `key`='lblTheme11Pal_ocean' LIMIT 1);
INSERT INTO `plugin_base_multi_lang` (`foreign_id`, `model`, `locale`, `field`, `content`, `source`) SELECT @id, 'pjBaseField', l.`id`, 'title', 'Ocean', 'script' FROM `plugin_base_locale` l WHERE NOT EXISTS (SELECT 1 FROM `plugin_base_multi_lang` m WHERE m.`foreign_id`=@id AND m.`model`='pjBaseField' AND m.`locale`=l.`id` AND m.`field`='title');

INSERT INTO `plugin_base_fields` (`key`, `type`, `label`, `source`, `modified`) SELECT 'lblTheme11Pal_gold', 'backend', 'Label / Midnight Gold', 'script', NULL FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM `plugin_base_fields` WHERE `key`='lblTheme11Pal_gold');
SET @id := (SELECT `id` FROM `plugin_base_fields` WHERE `key`='lblTheme11Pal_gold' LIMIT 1);
INSERT INTO `plugin_base_multi_lang` (`foreign_id`, `model`, `locale`, `field`, `content`, `source`) SELECT @id, 'pjBaseField', l.`id`, 'title', 'Midnight Gold', 'script' FROM `plugin_base_locale` l WHERE NOT EXISTS (SELECT 1 FROM `plugin_base_multi_lang` m WHERE m.`foreign_id`=@id AND m.`model`='pjBaseField' AND m.`locale`=l.`id` AND m.`field`='title');

INSERT INTO `plugin_base_fields` (`key`, `type`, `label`, `source`, `modified`) SELECT 'lblTheme11Pal_forest', 'backend', 'Label / Forest', 'script', NULL FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM `plugin_base_fields` WHERE `key`='lblTheme11Pal_forest');
SET @id := (SELECT `id` FROM `plugin_base_fields` WHERE `key`='lblTheme11Pal_forest' LIMIT 1);
INSERT INTO `plugin_base_multi_lang` (`foreign_id`, `model`, `locale`, `field`, `content`, `source`) SELECT @id, 'pjBaseField', l.`id`, 'title', 'Forest', 'script' FROM `plugin_base_locale` l WHERE NOT EXISTS (SELECT 1 FROM `plugin_base_multi_lang` m WHERE m.`foreign_id`=@id AND m.`model`='pjBaseField' AND m.`locale`=l.`id` AND m.`field`='title');

INSERT INTO `plugin_base_fields` (`key`, `type`, `label`, `source`, `modified`) SELECT 'lblTheme11Pal_plum', 'backend', 'Label / Plum', 'script', NULL FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM `plugin_base_fields` WHERE `key`='lblTheme11Pal_plum');
SET @id := (SELECT `id` FROM `plugin_base_fields` WHERE `key`='lblTheme11Pal_plum' LIMIT 1);
INSERT INTO `plugin_base_multi_lang` (`foreign_id`, `model`, `locale`, `field`, `content`, `source`) SELECT @id, 'pjBaseField', l.`id`, 'title', 'Plum', 'script' FROM `plugin_base_locale` l WHERE NOT EXISTS (SELECT 1 FROM `plugin_base_multi_lang` m WHERE m.`foreign_id`=@id AND m.`model`='pjBaseField' AND m.`locale`=l.`id` AND m.`field`='title');

INSERT INTO `plugin_base_fields` (`key`, `type`, `label`, `source`, `modified`) SELECT 'lblTheme11Pal_slate', 'backend', 'Label / Slate', 'script', NULL FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM `plugin_base_fields` WHERE `key`='lblTheme11Pal_slate');
SET @id := (SELECT `id` FROM `plugin_base_fields` WHERE `key`='lblTheme11Pal_slate' LIMIT 1);
INSERT INTO `plugin_base_multi_lang` (`foreign_id`, `model`, `locale`, `field`, `content`, `source`) SELECT @id, 'pjBaseField', l.`id`, 'title', 'Slate', 'script' FROM `plugin_base_locale` l WHERE NOT EXISTS (SELECT 1 FROM `plugin_base_multi_lang` m WHERE m.`foreign_id`=@id AND m.`model`='pjBaseField' AND m.`locale`=l.`id` AND m.`field`='title');

INSERT INTO `plugin_base_fields` (`key`, `type`, `label`, `source`, `modified`) SELECT 'lblTheme11Pal_rose', 'backend', 'Label / Rose', 'script', NULL FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM `plugin_base_fields` WHERE `key`='lblTheme11Pal_rose');
SET @id := (SELECT `id` FROM `plugin_base_fields` WHERE `key`='lblTheme11Pal_rose' LIMIT 1);
INSERT INTO `plugin_base_multi_lang` (`foreign_id`, `model`, `locale`, `field`, `content`, `source`) SELECT @id, 'pjBaseField', l.`id`, 'title', 'Rose', 'script' FROM `plugin_base_locale` l WHERE NOT EXISTS (SELECT 1 FROM `plugin_base_multi_lang` m WHERE m.`foreign_id`=@id AND m.`model`='pjBaseField' AND m.`locale`=l.`id` AND m.`field`='title');

INSERT INTO `plugin_base_fields` (`key`, `type`, `label`, `source`, `modified`) SELECT 'lblTheme11Pal_amber', 'backend', 'Label / Amber', 'script', NULL FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM `plugin_base_fields` WHERE `key`='lblTheme11Pal_amber');
SET @id := (SELECT `id` FROM `plugin_base_fields` WHERE `key`='lblTheme11Pal_amber' LIMIT 1);
INSERT INTO `plugin_base_multi_lang` (`foreign_id`, `model`, `locale`, `field`, `content`, `source`) SELECT @id, 'pjBaseField', l.`id`, 'title', 'Amber', 'script' FROM `plugin_base_locale` l WHERE NOT EXISTS (SELECT 1 FROM `plugin_base_multi_lang` m WHERE m.`foreign_id`=@id AND m.`model`='pjBaseField' AND m.`locale`=l.`id` AND m.`field`='title');

INSERT INTO `plugin_base_fields` (`key`, `type`, `label`, `source`, `modified`) SELECT 'lblTheme11C_accent', 'backend', 'Label / Primary / buttons', 'script', NULL FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM `plugin_base_fields` WHERE `key`='lblTheme11C_accent');
SET @id := (SELECT `id` FROM `plugin_base_fields` WHERE `key`='lblTheme11C_accent' LIMIT 1);
INSERT INTO `plugin_base_multi_lang` (`foreign_id`, `model`, `locale`, `field`, `content`, `source`) SELECT @id, 'pjBaseField', l.`id`, 'title', 'Primary / buttons', 'script' FROM `plugin_base_locale` l WHERE NOT EXISTS (SELECT 1 FROM `plugin_base_multi_lang` m WHERE m.`foreign_id`=@id AND m.`model`='pjBaseField' AND m.`locale`=l.`id` AND m.`field`='title');

INSERT INTO `plugin_base_fields` (`key`, `type`, `label`, `source`, `modified`) SELECT 'lblTheme11C_accent_dark', 'backend', 'Label / Button hover', 'script', NULL FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM `plugin_base_fields` WHERE `key`='lblTheme11C_accent_dark');
SET @id := (SELECT `id` FROM `plugin_base_fields` WHERE `key`='lblTheme11C_accent_dark' LIMIT 1);
INSERT INTO `plugin_base_multi_lang` (`foreign_id`, `model`, `locale`, `field`, `content`, `source`) SELECT @id, 'pjBaseField', l.`id`, 'title', 'Button hover', 'script' FROM `plugin_base_locale` l WHERE NOT EXISTS (SELECT 1 FROM `plugin_base_multi_lang` m WHERE m.`foreign_id`=@id AND m.`model`='pjBaseField' AND m.`locale`=l.`id` AND m.`field`='title');

INSERT INTO `plugin_base_fields` (`key`, `type`, `label`, `source`, `modified`) SELECT 'lblTheme11C_on_accent', 'backend', 'Label / Button text', 'script', NULL FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM `plugin_base_fields` WHERE `key`='lblTheme11C_on_accent');
SET @id := (SELECT `id` FROM `plugin_base_fields` WHERE `key`='lblTheme11C_on_accent' LIMIT 1);
INSERT INTO `plugin_base_multi_lang` (`foreign_id`, `model`, `locale`, `field`, `content`, `source`) SELECT @id, 'pjBaseField', l.`id`, 'title', 'Button text', 'script' FROM `plugin_base_locale` l WHERE NOT EXISTS (SELECT 1 FROM `plugin_base_multi_lang` m WHERE m.`foreign_id`=@id AND m.`model`='pjBaseField' AND m.`locale`=l.`id` AND m.`field`='title');

INSERT INTO `plugin_base_fields` (`key`, `type`, `label`, `source`, `modified`) SELECT 'lblTheme11C_back', 'backend', 'Label / Back button', 'script', NULL FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM `plugin_base_fields` WHERE `key`='lblTheme11C_back');
SET @id := (SELECT `id` FROM `plugin_base_fields` WHERE `key`='lblTheme11C_back' LIMIT 1);
INSERT INTO `plugin_base_multi_lang` (`foreign_id`, `model`, `locale`, `field`, `content`, `source`) SELECT @id, 'pjBaseField', l.`id`, 'title', 'Back button', 'script' FROM `plugin_base_locale` l WHERE NOT EXISTS (SELECT 1 FROM `plugin_base_multi_lang` m WHERE m.`foreign_id`=@id AND m.`model`='pjBaseField' AND m.`locale`=l.`id` AND m.`field`='title');

INSERT INTO `plugin_base_fields` (`key`, `type`, `label`, `source`, `modified`) SELECT 'lblTheme11C_page', 'backend', 'Label / Page background', 'script', NULL FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM `plugin_base_fields` WHERE `key`='lblTheme11C_page');
SET @id := (SELECT `id` FROM `plugin_base_fields` WHERE `key`='lblTheme11C_page' LIMIT 1);
INSERT INTO `plugin_base_multi_lang` (`foreign_id`, `model`, `locale`, `field`, `content`, `source`) SELECT @id, 'pjBaseField', l.`id`, 'title', 'Page background', 'script' FROM `plugin_base_locale` l WHERE NOT EXISTS (SELECT 1 FROM `plugin_base_multi_lang` m WHERE m.`foreign_id`=@id AND m.`model`='pjBaseField' AND m.`locale`=l.`id` AND m.`field`='title');

INSERT INTO `plugin_base_fields` (`key`, `type`, `label`, `source`, `modified`) SELECT 'lblTheme11C_card', 'backend', 'Label / Card background', 'script', NULL FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM `plugin_base_fields` WHERE `key`='lblTheme11C_card');
SET @id := (SELECT `id` FROM `plugin_base_fields` WHERE `key`='lblTheme11C_card' LIMIT 1);
INSERT INTO `plugin_base_multi_lang` (`foreign_id`, `model`, `locale`, `field`, `content`, `source`) SELECT @id, 'pjBaseField', l.`id`, 'title', 'Card background', 'script' FROM `plugin_base_locale` l WHERE NOT EXISTS (SELECT 1 FROM `plugin_base_multi_lang` m WHERE m.`foreign_id`=@id AND m.`model`='pjBaseField' AND m.`locale`=l.`id` AND m.`field`='title');

INSERT INTO `plugin_base_fields` (`key`, `type`, `label`, `source`, `modified`) SELECT 'lblTheme11C_input', 'backend', 'Label / Field background', 'script', NULL FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM `plugin_base_fields` WHERE `key`='lblTheme11C_input');
SET @id := (SELECT `id` FROM `plugin_base_fields` WHERE `key`='lblTheme11C_input' LIMIT 1);
INSERT INTO `plugin_base_multi_lang` (`foreign_id`, `model`, `locale`, `field`, `content`, `source`) SELECT @id, 'pjBaseField', l.`id`, 'title', 'Field background', 'script' FROM `plugin_base_locale` l WHERE NOT EXISTS (SELECT 1 FROM `plugin_base_multi_lang` m WHERE m.`foreign_id`=@id AND m.`model`='pjBaseField' AND m.`locale`=l.`id` AND m.`field`='title');

INSERT INTO `plugin_base_fields` (`key`, `type`, `label`, `source`, `modified`) SELECT 'lblTheme11C_soft', 'backend', 'Label / Tinted areas', 'script', NULL FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM `plugin_base_fields` WHERE `key`='lblTheme11C_soft');
SET @id := (SELECT `id` FROM `plugin_base_fields` WHERE `key`='lblTheme11C_soft' LIMIT 1);
INSERT INTO `plugin_base_multi_lang` (`foreign_id`, `model`, `locale`, `field`, `content`, `source`) SELECT @id, 'pjBaseField', l.`id`, 'title', 'Tinted areas', 'script' FROM `plugin_base_locale` l WHERE NOT EXISTS (SELECT 1 FROM `plugin_base_multi_lang` m WHERE m.`foreign_id`=@id AND m.`model`='pjBaseField' AND m.`locale`=l.`id` AND m.`field`='title');

INSERT INTO `plugin_base_fields` (`key`, `type`, `label`, `source`, `modified`) SELECT 'lblTheme11C_line', 'backend', 'Label / Borders', 'script', NULL FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM `plugin_base_fields` WHERE `key`='lblTheme11C_line');
SET @id := (SELECT `id` FROM `plugin_base_fields` WHERE `key`='lblTheme11C_line' LIMIT 1);
INSERT INTO `plugin_base_multi_lang` (`foreign_id`, `model`, `locale`, `field`, `content`, `source`) SELECT @id, 'pjBaseField', l.`id`, 'title', 'Borders', 'script' FROM `plugin_base_locale` l WHERE NOT EXISTS (SELECT 1 FROM `plugin_base_multi_lang` m WHERE m.`foreign_id`=@id AND m.`model`='pjBaseField' AND m.`locale`=l.`id` AND m.`field`='title');

INSERT INTO `plugin_base_fields` (`key`, `type`, `label`, `source`, `modified`) SELECT 'lblTheme11C_heading', 'backend', 'Label / Headings', 'script', NULL FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM `plugin_base_fields` WHERE `key`='lblTheme11C_heading');
SET @id := (SELECT `id` FROM `plugin_base_fields` WHERE `key`='lblTheme11C_heading' LIMIT 1);
INSERT INTO `plugin_base_multi_lang` (`foreign_id`, `model`, `locale`, `field`, `content`, `source`) SELECT @id, 'pjBaseField', l.`id`, 'title', 'Headings', 'script' FROM `plugin_base_locale` l WHERE NOT EXISTS (SELECT 1 FROM `plugin_base_multi_lang` m WHERE m.`foreign_id`=@id AND m.`model`='pjBaseField' AND m.`locale`=l.`id` AND m.`field`='title');

INSERT INTO `plugin_base_fields` (`key`, `type`, `label`, `source`, `modified`) SELECT 'lblTheme11C_body', 'backend', 'Label / Body text', 'script', NULL FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM `plugin_base_fields` WHERE `key`='lblTheme11C_body');
SET @id := (SELECT `id` FROM `plugin_base_fields` WHERE `key`='lblTheme11C_body' LIMIT 1);
INSERT INTO `plugin_base_multi_lang` (`foreign_id`, `model`, `locale`, `field`, `content`, `source`) SELECT @id, 'pjBaseField', l.`id`, 'title', 'Body text', 'script' FROM `plugin_base_locale` l WHERE NOT EXISTS (SELECT 1 FROM `plugin_base_multi_lang` m WHERE m.`foreign_id`=@id AND m.`model`='pjBaseField' AND m.`locale`=l.`id` AND m.`field`='title');

INSERT INTO `plugin_base_fields` (`key`, `type`, `label`, `source`, `modified`) SELECT 'lblTheme11C_paper', 'backend', 'Label / Receipt paper', 'script', NULL FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM `plugin_base_fields` WHERE `key`='lblTheme11C_paper');
SET @id := (SELECT `id` FROM `plugin_base_fields` WHERE `key`='lblTheme11C_paper' LIMIT 1);
INSERT INTO `plugin_base_multi_lang` (`foreign_id`, `model`, `locale`, `field`, `content`, `source`) SELECT @id, 'pjBaseField', l.`id`, 'title', 'Receipt paper', 'script' FROM `plugin_base_locale` l WHERE NOT EXISTS (SELECT 1 FROM `plugin_base_multi_lang` m WHERE m.`foreign_id`=@id AND m.`model`='pjBaseField' AND m.`locale`=l.`id` AND m.`field`='title');

INSERT INTO `plugin_base_fields` (`key`, `type`, `label`, `source`, `modified`) SELECT 'lblTheme11C_ink', 'backend', 'Label / Receipt text', 'script', NULL FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM `plugin_base_fields` WHERE `key`='lblTheme11C_ink');
SET @id := (SELECT `id` FROM `plugin_base_fields` WHERE `key`='lblTheme11C_ink' LIMIT 1);
INSERT INTO `plugin_base_multi_lang` (`foreign_id`, `model`, `locale`, `field`, `content`, `source`) SELECT @id, 'pjBaseField', l.`id`, 'title', 'Receipt text', 'script' FROM `plugin_base_locale` l WHERE NOT EXISTS (SELECT 1 FROM `plugin_base_multi_lang` m WHERE m.`foreign_id`=@id AND m.`model`='pjBaseField' AND m.`locale`=l.`id` AND m.`field`='title');

INSERT INTO `plugin_base_fields` (`key`, `type`, `label`, `source`, `modified`) SELECT 'lblTheme11C_ok', 'backend', 'Label / Success / discount', 'script', NULL FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM `plugin_base_fields` WHERE `key`='lblTheme11C_ok');
SET @id := (SELECT `id` FROM `plugin_base_fields` WHERE `key`='lblTheme11C_ok' LIMIT 1);
INSERT INTO `plugin_base_multi_lang` (`foreign_id`, `model`, `locale`, `field`, `content`, `source`) SELECT @id, 'pjBaseField', l.`id`, 'title', 'Success / discount', 'script' FROM `plugin_base_locale` l WHERE NOT EXISTS (SELECT 1 FROM `plugin_base_multi_lang` m WHERE m.`foreign_id`=@id AND m.`model`='pjBaseField' AND m.`locale`=l.`id` AND m.`field`='title');
