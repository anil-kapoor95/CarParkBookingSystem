
INSERT INTO `plugin_base_fields` (`key`, `type`, `label`, `source`, `modified`) SELECT 'front_t11_quick_pick', 'frontend', 'Label / Theme 11 Quick pick', 'script', NULL FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM `plugin_base_fields` WHERE `key`='front_t11_quick_pick');
SET @id := (SELECT `id` FROM `plugin_base_fields` WHERE `key`='front_t11_quick_pick' LIMIT 1);
INSERT INTO `plugin_base_multi_lang` (`foreign_id`, `model`, `locale`, `field`, `content`, `source`) SELECT @id, 'pjBaseField', l.`id`, 'title', 'Quick pick', 'script' FROM `plugin_base_locale` l WHERE NOT EXISTS (SELECT 1 FROM `plugin_base_multi_lang` m WHERE m.`foreign_id`=@id AND m.`model`='pjBaseField' AND m.`locale`=l.`id` AND m.`field`='title');

INSERT INTO `plugin_base_fields` (`key`, `type`, `label`, `source`, `modified`) SELECT 'front_t11_pick_entry', 'frontend', 'Label / Theme 11 Choose your entry day', 'script', NULL FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM `plugin_base_fields` WHERE `key`='front_t11_pick_entry');
SET @id := (SELECT `id` FROM `plugin_base_fields` WHERE `key`='front_t11_pick_entry' LIMIT 1);
INSERT INTO `plugin_base_multi_lang` (`foreign_id`, `model`, `locale`, `field`, `content`, `source`) SELECT @id, 'pjBaseField', l.`id`, 'title', 'Choose your entry day', 'script' FROM `plugin_base_locale` l WHERE NOT EXISTS (SELECT 1 FROM `plugin_base_multi_lang` m WHERE m.`foreign_id`=@id AND m.`model`='pjBaseField' AND m.`locale`=l.`id` AND m.`field`='title');

INSERT INTO `plugin_base_fields` (`key`, `type`, `label`, `source`, `modified`) SELECT 'front_t11_pick_exit', 'frontend', 'Label / Theme 11 Now choose your exit day', 'script', NULL FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM `plugin_base_fields` WHERE `key`='front_t11_pick_exit');
SET @id := (SELECT `id` FROM `plugin_base_fields` WHERE `key`='front_t11_pick_exit' LIMIT 1);
INSERT INTO `plugin_base_multi_lang` (`foreign_id`, `model`, `locale`, `field`, `content`, `source`) SELECT @id, 'pjBaseField', l.`id`, 'title', 'Now choose your exit day', 'script' FROM `plugin_base_locale` l WHERE NOT EXISTS (SELECT 1 FROM `plugin_base_multi_lang` m WHERE m.`foreign_id`=@id AND m.`model`='pjBaseField' AND m.`locale`=l.`id` AND m.`field`='title');

INSERT INTO `plugin_base_fields` (`key`, `type`, `label`, `source`, `modified`) SELECT 'front_t11_exit_error', 'frontend', 'Label / Theme 11 Exit date and time error', 'script', NULL FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM `plugin_base_fields` WHERE `key`='front_t11_exit_error');
SET @id := (SELECT `id` FROM `plugin_base_fields` WHERE `key`='front_t11_exit_error' LIMIT 1);
INSERT INTO `plugin_base_multi_lang` (`foreign_id`, `model`, `locale`, `field`, `content`, `source`) SELECT @id, 'pjBaseField', l.`id`, 'title', 'The exit date and time must be later than the entry date and time.', 'script' FROM `plugin_base_locale` l WHERE NOT EXISTS (SELECT 1 FROM `plugin_base_multi_lang` m WHERE m.`foreign_id`=@id AND m.`model`='pjBaseField' AND m.`locale`=l.`id` AND m.`field`='title');

INSERT INTO `plugin_base_fields` (`key`, `type`, `label`, `source`, `modified`) SELECT 'front_t11_total_time', 'frontend', 'Label / Theme 11 Total parking time', 'script', NULL FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM `plugin_base_fields` WHERE `key`='front_t11_total_time');
SET @id := (SELECT `id` FROM `plugin_base_fields` WHERE `key`='front_t11_total_time' LIMIT 1);
INSERT INTO `plugin_base_multi_lang` (`foreign_id`, `model`, `locale`, `field`, `content`, `source`) SELECT @id, 'pjBaseField', l.`id`, 'title', 'Total parking time', 'script' FROM `plugin_base_locale` l WHERE NOT EXISTS (SELECT 1 FROM `plugin_base_multi_lang` m WHERE m.`foreign_id`=@id AND m.`model`='pjBaseField' AND m.`locale`=l.`id` AND m.`field`='title');

INSERT INTO `plugin_base_fields` (`key`, `type`, `label`, `source`, `modified`) SELECT 'front_t11_hint', 'frontend', 'Label / Theme 11 Hint under the date picker', 'script', NULL FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM `plugin_base_fields` WHERE `key`='front_t11_hint');
SET @id := (SELECT `id` FROM `plugin_base_fields` WHERE `key`='front_t11_hint' LIMIT 1);
INSERT INTO `plugin_base_multi_lang` (`foreign_id`, `model`, `locale`, `field`, `content`, `source`) SELECT @id, 'pjBaseField', l.`id`, 'title', 'Pick any entry and exit date and time to see the price for your stay.', 'script' FROM `plugin_base_locale` l WHERE NOT EXISTS (SELECT 1 FROM `plugin_base_multi_lang` m WHERE m.`foreign_id`=@id AND m.`model`='pjBaseField' AND m.`locale`=l.`id` AND m.`field`='title');

INSERT INTO `plugin_base_fields` (`key`, `type`, `label`, `source`, `modified`) SELECT 'front_t11_prev_month', 'frontend', 'Label / Theme 11 Previous month', 'script', NULL FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM `plugin_base_fields` WHERE `key`='front_t11_prev_month');
SET @id := (SELECT `id` FROM `plugin_base_fields` WHERE `key`='front_t11_prev_month' LIMIT 1);
INSERT INTO `plugin_base_multi_lang` (`foreign_id`, `model`, `locale`, `field`, `content`, `source`) SELECT @id, 'pjBaseField', l.`id`, 'title', 'Previous month', 'script' FROM `plugin_base_locale` l WHERE NOT EXISTS (SELECT 1 FROM `plugin_base_multi_lang` m WHERE m.`foreign_id`=@id AND m.`model`='pjBaseField' AND m.`locale`=l.`id` AND m.`field`='title');

INSERT INTO `plugin_base_fields` (`key`, `type`, `label`, `source`, `modified`) SELECT 'front_t11_next_month', 'frontend', 'Label / Theme 11 Next month', 'script', NULL FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM `plugin_base_fields` WHERE `key`='front_t11_next_month');
SET @id := (SELECT `id` FROM `plugin_base_fields` WHERE `key`='front_t11_next_month' LIMIT 1);
INSERT INTO `plugin_base_multi_lang` (`foreign_id`, `model`, `locale`, `field`, `content`, `source`) SELECT @id, 'pjBaseField', l.`id`, 'title', 'Next month', 'script' FROM `plugin_base_locale` l WHERE NOT EXISTS (SELECT 1 FROM `plugin_base_multi_lang` m WHERE m.`foreign_id`=@id AND m.`model`='pjBaseField' AND m.`locale`=l.`id` AND m.`field`='title');

