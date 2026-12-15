START TRANSACTION;
-- Admin menu button + time picker labels. Idempotent. Every existing language gets the label; a language added later is filled by the script itself.
INSERT INTO `plugin_base_fields` (`key`, `type`, `label`, `source`, `modified`) SELECT 'menu_request_customization', 'backend', 'Menu / Request customization', 'script', NULL FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM `plugin_base_fields` WHERE `key` = 'menu_request_customization');
INSERT INTO `plugin_base_fields` (`key`, `type`, `label`, `source`, `modified`) SELECT 'front_t11_hour_label', 'frontend', 'Label / Theme 11 Hour', 'script', NULL FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM `plugin_base_fields` WHERE `key` = 'front_t11_hour_label');
INSERT INTO `plugin_base_fields` (`key`, `type`, `label`, `source`, `modified`) SELECT 'front_t11_minute_label', 'frontend', 'Label / Theme 11 Minute', 'script', NULL FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM `plugin_base_fields` WHERE `key` = 'front_t11_minute_label');

INSERT INTO `plugin_base_multi_lang` (`foreign_id`, `model`, `locale`, `field`, `content`, `source`)
SELECT f.`id`, 'pjBaseField', l.`id`, 'title', x.`c`, 'script'
FROM `plugin_base_fields` f,
 (SELECT 'menu_request_customization' AS `k`, 'Request customization' AS `c`
  UNION ALL SELECT 'front_t11_hour_label' AS `k`, 'Hour' AS `c`
  UNION ALL SELECT 'front_t11_minute_label' AS `k`, 'Minute' AS `c`) x,
 (SELECT `id` FROM `plugin_base_locale`) l
WHERE x.`k` = f.`key`
AND NOT EXISTS (SELECT 1 FROM `plugin_base_multi_lang` m WHERE m.`foreign_id` = f.`id` AND m.`model` = 'pjBaseField' AND m.`locale` = l.`id` AND m.`field` = 'title');

UPDATE `plugin_base_options` SET `value` = MD5(CONCAT(NOW(), RAND())) WHERE `key` = 'o_fields_index';

COMMIT;
