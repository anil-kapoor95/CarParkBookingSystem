START TRANSACTION;
-- Theme 11 duration badge when Price based on = Night. Idempotent. Every existing language gets the label; a language added later is filled by the script itself.
INSERT INTO `plugin_base_fields` (`key`, `type`, `label`, `source`, `modified`) SELECT 'front_t11_duration_night', 'frontend', 'Label / Theme 11 duration (1 night)', 'script', NULL FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM `plugin_base_fields` WHERE `key`='front_t11_duration_night');
SET @id := (SELECT `id` FROM `plugin_base_fields` WHERE `key`='front_t11_duration_night' LIMIT 1);
INSERT INTO `plugin_base_multi_lang` (`foreign_id`, `model`, `locale`, `field`, `content`, `source`) SELECT @id, 'pjBaseField', l.`id`, 'title', '%s night', 'script' FROM `plugin_base_locale` l WHERE NOT EXISTS (SELECT 1 FROM `plugin_base_multi_lang` m WHERE m.`foreign_id`=@id AND m.`model`='pjBaseField' AND m.`locale`=l.`id` AND m.`field`='title');

INSERT INTO `plugin_base_fields` (`key`, `type`, `label`, `source`, `modified`) SELECT 'front_t11_duration_nights', 'frontend', 'Label / Theme 11 duration (nights)', 'script', NULL FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM `plugin_base_fields` WHERE `key`='front_t11_duration_nights');
SET @id := (SELECT `id` FROM `plugin_base_fields` WHERE `key`='front_t11_duration_nights' LIMIT 1);
INSERT INTO `plugin_base_multi_lang` (`foreign_id`, `model`, `locale`, `field`, `content`, `source`) SELECT @id, 'pjBaseField', l.`id`, 'title', '%s nights', 'script' FROM `plugin_base_locale` l WHERE NOT EXISTS (SELECT 1 FROM `plugin_base_multi_lang` m WHERE m.`foreign_id`=@id AND m.`model`='pjBaseField' AND m.`locale`=l.`id` AND m.`field`='title');

UPDATE `plugin_base_options` SET `value` = MD5(CONCAT(NOW(), RAND())) WHERE `key` = 'o_fields_index';

COMMIT;
