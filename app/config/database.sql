DROP TABLE IF EXISTS `carpark_bookings`;
CREATE TABLE IF NOT EXISTS `carpark_bookings` (
  `id` int(10) unsigned NOT NULL auto_increment,
  `uuid` varchar(255) default NULL,
  `locale_id` int(10) unsigned DEFAULT NULL,
  `space_id` int(10) unsigned DEFAULT NULL,
  `from` datetime DEFAULT NULL,
  `to` datetime DEFAULT NULL,
  `rental_price` decimal(16,2) unsigned DEFAULT NULL,
  `extra_price` decimal(16,2) unsigned DEFAULT NULL,
  `sub_total` decimal(16,2) unsigned default NULL,
  `tax` decimal(16,2) unsigned default NULL,
  `total` decimal(16,2) unsigned default NULL,
  `deposit` decimal(16,2) unsigned default NULL,
  `discount` decimal(16,2) unsigned default NULL,
  `discount_code` varchar(255) default NULL,
  `payment_method` varchar(255) DEFAULT NULL,
  `status` enum('confirmed','cancelled','pending') default 'pending',
  `txn_id` varchar(255) default NULL,
  `processed_on` datetime default NULL,
  `created` datetime default NULL,
  `modified` datetime default NULL,
  `is_sent` enum('T','F') default 'F',
  `ip` varchar(255) default NULL,
  `c_regno` varchar(255) DEFAULT NULL,
  `c_make` varchar(255) DEFAULT NULL,
  `c_model` varchar(255) DEFAULT NULL,
  `c_title` varchar(255) default NULL,
  `c_name` varchar(255) default NULL,
  `c_phone` varchar(255) default NULL,
  `c_email` varchar(255) default NULL,
  `c_company` varchar(255) default NULL,
  `c_notes` text default NULL,
  `c_address` varchar(255) default NULL,
  `c_city` varchar(255) default NULL,
  `c_state` varchar(255) default NULL,
  `c_zip` varchar(255) default NULL,
  `c_country` int(10) unsigned default NULL,
  `cc_type` blob,
  `cc_num` blob,
  `cc_exp_month` blob,
  `cc_exp_year` blob,
  `cc_code` blob,
  PRIMARY KEY  (`id`),
  UNIQUE KEY `uuid` (`uuid`),
  KEY `space_id` (`space_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

DROP TABLE IF EXISTS `carpark_bookings_extras`;
CREATE TABLE IF NOT EXISTS `carpark_bookings_extras` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `booking_id` int(10) unsigned DEFAULT NULL,
  `extra_id` int(10) unsigned DEFAULT NULL,
  `price` decimal(16,2) unsigned DEFAULT NULL,
  `cnt` smallint(5) unsigned DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `booking_id` (`booking_id`,`extra_id`)
) ENGINE=InnoDB  DEFAULT CHARSET=utf8;

DROP TABLE IF EXISTS `carpark_bookings_payments`;
CREATE TABLE IF NOT EXISTS `carpark_bookings_payments` (
  `id` int(10) unsigned NOT NULL auto_increment,
  `booking_id` int(10) unsigned default NULL,
  `payment_method` varchar(255) DEFAULT NULL,
  `payment_type` varchar(255) DEFAULT NULL,
  `amount` decimal(16,2) unsigned DEFAULT NULL,
  `status` enum('paid','notpaid') DEFAULT 'paid',
  PRIMARY KEY  (`id`),
  KEY `booking_id` (`booking_id`),
  KEY `status` (`status`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

DROP TABLE IF EXISTS `carpark_codes`;
CREATE TABLE IF NOT EXISTS `carpark_codes` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `code` varchar(100) DEFAULT NULL,
  `space_id` int(10) unsigned DEFAULT NULL,
  `price_id` int(10) unsigned DEFAULT NULL,
  `type` enum('amount','percent') DEFAULT NULL,
  `discount` decimal(16,2) unsigned DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `code` (`code`),
  KEY `space_id` (`space_id`),
  KEY `price_id` (`price_id`)
) ENGINE=InnoDB  DEFAULT CHARSET=utf8;

DROP TABLE IF EXISTS `carpark_discounts`;
CREATE TABLE IF NOT EXISTS `carpark_discounts` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `space_id` int(10) unsigned DEFAULT NULL,
  `price_id` int(10) unsigned DEFAULT NULL,
  `min_days` smallint(5) unsigned DEFAULT NULL,
  `max_days` smallint(5) unsigned DEFAULT NULL,
  `price` decimal(16,2) unsigned DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `space_id` (`space_id`,`price_id`)
) ENGINE=InnoDB  DEFAULT CHARSET=utf8;

DROP TABLE IF EXISTS `carpark_extras`;
CREATE TABLE IF NOT EXISTS `carpark_extras` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `price` decimal(16,2) unsigned DEFAULT NULL,
  `per` enum('booking','day') DEFAULT NULL,
  `cnt` smallint(5) unsigned DEFAULT NULL,
  `type` enum('limited','unlimited') DEFAULT 'limited',
  `is_single` tinyint(1) unsigned DEFAULT '0',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB  DEFAULT CHARSET=utf8;

DROP TABLE IF EXISTS `carpark_notifications`;
CREATE TABLE IF NOT EXISTS `carpark_notifications` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `recipient` enum('client','admin') DEFAULT NULL,
  `transport` enum('email','sms') DEFAULT NULL,
  `variant` varchar(30) DEFAULT NULL,
  `is_active` tinyint(1) unsigned DEFAULT '1',
  PRIMARY KEY (`id`),
  UNIQUE KEY `recipient` (`recipient`,`transport`,`variant`),
  KEY `is_active` (`is_active`)
) ENGINE=InnoDB  DEFAULT CHARSET=utf8;

DROP TABLE IF EXISTS `carpark_prices`;
CREATE TABLE IF NOT EXISTS `carpark_prices` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `space_id` int(10) unsigned DEFAULT NULL,
  `date_from` date DEFAULT NULL,
  `date_to` date DEFAULT NULL,
  `price` decimal(16,2) unsigned DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `space_id` (`space_id`)
) ENGINE=InnoDB  DEFAULT CHARSET=utf8;

DROP TABLE IF EXISTS `carpark_spaces`;
CREATE TABLE IF NOT EXISTS `carpark_spaces` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `status` enum('T','F') NOT NULL DEFAULT 'T',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB  DEFAULT CHARSET=utf8;

DROP TABLE IF EXISTS `carpark_spaces_dates`;
CREATE TABLE IF NOT EXISTS `carpark_spaces_dates` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `space_id` int(10) unsigned DEFAULT NULL,
  `date_from` date DEFAULT NULL,
  `date_to` date DEFAULT NULL,
  `spaces` smallint(5) unsigned DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `space_id` (`space_id`)
) ENGINE=InnoDB  DEFAULT CHARSET=utf8;

DROP TABLE IF EXISTS `carpark_password`;
CREATE TABLE IF NOT EXISTS `carpark_password` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `password` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

DROP TABLE IF EXISTS `carpark_options`;
CREATE TABLE IF NOT EXISTS `carpark_options` (
  `foreign_id` int(10) unsigned NOT NULL DEFAULT '0',
  `key` varchar(255) NOT NULL DEFAULT '',
  `tab_id` tinyint(3) unsigned DEFAULT NULL,
  `value` text,
  `label` text,
  `type` enum('string','text','int','float','enum','bool') NOT NULL DEFAULT 'string',
  `order` int(10) unsigned DEFAULT NULL,
  `is_visible` tinyint(1) unsigned DEFAULT '1',
  `style` varchar(500) DEFAULT NULL,
  PRIMARY KEY (`foreign_id`,`key`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;


INSERT IGNORE INTO `carpark_notifications` (`id`, `recipient`, `transport`, `variant`, `is_active`) VALUES
(1, 'client', 'email', 'confirmation', 1),
(2, 'client', 'email', 'payment', 1),
(3, 'client', 'email', 'cancel', 1),
(4, 'admin', 'email', 'confirmation', 1),
(5, 'admin', 'email', 'payment', 1),
(6, 'admin', 'email', 'cancel', 1),
(9, 'client', 'sms', 'confirmation', 1),
(10, 'admin', 'sms', 'confirmation', 1),
(11, 'admin', 'sms', 'payment', 1);

INSERT INTO `carpark_options` (`foreign_id`, `key`, `tab_id`, `value`, `label`, `type`, `order`, `is_visible`, `style`) VALUES
(1, 'o_theme', 1, '0|1|2|3|4|5|6|7|8|9|10::1', 'Default|Theme 1|Theme 2|Theme 3|Theme 4|Theme 5|Theme 6|Theme 7|Theme 8|Theme 9|Theme 10', 'enum', 5, 1, NULL),

(1, 'o_deposit_payment', 2, '10', NULL, 'float', 2, 1, NULL),
(1, 'o_tax_payment', 2, '0.00', NULL, 'float', 3, 1, NULL),
(1, 'o_price_based_on', 2, 'Day|Night|24Hour::Day', 'Day|Night|24 Hour', 'enum', 4, 1, NULL),
(1, 'o_booking_status', 2, 'confirmed|pending|cancelled::pending', 'Confirmed|Pending|Cancelled', 'enum', 5, 1, NULL),
(1, 'o_payment_status', 2, 'confirmed|pending|cancelled::confirmed', 'Confirmed|Pending|Cancelled', 'enum', 6, 1, NULL),
(1, 'o_thank_you_page', 2, 'http://www.phpjabbers.com', NULL, 'string', 8, 1, NULL),
(1, 'o_payment_disable', 2, 'Yes|No::No', 'Yes|No', 'enum', 9, 1, NULL),
(1, 'o_cancel_page', 2, 'http://www.phpjabbers.com', NULL, 'string', 10, 1, NULL),

(1, 'o_allow_bank', 4, '1|0::0', NULL, 'bool', 10, 1, NULL),
(1, 'o_bank_account', 4, 'Bank of America', NULL, 'text', 11, 1, NULL),
(1, 'o_allow_creditcard', 4, '1|0::0', NULL, 'bool', 12, 1, NULL),
(1, 'o_allow_cash', 4, '1|0::1', NULL, 'bool', 13, 1, NULL),

(1, 'o_email_confirmation', 3, '0|1::1', 'No|Yes', 'enum', 1, 1, NULL),
(1, 'o_email_confirmation_subject', 3, '', NULL, 'string', 2, 1, NULL),
(1, 'o_email_confirmation_message', 3, '', NULL, 'text', 3, 1, NULL),
(1, 'o_email_payment', 3, '0|1::1', 'No|Yes', 'enum', 4, 1, NULL),
(1, 'o_email_payment_subject', 3, '', NULL, 'string', 5, 1, NULL),
(1, 'o_email_payment_message', 3, '', NULL, 'text', 6, 1, NULL),
(1, 'o_email_cancel', 3, '0|1::1', 'No|Yes',  'enum', 7, 1, NULL),
(1, 'o_email_cancel_subject', 3, '', NULL, 'string', 8, 1, NULL),
(1, 'o_email_cancel_message', 3, '', NULL, 'text', 9, 1, NULL),
(1, 'o_admin_email_confirmation', 3, '0|1::1', 'No|Yes', 'enum', 7, 1, NULL),
(1, 'o_admin_email_confirmation_subject', 3, '', NULL, 'string', 8, 1, NULL),
(1, 'o_admin_email_confirmation_message', 3, '', NULL, 'text', 9, 1, NULL),
(1, 'o_admin_email_payment', 3, '0|1::1', 'No|Yes', 'enum', 10, 1, NULL),
(1, 'o_admin_email_payment_subject', 3, '', NULL, 'string', 11, 1, NULL),
(1, 'o_admin_email_payment_message', 3, '', NULL, 'text', 12, 1, NULL),
(1, 'o_admin_email_cancel', 3, '0|1::1', 'No|Yes',  'enum', 13, 1, NULL),
(1, 'o_admin_email_cancel_subject', 3, '', NULL, 'string', 14, 1, NULL),
(1, 'o_admin_email_cancel_message', 3, '', NULL, 'text', 15, 1, NULL),
(1, 'o_sms_confirmation_message', 3, '', NULL, 'text', 2, 1, NULL),
(1, 'o_admin_sms_confirmation_message', 3, '', NULL, 'text', 2, 1, NULL),
(1, 'o_admin_sms_payment_message', 3, '', NULL, 'text', 4, 1, NULL),
(1, 'o_bf_include_title', 5, '1|2|3::3', 'No|Yes|Yes (required)', 'enum', 1, 1, NULL),
(1, 'o_bf_include_name', 5, '1|2|3::3', 'No|Yes|Yes (required)', 'enum', 2, 1, NULL),
(1, 'o_bf_include_email', 5, '1|2|3::3', 'No|Yes|Yes (required)', 'enum', 3, 1, NULL),
(1, 'o_bf_include_phone', 5, '1|2|3::3', 'No|Yes|Yes (required)', 'enum', 4, 1, NULL),
(1, 'o_bf_include_company', 5, '1|2|3::3', 'No|Yes|Yes (required)', 'enum', 5, 1, NULL),
(1, 'o_bf_include_address', 5, '1|2|3::2', 'No|Yes|Yes (required)', 'enum', 6, 1, NULL),
(1, 'o_bf_include_country', 5, '1|2|3::2', 'No|Yes|Yes (required)', 'enum', 7, 1, NULL),
(1, 'o_bf_include_state', 5, '1|2|3::2', 'No|Yes|Yes (required)', 'enum', 8, 1, NULL),
(1, 'o_bf_include_city', 5, '1|2|3::2', 'No|Yes|Yes (required)', 'enum', 9, 1, NULL),
(1, 'o_bf_include_zip', 5, '1|2|3::2', 'No|Yes|Yes (required)', 'enum', 10, 1, NULL),
(1, 'o_bf_include_notes', 5, '1|2|3::1', 'No|Yes|Yes (required)', 'enum', 11, 1, NULL),
(1, 'o_bf_include_regno', 5, '1|2|3::3', 'No|Yes|Yes (required)', 'enum', 12, 1, NULL),
(1, 'o_bf_include_make', 5, '1|2|3::3', 'No|Yes|Yes (required)', 'enum', 13, 1, NULL),
(1, 'o_bf_include_model', 5, '1|2|3::3', 'No|Yes|Yes (required)', 'enum', 14, 1, NULL),
(1, 'o_bf_include_captcha', 5, '1|2|3::3', 'No|Yes|Yes (required)', 'enum', 15, 1, NULL),
(1, 'o_terms', 7, '', NULL, 'text', 1, 1, NULL),
(1, 'o_multi_lang', 99, '1|0::1', NULL, 'enum', NULL, 1, NULL),
(1, 'o_fields_index', 99, 'd874fcc5fe73b90d770a544664a3775d', NULL, 'string', NULL, 0, NULL);

INSERT INTO `carpark_plugin_base_multi_lang` (`id`, `foreign_id`, `model`, `locale`, `field`, `content`, `source`) VALUES
(NULL, 1, 'pjOption', 1, 'o_terms', 'Lorem ipsum dolor sit amet, consectetur adipiscing elit. Suspendisse eu ipsum consectetur arcu commodo egestas nec eu ante. Aenean nec enim lorem. Proin accumsan luctus luctus. Vivamus pulvinar mollis orci, id convallis eros ultricies vel. Nullam adipiscing, risus non pellentesque aliquam, nibh ligula dictum justo, quis commodo nisi dolor ut nulla. Lorem ipsum dolor sit amet, consectetur adipiscing elit. Aliquam ante leo, ultricies quis gravida id, vestibulum nec risus. Mauris adipiscing vestibulum nibh non ullamcorper. Suspendisse justo turpis, mattis a cursus ac, vulputate quis metus. Fusce vestibulum faucibus dignissim. Aliquam fermentum mauris felis, a ultrices sem.<br/><br/>Suspendisse porttitor, odio eget eleifend aliquet, nibh urna placerat lacus, a rhoncus metus metus et lectus. Fusce convallis nunc dignissim magna condimentum sed lobortis nibh faucibus. Vivamus gravida libero et elit sagittis vel dignissim erat euismod. Nullam quam mi, mollis non feugiat et, facilisis eget sapien. Pellentesque sapien enim, dictum sit amet tincidunt eget, mollis et velit. Aenean scelerisque sem quis eros imperdiet et interdum nunc pellentesque. Morbi consectetur mauris sed sapien tristique eget malesuada tellus suscipit. Praesent aliquam hendrerit purus et vestibulum. Pellentesque dictum lorem velit, id semper tortor. ', 'data'),
(NULL, 1, 'pjOption', 1, 'confirm_subject_client', 'New booking confirmation', 'data'),
(NULL, 1, 'pjOption', 1, 'confirm_tokens_client', '<p>You''ve just made a booking.<br /><br />Personal details:<br />Title: {Title}<br />Name: {Name}<br />E-Mail: {Email}<br />Phone: {Phone}<br />Country: {Country}<br />City: {City}<br />State: {State}<br />Zip: {Zip}<br />Address: {Address}<br />Company: {Company}<br />Notes: {Notes}<br /><br />Booking details:<br />Date/Time From: {DtFrom}<br />Date/Time To: {DtTo}<br />Space: {Space}<br />Extras: {Extras}<br />RegNo: {RegNo}<br />Make: {Make}<br />Model: {Model}<br />Booking ID: {BookingID}<br />Unique ID: {UniqueID}<br />Deposit: {Deposit}<br />Total: {Total}<br />Tax: {Tax}<br /><br />If you want to cancel your booking follow next link: {CancelURL}<br /><br />Thank you, we will contact you ASAP.</p>', 'data'),
(NULL, 1, 'pjOption', 1, 'payment_subject_client', 'Payment confirmation', 'data'),
(NULL, 1, 'pjOption', 1, 'payment_tokens_client', '<p>You''ve just made a payment for your booking.<br /><br />Personal details:<br />Title: {Title}<br />Name: {Name}<br />E-Mail: {Email}<br />Phone: {Phone}<br />Country: {Country}<br />City: {City}<br />State: {State}<br />Zip: {Zip}<br />Address: {Address}<br />Company: {Company}<br />Notes: {Notes}<br /><br />Booking details:<br />Date/Time From: {DtFrom}<br />Date/Time To: {DtTo}<br />Space: {Space}<br />Extras: {Extras}<br />RegNo: {RegNo}<br />Make: {Make}<br />Model: {Model}<br />Booking ID: {BookingID}<br />Unique ID: {UniqueID}<br />Deposit: {Deposit}<br />Total: {Total}<br />Tax: {Tax}<br /><br />If you want to cancel your booking follow next link: {CancelURL}<br /><br />Thank you, we will contact you ASAP.</p>', 'data'),
(NULL, 1, 'pjOption', 1, 'cancel_subject_client', 'Cancel confirmation', 'data'),
(NULL, 1, 'pjOption', 1, 'cancel_tokens_client', '<p>You''ve just cancelled your booking.<br /><br />Personal details:<br />Title: {Title}<br />Name: {Name}<br />E-Mail: {Email}<br />Phone: {Phone}<br />Country: {Country}<br />City: {City}<br />State: {State}<br />Zip: {Zip}<br />Address: {Address}<br />Company: {Company}<br />Notes: {Notes}<br /><br />Booking details:<br />Date/Time From: {DtFrom}<br />Date/Time To: {DtTo}<br />Space: {Space}<br />Extras: {Extras}<br />RegNo: {RegNo}<br />Make: {Make}<br />Model: {Model}<br />Booking ID: {BookingID}<br />Unique ID: {UniqueID}<br />Deposit: {Deposit}<br />Total: {Total}<br />Tax: {Tax}<br /><br />Thank you!</p>', 'data'),
(NULL, 1, 'pjOption', 1, 'confirm_sms_tokens_client', 'You''ve just made a booking. Booking  {BookingID}', 'data'),
(NULL, 1, 'pjOption', 1, 'confirm_subject_admin', 'New booking confirmation', 'data'),
(NULL, 1, 'pjOption', 1, 'confirm_tokens_admin', '<p>You''ve just received a new booking.<br /><br />Personal details:<br />Title: {Title}<br />Name: {Name}<br />E-Mail: {Email}<br />Phone: {Phone}<br />Country: {Country}<br />City: {City}<br />State: {State}<br />Zip: {Zip}<br />Address: {Address}<br />Company: {Company}<br />Notes: {Notes}<br /><br />Booking details:<br />Date/Time From: {DtFrom}<br />Date/Time To: {DtTo}<br />Space: {Space}<br />Extras: {Extras}<br />RegNo: {RegNo}<br />Make: {Make}<br />Model: {Model}<br />Booking ID: {BookingID}<br />Unique ID: {UniqueID}<br />Deposit: {Deposit}<br />Total: {Total}<br />Tax: {Tax}<br /><br />Thank you!</p>', 'data'),
(NULL, 1, 'pjOption', 1, 'payment_subject_admin', 'Payment confirmation', 'data'),
(NULL, 1, 'pjOption', 1, 'payment_tokens_admin', '<p>You''ve just received a payment.<br /><br />Personal details:<br />Title: {Title}<br />Name: {Name}<br />E-Mail: {Email}<br />Phone: {Phone}<br />Country: {Country}<br />City: {City}<br />State: {State}<br />Zip: {Zip}<br />Address: {Address}<br />Company: {Company}<br />Notes: {Notes}<br /><br />Booking details:<br />Date/Time From: {DtFrom}<br />Date/Time To: {DtTo}<br />Space: {Space}<br />Extras: {Extras}<br />RegNo: {RegNo}<br />Make: {Make}<br />Model: {Model}<br />Booking ID: {BookingID}<br />Unique ID: {UniqueID}<br />Deposit: {Deposit}<br />Total: {Total}<br />Tax: {Tax}<br /><br /><br />Thank you!</p>', 'data'),
(NULL, 1, 'pjOption', 1, 'cancel_subject_admin', 'Cancel confirmation', 'data'),
(NULL, 1, 'pjOption', 1, 'cancel_tokens_admin', '<p>A booking has been cancelled.<br /><br />Personal details:<br />Title: {Title}<br />Name: {Name}<br />E-Mail: {Email}<br />Phone: {Phone}<br />Country: {Country}<br />City: {City}<br />State: {State}<br />Zip: {Zip}<br />Address: {Address}<br />Company: {Company}<br />Notes: {Notes}<br /><br />Booking details:<br />Date/Time From: {DtFrom}<br />Date/Time To: {DtTo}<br />Space: {Space}<br />Extras: {Extras}<br />RegNo: {RegNo}<br />Make: {Make}<br />Model: {Model}<br />Booking ID: {BookingID}<br />Unique ID: {UniqueID}<br />Deposit: {Deposit}<br />Total: {Total}<br />Tax: {Tax}<br /><br /><br />Thank you!</p>', 'data'),
(NULL, 1, 'pjOption', 1, 'confirm_sms_tokens_admin', 'You''ve just received a new booking. Booking {BookingID}', 'data'),
(NULL, 1, 'pjOption', 1, 'payment_sms_tokens_admin', 'New payment received. Booking {BookingID}', 'data'),
(NULL, '1', 'pjPayment', '1', 'cash', 'Cash', 'script');


INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'addLocale', 'backend', 'Add language', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Add language', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'adminForgot', 'backend', 'Forgot password', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Password reminder', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'adminLogin', 'backend', 'Admin Login', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Admin Login', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'backend', 'backend', 'Backend titles', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Back-end titles', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'btnAdd', 'backend', 'Button Add', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Add +', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'btnBack', 'backend', 'Button Back', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', '&laquo; Back', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'btnBackup', 'backend', 'Button Backup', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Backup', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'btnCancel', 'backend', 'Button Cancel', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Cancel', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'btnContinue', 'backend', 'Button Continue', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Continue', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'btnDelete', 'backend', 'Button Delete', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Delete', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'btnLogin', 'backend', 'Login', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Login', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'btnReset', 'backend', 'Reset', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Reset', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'btnSave', 'backend', 'Save', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Save', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'btnSearch', 'backend', 'Search', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Search', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'btnSend', 'backend', 'Button Send', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Send', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'btnUpdate', 'backend', 'Update', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Update', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'created', 'backend', 'Created', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'DateTime', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'email', 'backend', 'E-Mail', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Email', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'emailForgotBody', 'backend', 'Email / Forgot Body', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Dear {Name},Your password: {Password}', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'emailForgotSubject', 'backend', 'Email / Forgot Subject', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Password reminder', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'frontend', 'backend', 'Front-end titles', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Front-end titles', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'gridActionTitle', 'backend', 'Grid / Action Title', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Action confirmation', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'gridBtnCancel', 'backend', 'Grid / Button Cancel', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Cancel', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'gridBtnDelete', 'backend', 'Grid / Button Delete', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Delete', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'gridBtnOk', 'backend', 'Grid / Button OK', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'OK', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'gridChooseAction', 'backend', 'Grid / Choose Action', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Choose Action', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'gridConfirmationTitle', 'backend', 'Grid / Confirmation Title', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Are you sure you want to delete selected record?', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'gridDeleteConfirmation', 'backend', 'Grid / Delete confirmation', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Delete confirmation', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'gridEmptyResult', 'backend', 'Grid / Empty resultset', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'No records found', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'gridGotoPage', 'backend', 'Grid / Go to page', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Go to page:', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'gridItemsPerPage', 'backend', 'Grid / Items per page', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Items per page', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'gridNext', 'backend', 'Grid / Next', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Next &raquo;', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'gridNextPage', 'backend', 'Grid / Next page', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Next page', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'gridPrevPage', 'backend', 'Grid / Prev page', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Prev page', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'gridPrev', 'backend', 'Grid / Prev', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', '&laquo; Prev', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'gridTotalItems', 'backend', 'Grid / Total items', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Total items:', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'infoLocalesArraysBody', 'backend', 'Locale / Languages Array Body', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Languages Array Body', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'infoLocalesArraysTitle', 'backend', 'Locale / Languages Array Title', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Languages Arrays Title', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'infoLocalesBackendTitle', 'backend', 'Infobox / Locales Backend Title', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Languages Backend Title', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'infoLocalesBackendBody', 'backend', 'Infobox / Locales Backend Body', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Languages Backend Body', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'infoLocalesBody', 'backend', 'Infobox / Locales Body', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Languages Body', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'infoLocalesFrontendBody', 'backend', 'Infobox / Locales Frontend Body', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Languages Frontend Body', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'infoLocalesFrontendTitle', 'backend', 'Infobox / Locales Frontend Title', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Languages Frontend Title', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'infoLocalesTitle', 'backend', 'Infobox / Locales Title', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Languages Title', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'lblAddUser', 'backend', 'Add user', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Add user', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'lblBackupDatabase', 'backend', 'Backup / Database', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Backup database', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'lblBackupFiles', 'backend', 'Backup / Files', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Backup files', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'lblChoose', 'backend', 'Choose', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Choose', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'lblDays', 'backend', 'Days', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'days', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'lblDelete', 'backend', 'Delete', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Delete', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'lblError', 'backend', 'Error', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Error', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'lblExport', 'backend', 'Export', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Export', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'lblForgot', 'backend', 'Forgot password', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Forgot password', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'lblIp', 'backend', 'IP address', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'IP address', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'lblIsActive', 'backend', 'Is Active', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Is confirmed', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'lblName', 'backend', 'Name', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Name', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'lblOption', 'backend', 'Option', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Option', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'lblOptionList', 'backend', 'Option list', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Option list', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'lblRole', 'backend', 'Role', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Role', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'lblStatus', 'backend', 'Status', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Status', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'lblType', 'backend', 'Type', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Type', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'lblUpdateUser', 'backend', 'Update user', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Update user', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'lblUserCreated', 'backend', 'User / Registration Date & Time', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Registration date/time', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'lblValue', 'backend', 'Value', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Value', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'lblYes', 'backend', 'Yes', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Yes', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'lblNo', 'backend', 'No', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'No', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'lnkBack', 'backend', 'Link Back', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Back', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'localeArrays', 'backend', 'Locale / Arrays titles', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Arrays titles', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'locales', 'backend', 'Languages', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Languages', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'locale_flag', 'backend', 'Locale / Flag', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Flag', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'locale_is_default', 'backend', 'Locale / Is default', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Is default', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'locale_order', 'backend', 'Locale / Order', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Order', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'locale_title', 'backend', 'Locale / Title', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Title', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'menuBackup', 'backend', 'Menu Backup', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Backup', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'menuDashboard', 'backend', 'Menu Dashboard', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Dashboard', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'menuLang', 'backend', 'Menu Multi lang', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Multi Lang', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'menuLocales', 'backend', 'Menu Languages', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Languages', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'menuLogout', 'backend', 'Menu Logout', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Logout', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'menuOptions', 'backend', 'Menu Options', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Options', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'menuPlugins', 'backend', 'Menu Plugins', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Plugins', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'menuProfile', 'backend', 'Menu Profile', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Profile', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'menuUsers', 'backend', 'Menu Users', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Users', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'multilangTooltip', 'backend', 'MultiLang / Tooltip', 'script', '2013-09-19 10:03:32');
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Select a language by clicking on the corresponding flag and update existing translation.', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'opt_o_currency', 'backend', 'Options / Currency', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Currency', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'opt_o_date_format', 'backend', 'Options / Date format', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Date format', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'opt_o_send_email', 'backend', 'opt_o_send_email', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Send email', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'opt_o_smtp_host', 'backend', 'opt_o_smtp_host', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'SMTP Host', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'opt_o_smtp_port', 'backend', 'opt_o_smtp_port', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'SMTP Port', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'opt_o_smtp_user', 'backend', 'opt_o_smtp_user', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'SMTP Username', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'opt_o_smtp_pass', 'backend', 'opt_o_smtp_pass', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'SMTP Password', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'opt_o_timezone', 'backend', 'Options / Timezone', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Timezone', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'opt_o_week_start', 'backend', 'Options / First day of the week', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'First day of the week', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'pass', 'backend', 'Password', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Password', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'revert_status', 'backend', 'Revert status', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Revert status', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'url', 'backend', 'URL', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'URL', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'user', 'backend', 'Username', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Username', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'pj_email_taken', 'backend', 'Users / Email already taken', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'User with such email address exists.', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'days_ARRAY_0', 'arrays', 'days_ARRAY_0', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Sunday', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'days_ARRAY_1', 'arrays', 'days_ARRAY_1', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Monday', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'days_ARRAY_2', 'arrays', 'days_ARRAY_2', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Tuesday', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'days_ARRAY_3', 'arrays', 'days_ARRAY_3', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Wednesday', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'days_ARRAY_4', 'arrays', 'days_ARRAY_4', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Thursday', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'days_ARRAY_5', 'arrays', 'days_ARRAY_5', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Friday', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'days_ARRAY_6', 'arrays', 'days_ARRAY_6', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Saturday', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'day_abbr_ARRAY_0', 'arrays', 'day_abbr_ARRAY_0', 'script', '2015-03-20 11:37:44');
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Sun', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'day_abbr_ARRAY_6', 'arrays', 'day_abbr_ARRAY_6', 'script', '2015-03-20 11:37:44');
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Sat', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'day_abbr_ARRAY_1', 'arrays', 'day_abbr_ARRAY_1', 'script', '2015-03-20 11:37:44');
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Mon', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'day_abbr_ARRAY_2', 'arrays', 'day_abbr_ARRAY_2', 'script', '2015-03-20 11:37:44');
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Tue', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'day_abbr_ARRAY_3', 'arrays', 'day_abbr_ARRAY_3', 'script', '2015-03-20 11:37:44');
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Wed', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'day_abbr_ARRAY_4', 'arrays', 'day_abbr_ARRAY_4', 'script', '2015-03-20 11:37:44');
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Thu', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'day_abbr_ARRAY_5', 'arrays', 'day_abbr_ARRAY_5', 'script', '2015-03-20 11:37:44');
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Fri', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'day_names_ARRAY_0', 'arrays', 'day_names_ARRAY_0', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'S', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'day_names_ARRAY_1', 'arrays', 'day_names_ARRAY_1', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'M', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'day_names_ARRAY_2', 'arrays', 'day_names_ARRAY_2', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'T', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'day_names_ARRAY_3', 'arrays', 'day_names_ARRAY_3', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'W', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'day_names_ARRAY_4', 'arrays', 'day_names_ARRAY_4', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'T', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'day_names_ARRAY_5', 'arrays', 'day_names_ARRAY_5', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'F', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'day_names_ARRAY_6', 'arrays', 'day_names_ARRAY_6', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'S', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'error_bodies_ARRAY_AA10', 'arrays', 'error_bodies_ARRAY_AA10', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Given email address is not associated with any account.', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'error_bodies_ARRAY_AA11', 'arrays', 'error_bodies_ARRAY_AA11', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'For further instructions please check your mailbox.', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'error_bodies_ARRAY_AA12', 'arrays', 'error_bodies_ARRAY_AA12', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'We are sorry, please try again later.', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'error_bodies_ARRAY_AA13', 'arrays', 'error_bodies_ARRAY_AA13', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'All the changes made to your profile have been saved.', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'error_bodies_ARRAY_AB01', 'arrays', 'error_bodies_ARRAY_AB01', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Lorem ipsum dolor sit amet, consectetur adipiscing elit. Nunc at ligula non arcu dignissim pretium. Praesent in magna nulla, in porta leo.', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'error_bodies_ARRAY_AB02', 'arrays', 'error_bodies_ARRAY_AB02', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'All backup files have been saved.', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'error_bodies_ARRAY_AB03', 'arrays', 'error_bodies_ARRAY_AB03', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'No option was selected.', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'error_bodies_ARRAY_AB04', 'arrays', 'error_bodies_ARRAY_AB04', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Backup not performed.', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'error_bodies_ARRAY_ALC01', 'arrays', 'error_bodies_ARRAY_ALC01', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'All the changes made to titles have been saved.', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'error_bodies_ARRAY_AO01', 'arrays', 'error_bodies_ARRAY_AO01', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'All the changes made to options have been saved.', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'error_bodies_ARRAY_AU01', 'arrays', 'error_bodies_ARRAY_AU01', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'All the changes made to this user have been saved.', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'error_bodies_ARRAY_AU03', 'arrays', 'error_bodies_ARRAY_AU03', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'All the changes made to this user have been saved.', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'error_bodies_ARRAY_AU04', 'arrays', 'error_bodies_ARRAY_AU04', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'We are sorry, but the user has not been added.', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'error_bodies_ARRAY_AU08', 'arrays', 'error_bodies_ARRAY_AU08', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'User your looking for is missing.', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'error_titles_ARRAY_AA10', 'arrays', 'error_titles_ARRAY_AA10', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Account not found!', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'error_titles_ARRAY_AA11', 'arrays', 'error_titles_ARRAY_AA11', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Password send!', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'error_titles_ARRAY_AA12', 'arrays', 'error_titles_ARRAY_AA12', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Password not send!', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'error_titles_ARRAY_AA13', 'arrays', 'error_titles_ARRAY_AA13', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Profile updated!', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'error_titles_ARRAY_AB01', 'arrays', 'error_titles_ARRAY_AB01', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Backup', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'error_titles_ARRAY_AB02', 'arrays', 'error_titles_ARRAY_AB02', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Backup complete!', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'error_titles_ARRAY_AB03', 'arrays', 'error_titles_ARRAY_AB03', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Backup failed!', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'error_titles_ARRAY_AB04', 'arrays', 'error_titles_ARRAY_AB04', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Backup failed!', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'error_titles_ARRAY_AO01', 'arrays', 'error_titles_ARRAY_AO01', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Options updated!', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'error_titles_ARRAY_AU01', 'arrays', 'error_titles_ARRAY_AU01', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'User updated!', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'error_titles_ARRAY_AU03', 'arrays', 'error_titles_ARRAY_AU03', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'User added!', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'error_titles_ARRAY_AU04', 'arrays', 'error_titles_ARRAY_AU04', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'User failed to add.', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'error_titles_ARRAY_AU08', 'arrays', 'error_titles_ARRAY_AU08', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'User not found.', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'filter_ARRAY_active', 'arrays', 'filter_ARRAY_active', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Active', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'filter_ARRAY_inactive', 'arrays', 'filter_ARRAY_inactive', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Inactive', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'login_err_ARRAY_1', 'arrays', 'login_err_ARRAY_1', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Wrong username or password', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'login_err_ARRAY_2', 'arrays', 'login_err_ARRAY_2', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Access denied', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'login_err_ARRAY_3', 'arrays', 'login_err_ARRAY_3', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Account is disabled', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'months_ARRAY_1', 'arrays', 'months_ARRAY_1', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'January', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'months_ARRAY_2', 'arrays', 'months_ARRAY_2', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'February', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'months_ARRAY_3', 'arrays', 'months_ARRAY_3', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'March', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'months_ARRAY_4', 'arrays', 'months_ARRAY_4', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'April', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'months_ARRAY_5', 'arrays', 'months_ARRAY_5', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'May', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'months_ARRAY_6', 'arrays', 'months_ARRAY_6', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'June', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'months_ARRAY_7', 'arrays', 'months_ARRAY_7', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'July', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'months_ARRAY_8', 'arrays', 'months_ARRAY_8', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'August', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'months_ARRAY_9', 'arrays', 'months_ARRAY_9', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'September', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'months_ARRAY_10', 'arrays', 'months_ARRAY_10', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'October', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'months_ARRAY_11', 'arrays', 'months_ARRAY_11', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'November', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'months_ARRAY_12', 'arrays', 'months_ARRAY_12', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'December', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'personal_titles_ARRAY_mr', 'arrays', 'personal_titles_ARRAY_mr', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Mr.', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'personal_titles_ARRAY_mrs', 'arrays', 'personal_titles_ARRAY_mrs', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Mrs.', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'personal_titles_ARRAY_miss', 'arrays', 'personal_titles_ARRAY_miss', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Miss', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'personal_titles_ARRAY_ms', 'arrays', 'personal_titles_ARRAY_ms', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Ms.', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'personal_titles_ARRAY_dr', 'arrays', 'personal_titles_ARRAY_dr', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Dr.', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'personal_titles_ARRAY_prof', 'arrays', 'personal_titles_ARRAY_prof', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Prof.', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'personal_titles_ARRAY_rev', 'arrays', 'personal_titles_ARRAY_rev', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Rev.', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'personal_titles_ARRAY_other', 'arrays', 'personal_titles_ARRAY_other', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Other', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'short_months_ARRAY_1', 'arrays', 'short_months_ARRAY_1', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Jan', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'short_months_ARRAY_2', 'arrays', 'short_months_ARRAY_2', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Feb', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'short_months_ARRAY_3', 'arrays', 'short_months_ARRAY_3', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Mar', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'short_months_ARRAY_4', 'arrays', 'short_months_ARRAY_4', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Apr', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'short_months_ARRAY_5', 'arrays', 'short_months_ARRAY_5', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'May', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'short_months_ARRAY_6', 'arrays', 'short_months_ARRAY_6', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Jun', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'short_months_ARRAY_7', 'arrays', 'short_months_ARRAY_7', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Jul', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'short_months_ARRAY_8', 'arrays', 'short_months_ARRAY_8', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Aug', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'short_months_ARRAY_9', 'arrays', 'short_months_ARRAY_9', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Sep', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'short_months_ARRAY_10', 'arrays', 'short_months_ARRAY_10', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Oct', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'short_months_ARRAY_11', 'arrays', 'short_months_ARRAY_11', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Nov', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'short_months_ARRAY_12', 'arrays', 'short_months_ARRAY_12', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Dec', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'status_ARRAY_1', 'arrays', 'status_ARRAY_1', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'You are not loged in.', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'status_ARRAY_2', 'arrays', 'status_ARRAY_2', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Access denied. You have not requisite rights to.', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'status_ARRAY_3', 'arrays', 'status_ARRAY_3', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Empty resultset.', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'status_ARRAY_7', 'arrays', 'status_ARRAY_7', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'The operation is not allowed in demo mode.', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'status_ARRAY_123', 'arrays', 'status_ARRAY_123', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Your hosting account does not allow uploading such a large image.', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'status_ARRAY_999', 'arrays', 'status_ARRAY_999', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'No permisions to edit the property', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'status_ARRAY_998', 'arrays', 'status_ARRAY_998', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'No permisions to edit the reservation', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'status_ARRAY_997', 'arrays', 'status_ARRAY_997', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'No reservation found', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'status_ARRAY_996', 'arrays', 'status_ARRAY_996', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'No property for the reservation found', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'status_ARRAY_9999', 'arrays', 'status_ARRAY_9999', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Your registration was successfull.', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'status_ARRAY_9998', 'arrays', 'status_ARRAY_9998', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Your registration was successfull. Your account needs to be approved.', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'status_ARRAY_9997', 'arrays', 'status_ARRAY_9997', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'E-Mail address already exist', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'timezones_ARRAY_-43200', 'arrays', 'timezones_ARRAY_-43200', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'GMT-12:00', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'timezones_ARRAY_-39600', 'arrays', 'timezones_ARRAY_-39600', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'GMT-11:00', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'timezones_ARRAY_-36000', 'arrays', 'timezones_ARRAY_-36000', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'GMT-10:00', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'timezones_ARRAY_-32400', 'arrays', 'timezones_ARRAY_-32400', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'GMT-09:00', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'timezones_ARRAY_-28800', 'arrays', 'timezones_ARRAY_-28800', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'GMT-08:00', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'timezones_ARRAY_-25200', 'arrays', 'timezones_ARRAY_-25200', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'GMT-07:00', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'timezones_ARRAY_-21600', 'arrays', 'timezones_ARRAY_-21600', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'GMT-06:00', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'timezones_ARRAY_-18000', 'arrays', 'timezones_ARRAY_-18000', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'GMT-05:00', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'timezones_ARRAY_-14400', 'arrays', 'timezones_ARRAY_-14400', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'GMT-04:00', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'timezones_ARRAY_-10800', 'arrays', 'timezones_ARRAY_-10800', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'GMT-03:00', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'timezones_ARRAY_-7200', 'arrays', 'timezones_ARRAY_-7200', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'GMT-02:00', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'timezones_ARRAY_-3600', 'arrays', 'timezones_ARRAY_-3600', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'GMT-01:00', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'timezones_ARRAY_0', 'arrays', 'timezones_ARRAY_0', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'GMT', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'timezones_ARRAY_3600', 'arrays', 'timezones_ARRAY_3600', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'GMT+01:00', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'timezones_ARRAY_7200', 'arrays', 'timezones_ARRAY_7200', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'GMT+02:00', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'timezones_ARRAY_10800', 'arrays', 'timezones_ARRAY_10800', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'GMT+03:00', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'timezones_ARRAY_14400', 'arrays', 'timezones_ARRAY_14400', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'GMT+04:00', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'timezones_ARRAY_18000', 'arrays', 'timezones_ARRAY_18000', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'GMT+05:00', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'timezones_ARRAY_21600', 'arrays', 'timezones_ARRAY_21600', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'GMT+06:00', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'timezones_ARRAY_25200', 'arrays', 'timezones_ARRAY_25200', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'GMT+07:00', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'timezones_ARRAY_28800', 'arrays', 'timezones_ARRAY_28800', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'GMT+08:00', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'timezones_ARRAY_32400', 'arrays', 'timezones_ARRAY_32400', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'GMT+09:00', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'timezones_ARRAY_36000', 'arrays', 'timezones_ARRAY_36000', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'GMT+10:00', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'timezones_ARRAY_39600', 'arrays', 'timezones_ARRAY_39600', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'GMT+11:00', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'timezones_ARRAY_43200', 'arrays', 'timezones_ARRAY_43200', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'GMT+12:00', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'timezones_ARRAY_46800', 'arrays', 'timezones_ARRAY_46800', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'GMT+13:00', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'u_statarr_ARRAY_T', 'arrays', 'u_statarr_ARRAY_T', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Active', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'u_statarr_ARRAY_F', 'arrays', 'u_statarr_ARRAY_F', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Inactive', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, '_yesno_ARRAY_T', 'arrays', '_yesno_ARRAY_T', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Yes', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, '_yesno_ARRAY_F', 'arrays', '_yesno_ARRAY_F', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'No', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'delete_selected', 'backend', 'Delete selected', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Delete selected', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'delete_confirmation', 'backend', 'Delete confirmation', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Are you sure you want to delete selected items?', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'lblAll', 'backend', 'All', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'All', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'email_taken', 'backend', 'Users / Email already taken', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Email address is already in use', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'lblDashLastLogin', 'backend', 'Dashboard / Last login', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Last login', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'menuInstall', 'backend', 'Menu Install', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Install', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'menuPreview', 'backend', 'Menu Preview', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Preview', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'menuGeneral', 'backend', 'Menu General', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'General', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'menuBookings', 'backend', 'Menu Bookings', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Bookings', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'menuNotifications', 'backend', 'Menu Notifications', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Notifications', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'opt_o_time_format', 'backend', 'Time format', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Time format', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'menuBookingForm', 'backend', 'Menu Booking form', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Booking Form', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'menuTerms', 'backend', 'Menu Terms', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Terms', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'infoGeneralTitle', 'backend', 'General options', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'General options', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'infoGeneralDesc', 'backend', 'General options Description', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Here you can set the General options for the Car Park Booking System.', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'infoBookingsTitle', 'backend', 'Infobox / Booking options', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Booking options', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'infoBookingsDesc', 'backend', 'Infobox / Booking options', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Set different booking options for your Car Park Booking System.', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'infoBookingFormTitle', 'backend', 'Infobox / Booking form', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Booking form', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'infoBookingFormDesc', 'backend', 'Infobox / Booking form', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Select the available and required fields on the front-end. Select ''Yes'' if you want to include the field in the booking form, otherwise select ''No''.', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'infoTermsTitle', 'backend', 'Infobox / Terms and Conditions', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Terms and Conditions', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'infoTermsDesc', 'backend', 'Infobox / Terms and Conditions', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Please write down the Terms and Conditions for making booking and click SAVE button.', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'lblToCustomers', 'backend', 'Label / To customers', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'To customers', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'lblToAdministrators', 'backend', 'Label / To administrators', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'To administrators', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'infoToCustomersTitle', 'backend', 'Infobox / Notifications sent to customers', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Notifications sent to customers', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'infoToCustomersDesc', 'backend', 'Infobox / Notifications sent to customers', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Below you can create different types of auto-responders triggered by different events, such as new booking notification, payment received and more. You can use the available tokens to personalize your message. Please note that if you wish to use the SMS notification you need to set SMS valid API Key at SMS tab.', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'infoToAdministratorsTitle', 'backend', 'Infobox / Notifications sent to script administrators', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Notifications sent to script administrators', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'infoToAdministratorsDesc', 'backend', 'Infobox / Notifications sent to script administrators', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Set the automated email notifications sent to the script admins. You can use the available tokens to personalize the messages. Please note that if you wish to use the SMS notification you need to set SMS valid API Key at SMS tab.', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'lblLegendEmails', 'backend', 'Label / Emails', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Emails', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'lblLegendSMS', 'backend', 'Label / SMS', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'SMS', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'opt_o_email_confirmation', 'backend', 'Options / New booking received email', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'New booking received email', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'opt_o_email_confirmation_text', 'backend', 'Options / New booking received email', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Select ''Yes'' if you''d like to let your customers know that you received their bookings.', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'opt_o_email_confirmation_subject', 'backend', 'Options / New booking confirmation subject', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'New booking confirmation subject', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'opt_o_email_confirmation_message', 'backend', 'Options / New booking confirmation message', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'New booking confirmation message', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'opt_o_email_confirmation_message_text', 'backend', 'Options / New booking confirmation message', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', '<u>Available Tokens:</u>\r\n{Title}\r\n{Name}\r\n{Email}\r\n{Phone}\r\n{Country}\r\n{City}\r\n{State}\r\n{Zip}\r\n{Address}\r\n{Company}\r\n{DtFrom}\r\n{DtTo}\r\n{Space}\r\n{Extras}\r\n{RegNo}\r\n{Make}\r\n{Model}\r\n{BookingID}\r\n{UniqueID}\r\n{Deposit}\r\n{Total}\r\n{Tax}\r\n{PaymentMethod}\r\n{CCType}\r\n{CCNum}\r\n{CCExp}\r\n{CCSec}\r\n{CancelURL}', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'opt_o_email_payment', 'backend', 'Options / Send payment confirmation email', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Send payment confirmation email', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'opt_o_email_payment_text', 'backend', 'Options / Send payment confirmation email', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Select ''Yes'' if you want to notify your customers for receiving their payment.', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'opt_o_email_payment_subject', 'backend', 'Options / Payment confirmation subject', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Payment confirmation subject', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'opt_o_email_payment_message', 'backend', 'Options / Payment confirmation message', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Payment confirmation message', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'opt_o_email_payment_message_text', 'backend', 'Options / Payment confirmation message', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', '<u>Available Tokens:</u>\r\n{Title}\r\n{Name}\r\n{Email}\r\n{Phone}\r\n{Country}\r\n{City}\r\n{State}\r\n{Zip}\r\n{Address}\r\n{Company}\r\n{DtFrom}\r\n{DtTo}\r\n{Space}\r\n{Extras}\r\n{RegNo}\r\n{Make}\r\n{Model}\r\n{BookingID}\r\n{UniqueID}\r\n{Deposit}\r\n{Total}\r\n{Tax}\r\n{PaymentMethod}\r\n{CCType}\r\n{CCNum}\r\n{CCExp}\r\n{CCSec}\r\n{CancelURL}', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'opt_o_email_cancel', 'backend', 'Options / Send cancellation email', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Send cancellation email', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'opt_o_email_cancel_subject', 'backend', 'Options / Cancel confirmation subject', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Cancel confirmation subject', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'opt_o_email_cancel_message', 'backend', 'Options / Cancel confirmation message', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Cancel confirmation message', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'opt_o_email_cancel_message_text', 'backend', 'Options / Payment confirmation message', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', '<u>Available Tokens:</u>\r\n{Title}\r\n{Name}\r\n{Email}\r\n{Phone}\r\n{Country}\r\n{City}\r\n{State}\r\n{Zip}\r\n{Address}\r\n{Company}\r\n{DtFrom}\r\n{DtTo}\r\n{Space}\r\n{Extras}\r\n{RegNo}\r\n{Make}\r\n{Model}\r\n{BookingID}\r\n{UniqueID}\r\n{Deposit}\r\n{Total}\r\n{Tax}\r\n{PaymentMethod}\r\n{CCType}\r\n{CCNum}\r\n{CCExp}\r\n{CCSec}\r\n{CancelURL}', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'opt_o_sms_confirmation_message', 'backend', 'Options / Booking reminder SMS', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Booking reminder SMS', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'opt_o_sms_confirmation_message_text', 'backend', 'Options / Booking reminder SMS', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', '<u>Available tokens</u>\r\n{Name}\r\n{Email}\r\n{Space}\r\n{BookingID}\r\n{Deposit}\r\n{Total}\r\n{Tax}', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'opt_o_bf_include_title', 'backend', 'Options / Title', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Title', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'opt_o_bf_include_name', 'backend', 'Options / Name', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Name', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'opt_o_bf_include_email', 'backend', 'Options / Email', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Email', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'opt_o_bf_include_phone', 'backend', 'Options / Phone', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Phone', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'opt_o_bf_include_company', 'backend', 'Options / Company', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Company', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'opt_o_bf_include_address', 'backend', 'Options / Address', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Address', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'opt_o_bf_include_country', 'backend', 'Options / Country', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Country', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'opt_o_bf_include_state', 'backend', 'Options / State', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'State', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'opt_o_bf_include_city', 'backend', 'Options / City', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'City', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'opt_o_bf_include_zip', 'backend', 'Options / Zip', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Zip', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'opt_o_bf_include_notes', 'backend', 'Options / Notes', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Notes', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'opt_o_bf_include_captcha', 'backend', 'Options / Captcha', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Captcha', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'opt_o_ticket_data', 'backend', 'Options / Ticket data', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Ticket data', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'opt_o_terms', 'backend', 'Options / Terms and Conditions', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Terms and Conditions', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'opt_o_deposit_payment', 'backend', 'Options / Deposit payment', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Deposit payment', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'opt_o_deposit_payment_text', 'backend', 'Options / Deposit payment', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'set % of the booking amount to be paid as a deposit. For full payment enter 100', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'opt_o_tax_payment', 'backend', 'Options / Tax payment', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Tax payment', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'opt_o_tax_payment_text', 'backend', 'Options / Tax payment', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'set % for tax that clients pay', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'opt_o_booking_earlier', 'backend', 'Options / Book X minutes before the movie', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Book X minutes before the movie', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'opt_o_booking_earlier_text', 'backend', 'Options / Book X hours before the event', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'set how many hours before the event start time a booking can be made', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'opt_o_booking_status', 'backend', 'Options / Default booking status', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Booking status if not paid', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'opt_o_booking_status_text', 'backend', 'Options / Default booking status', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'set the default reservation status should be if payment is not made.', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'opt_o_payment_status', 'backend', 'Options / Default payment status', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Booking status if paid', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'opt_o_payment_status_text', 'backend', 'Options / Default payment status', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'set the default reservation status should be if payment is made.', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'opt_o_send_pdf_ticket', 'backend', 'Options / Send PDF ticket', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Send PDF ticket', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'opt_o_thank_you_page', 'backend', 'Options / Thank you page', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'URL for the web page where your clients will be redirected after making online payments', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'error_titles_ARRAY_AO02', 'arrays', 'error_titles_ARRAY_AO02', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Booking options updated', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'error_bodies_ARRAY_AO02', 'arrays', 'error_bodies_ARRAY_AO02', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'All changes made to the booking options have been saved successfully.', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'error_titles_ARRAY_AO03', 'arrays', 'error_titles_ARRAY_AO03', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Notifications updated', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'error_bodies_ARRAY_AO03', 'arrays', 'error_bodies_ARRAY_AO03', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'All changes made to notifications have been saved successfully.', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'error_titles_ARRAY_AO04', 'arrays', 'error_titles_ARRAY_AO04', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Booking form updated', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'error_bodies_ARRAY_AO04', 'arrays', 'error_bodies_ARRAY_AO04', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'All changes made to booking form have been saved successfully.', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'error_titles_ARRAY_AO05', 'arrays', 'error_titles_ARRAY_AO05', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Ticket setting update', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'error_bodies_ARRAY_AO05', 'arrays', 'error_bodies_ARRAY_AO05', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'All changes made to ticket setting have been saved successfully.', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'error_titles_ARRAY_AO06', 'arrays', 'error_titles_ARRAY_AO06', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Terms and conditions updated', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'error_bodies_ARRAY_AO06', 'arrays', 'error_bodies_ARRAY_AO06', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'All changes made to Terms and Conditions have been saved successfully.', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'opt_o_admin_sms_confirmation_message', 'backend', 'Options / New booking SMS', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'New booking SMS', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'opt_o_admin_sms_confirmation_message_text', 'backend', 'Options / New booking SMS', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', '<u>Available tokens</u>\r\n{Name}\r\n{Email}\r\n{Space}\r\n{BookingID}\r\n{Tickets}\r\n{Deposit}\r\n{Total}\r\n{Tax}', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'opt_o_admin_sms_payment_message', 'backend', 'Options / Payment confirmation SMS', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Payment confirmation SMS', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'opt_o_admin_sms_payment_message_text', 'backend', 'Options / Payment confirmation SMS', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', '<u>Available tokens</u>\r\n{Name}\r\n{Email}\r\n{Space}\r\n{BookingID}\r\n{Tickets}\r\n{Deposit}\r\n{Total}\r\n{Tax}', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'menuSpaces', 'backend', 'Menu / Spaces', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Parking Spaces', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'menuReports', 'backend', 'Menu / Reports', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Reports', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'opt_o_price_based_on', 'backend', 'Options / Price based on', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Price based on', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'opt_o_email_cancel_text', 'backend', 'Options / Send cancellation email', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Select ''Yes'' if you want to notify your customers for cancelling their bookings.', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'opt_o_admin_email_confirmation_text', 'backend', 'Options / New booking confirmation message', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Select ''Yes'' if you''d like to send email to administrator when a new booking made.', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'opt_o_admin_email_payment_text', 'backend', 'Options / New payment confirmation message', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Select ''Yes'' if you''d like to send email to administrator when a new payment made.', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'opt_o_admin_email_cancel_text', 'backend', 'Options / New payment confirmation message', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Select ''Yes'' if you''d like to send email to administrator when a booking cancelled.', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'menuExtras', 'backend', 'Menu / Extras', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Extras', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'menuPrices', 'backend', 'Menu / Prices', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Prices', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'btnAddSpace', 'backend', 'Button / Add space', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Add space', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'lblDescription', 'backend', 'Label / Description', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Description', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'lblSameSpace', 'backend', 'Label / Space name was already used.', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Space name was already used.', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'lblTotalSpacesToday', 'backend', 'Label / Total spaces today', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Total spaces today', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'lblFrom', 'backend', 'Label / From', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'From', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'lblTo', 'backend', 'Label / To', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'To', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'lblSpaces', 'backend', 'Label / Spaces', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Spaces', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'pj_field_required', 'backend', 'Label / This field is required.', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'This field is required.', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'error_titles_ARRAY_AS01', 'arrays', 'error_titles_ARRAY_AS01', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Space updated', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'error_bodies_ARRAY_AS01', 'arrays', 'error_bodies_ARRAY_AS01', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'All changes made to the space have been saved.', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'error_titles_ARRAY_AS03', 'arrays', 'error_titles_ARRAY_AS03', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Space added', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'error_bodies_ARRAY_AS03', 'arrays', 'error_bodies_ARRAY_AS03', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'A new space has been added into the list.', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'error_titles_ARRAY_AS04', 'arrays', 'error_titles_ARRAY_AS04', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Space failed to add', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'error_bodies_ARRAY_AS04', 'arrays', 'error_bodies_ARRAY_AS04', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'We are sorry that the new space could not be added successfully.', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'error_titles_ARRAY_AS08', 'arrays', 'error_titles_ARRAY_AS08', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Space not found', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'error_bodies_ARRAY_AS08', 'arrays', 'error_bodies_ARRAY_AS08', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'We are sorry that the space you are looking for is missing.', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'lblAvailableSpacesToday', 'backend', 'Label / Available spaces today', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Available spaces today', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'gridEmptyTitle', 'backend', 'Grid / No records selected', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'No records selected', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'gridEmptyBody', 'backend', 'Grid / You need to select at least a single record.', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'You need to select at least a single record.', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'lblPrice', 'backend', 'Label / Price', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Price', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'lblCount', 'backend', 'Label / Count', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Count', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'btnAddExtra', 'backend', 'Button / + Add extra', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Add extra', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'infoExtrasTitle', 'backend', 'Infobox / List of extras', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Extras', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'infoExtrasDesc', 'backend', 'Infobox / List of extras', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'These are extras that your clients can purchase when making a booking', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'infoExtraCreateTitle', 'backend', 'Infobox / Add new extra', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Add new extra', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'infoExtraCreateDesc', 'backend', 'Infobox / List of extras', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Add different extras which people can purchase along with the parking space. For each extra you can add name, description and price. Price can be for the whole booking or per day. Each extra also has type - Limited and Unlimited. If extra is limited then there is a fixed number of items that can be booked. Under Count textbox you can set the number of available items. ''Is single'' option is used to specify if users should select number of extras that can be purchased.', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'infoExtraUpdateTitle', 'backend', 'Infobox / Update extra', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Update extra', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'infoExtraUpdateDesc', 'backend', 'Infobox / Update extra', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'You can make changes on the form below and click "Save" button to update extra information.', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'extra_per_ARRAY_booking', 'arrays', 'extra_per_ARRAY_booking', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Per booking', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'extra_per_ARRAY_day', 'arrays', 'extra_per_ARRAY_day', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Per day', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'extra_types_ARRAY_limited', 'arrays', 'extra_types_ARRAY_limited', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Limited', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'extra_types_ARRAY_unlimited', 'arrays', 'extra_types_ARRAY_unlimited', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Unlimited', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'lblIsSingle', 'backend', 'Label / Is single', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Is single', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'jquery_validation_ARRAY_required', 'arrays', 'jquery_validation_ARRAY_required', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'This field is required.', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'jquery_validation_ARRAY_number', 'arrays', 'jquery_validation_ARRAY_number', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Please enter a valid number.', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'jquery_validation_ARRAY_digits', 'arrays', 'jquery_validation_ARRAY_digits', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Please enter only digits.', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'buttons_ARRAY_yes', 'arrays', 'buttons_ARRAY_yes', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Yes', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'buttons_ARRAY_no', 'arrays', 'buttons_ARRAY_no', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'No', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'buttons_ARRAY_cancel', 'arrays', 'buttons_ARRAY_cancel', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Cancel', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'buttons_ARRAY_delete', 'arrays', 'buttons_ARRAY_delete', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Delete', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'error_titles_ARRAY_AE01', 'arrays', 'error_titles_ARRAY_AE01', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Extra updated', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'error_bodies_ARRAY_AE01', 'arrays', 'error_bodies_ARRAY_AE01', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'All changes made to the extra have been saved.', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'error_titles_ARRAY_AE03', 'arrays', 'error_titles_ARRAY_AE03', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Extra added', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'error_bodies_ARRAY_AE03', 'arrays', 'error_bodies_ARRAY_AE03', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'A new extra has been added into the list.', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'error_titles_ARRAY_AE04', 'arrays', 'error_titles_ARRAY_AE04', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Extra failed to add', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'error_bodies_ARRAY_AE04', 'arrays', 'error_bodies_ARRAY_AE04', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'We are sorry that the new extra could not be added successfully.', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'error_titles_ARRAY_AE08', 'arrays', 'error_titles_ARRAY_AE08', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Extra not found', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'error_bodies_ARRAY_AE08', 'arrays', 'error_bodies_ARRAY_AE08', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'We are sorry that extra you are looking for is missing', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'opt_o_bf_include_regno', 'backend', 'Options / Registration number', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Registration number', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'opt_o_bf_include_make', 'backend', 'Options / Make', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Make', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'opt_o_bf_include_model', 'backend', 'Options / Model', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Model', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'tabRegular', 'backend', 'Tab / Regular', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Regular', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'tabDiscounts', 'backend', 'Tab / Discounts', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Discounts', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'lblSpace', 'backend', 'Label / Space', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Space', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'lblFromDate', 'backend', 'Label / From date', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'From date', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'lblToDate', 'backend', 'Label / To date', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'To date', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'lblNoPricesDefined', 'backend', 'Label / No prices defined', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'No prices defined', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'error_titles_ARRAY_AP01', 'arrays', 'error_titles_ARRAY_AP01', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Prices updated', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'error_bodies_ARRAY_AP01', 'arrays', 'error_bodies_ARRAY_AP01', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'All changes made to prices have been saved.', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'error_titles_ARRAY_AD01', 'arrays', 'error_titles_ARRAY_AD01', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Discounts updated', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'error_bodies_ARRAY_AD01', 'arrays', 'error_bodies_ARRAY_AD01', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'All changes made to discounts have been saved.', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'lblNoDiscountsDefined', 'backend', 'Label / No discounts defined', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'No discounts defined', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'lblDateRange', 'backend', 'Label / Date range', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Date range', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'lblMinDays', 'backend', 'Label / Min days', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Min days', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'lblMaxDays', 'backend', 'Label / Max days', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Max days', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'lblPricePerDay', 'backend', 'Label / Price per day', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Price per day', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'lblNoCodesDefined', 'backend', 'Label / No promo codes defined', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'No promo codes defined', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'lblPromoCode', 'backend', 'Label / Promo code', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Promo code', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'lblDiscount', 'backend', 'Label / Discount', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Discount', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'error_titles_ARRAY_AR01', 'arrays', 'error_titles_ARRAY_AR01', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Booking updated', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'error_bodies_ARRAY_AR01', 'arrays', 'error_bodies_ARRAY_AR01', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'All changes made to the booking have been saved.', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'error_titles_ARRAY_AR03', 'arrays', 'error_titles_ARRAY_AR03', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Booking added', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'error_bodies_ARRAY_AR03', 'arrays', 'error_bodies_ARRAY_AR03', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'A new booking has been added into the list.', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'error_titles_ARRAY_AR04', 'arrays', 'error_titles_ARRAY_AR04', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Booking failed to add', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'error_bodies_ARRAY_AR04', 'arrays', 'error_bodies_ARRAY_AR04', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'We''re sorry that the new booking could not be added successfully.', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'error_titles_ARRAY_AR08', 'arrays', 'error_titles_ARRAY_AR08', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Booking not found', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'error_bodies_ARRAY_AR08', 'arrays', 'error_bodies_ARRAY_AR08', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'We''re sorry that the booking you''re looking for is missing.', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'tabAddBooking', 'backend', 'Tab / Add booking', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Add booking', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'infoBookingsListTitle', 'backend', 'Infobox / List of bookings', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Bookings', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'infoBookingsListDesc', 'backend', 'Infobox / List of bookings', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Below you can find a list with all bookings made. You can sort, filter, delete and edit them.', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'booking_statuses_ARRAY_confirmed', 'arrays', 'booking_statuses_ARRAY_confirmed', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Confirmed', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'booking_statuses_ARRAY_pending', 'arrays', 'booking_statuses_ARRAY_pending', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Pending', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'booking_statuses_ARRAY_cancelled', 'arrays', 'booking_statuses_ARRAY_cancelled', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Cancelled', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'lblRefId', 'backend', 'Label / Ref ID', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Ref ID', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'tabBookingDetails', 'backend', 'Tab / Booking details', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Booking details', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'tabClientDetails', 'backend', 'Tab / Client details', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Client details', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'infoAddBookingTitle', 'backend', 'Infobox / Add new booking', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Add new booking', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'infoAddBookingDesc', 'backend', 'Infobox / Add new booking', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Use the form below to manually add new booking. You need to fill in the required data in both tabs - Booking Details and Client Details. The system will automatically calculate the price based on your selection.', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'lblBookingTitle', 'backend', 'Label / Title', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Title', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'lblBookingName', 'backend', 'Label / Name', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Name', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'lblBookingEmail', 'backend', 'Label / Email', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Email', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'lblBookingPhone', 'backend', 'Label / Phone', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Phone', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'lblBookingNotes', 'backend', 'Label / Notes', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Notes', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'lblBookingCompany', 'backend', 'Label / Company', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Company', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'lblBookingAddress', 'backend', 'Label / Address', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Address', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'lblBookingCity', 'backend', 'Label / City', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'City', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'lblBookingState', 'backend', 'Label / State', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'State', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'lblBookingZip', 'backend', 'Label / Zip', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Zip', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'lblBookingCountry', 'backend', 'Label / Country', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Country', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'lblBookingRegNo', 'backend', 'Label / Registration number', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Registration number', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'lblBookingMake', 'backend', 'Label / Make', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Make', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'lblBookingModel', 'backend', 'Label / Model', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Model', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'lblExtra', 'backend', 'Label / Extra', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Extra', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'lblQty', 'backend', 'Label / Qty', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Qty', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'lblRentalDays', 'backend', 'Label / Rental days', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Rental days', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'lblSingularDay', 'backend', 'Label / day', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'day', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'lblPluralDays', 'backend', 'Label / days', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'days', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'payment_methods_ARRAY_cash', 'arrays', 'payment_methods_ARRAY_cash', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Cash', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'payment_methods_ARRAY_paypal', 'arrays', 'payment_methods_ARRAY_paypal', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'PayPal', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'payment_methods_ARRAY_creditcard', 'arrays', 'payment_methods_ARRAY_creditcard', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Credit card', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'payment_methods_ARRAY_bank', 'arrays', 'payment_methods_ARRAY_bank', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Bank account', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'lblPaymentMethod', 'backend', 'Label / Payment method', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Payment method', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'lblCCType', 'backend', 'Label / CC type', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'CC type', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'cc_types_ARRAY_AmericanExpress', 'arrays', 'cc_types_ARRAY_AmericanExpress', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'AmericanExpress', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'cc_types_ARRAY_Maestro', 'arrays', 'cc_types_ARRAY_Maestro', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Maestro', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'cc_types_ARRAY_MasterCard', 'arrays', 'cc_types_ARRAY_MasterCard', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'MasterCard', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'cc_types_ARRAY_Visa', 'arrays', 'cc_types_ARRAY_Visa', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Visa', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'lblCCNum', 'backend', 'Label / CC number', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'CC number', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'lblCCExp', 'backend', 'Label / CC expiration', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'CC expiration', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'lblCCCode', 'backend', 'Label / CC code', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'CC code', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'lblSubTotal', 'backend', 'Label / Sub-total', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Sub-total', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'lblTax', 'backend', 'Label / Tax', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Tax', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'lblTotal', 'backend', 'Label / Total', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Total', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'lblDeposit', 'backend', 'Label / Deposit', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Deposit', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'lblPhone', 'backend', 'Label / Phone', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Phone', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'lblRentalPrice', 'backend', 'Label / Rental price', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Rental price', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'lblExtraPrice', 'backend', 'Label / Extra price', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Extra price', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'lblDateTimeFromTo', 'backend', 'Label / Date time from/to', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Date time from/to', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'tabUpdateBooking', 'backend', 'Label / Update booking', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Update booking', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'infoUpdateBookingTitle', 'backend', 'Infobox / Update booking', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Update booking', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'infoUpdateBookingDesc', 'backend', 'Infobox / Update booking', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Use the form below to update booking details. Under Client tab you can find information about the client and the vehicle.', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'lblBookingID', 'backend', 'Label / Booking ID', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Booking ID', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'lblInstallJs1_title', 'backend', 'Label / Install title', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Install instructions', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'lblInstallJs1_body', 'backend', 'Label / Install body', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Copy the code below and put it on the web page where you want booking script to appear. If you use multi languages you can select the default language and hide the language selector.', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'lblInstallConfig', 'backend', 'Label / Language', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Language', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'lblInstallConfigLocale', 'backend', 'Label / Language', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Language', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'lblInstallConfigHide', 'backend', 'Label / Hide language selector', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Hide language selector\r\n', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'front_select_your_dates', 'frontend', 'Label / Select your dates', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Select your dates', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'front_entry_date_time', 'frontend', 'Label / Entry date & time', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Entry date & time', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'front_exit_date_time', 'frontend', 'Label / Exit date & time', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Exit date & time', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'front_btn_choose_your_space', 'frontend', 'Button / Choose your space', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Choose your space', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'short_days_ARRAY_0', 'arrays', 'short_days_ARRAY_0', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Su', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'short_days_ARRAY_1', 'arrays', 'short_days_ARRAY_1', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Mo', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'short_days_ARRAY_2', 'arrays', 'short_days_ARRAY_2', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Tu', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'short_days_ARRAY_3', 'arrays', 'short_days_ARRAY_3', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'We', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'short_days_ARRAY_4', 'arrays', 'short_days_ARRAY_4', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Th', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'short_days_ARRAY_5', 'arrays', 'short_days_ARRAY_5', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Fr', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'short_days_ARRAY_6', 'arrays', 'short_days_ARRAY_6', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Sa', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'front_done', 'frontend', 'Label / Done', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Done', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'front_now', 'frontend', 'Label / Now', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Now', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'front_time', 'frontend', 'Label / Time', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Time', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'front_hour', 'frontend', 'Label / Hour', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Hour', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'front_minute', 'frontend', 'Label / Minute', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Minute', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'front_choose_your_space', 'frontend', 'Label / Choose your space', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Choose your space', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'front_date_range', 'frontend', 'Label / Date range', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', '%u days from %1s to %2s', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'front_change_dates', 'frontend', 'Label / change dates?', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'change dates?', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'front_sort_by', 'frontend', 'Label / Sort by', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Sort by', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'front_sort_ARRAY_price_asc', 'arrays', 'front_sort_ARRAY_price_asc', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Price (Low to High)', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'front_sort_ARRAY_price_desc', 'arrays', 'front_sort_ARRAY_price_desc', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Price (High to Low)', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'front_sort_ARRAY_name_asc', 'arrays', 'front_sort_ARRAY_name_asc', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Alphabet (A-Z)', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'front_sort_ARRAY_name_desc', 'arrays', 'front_sort_ARRAY_name_desc', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Alphabet (Z-A)', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'front_price', 'frontend', 'Label / price', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'price', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'front_btn_book_now', 'frontend', 'Button / Book now', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Book now', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'front_not_available', 'frontend', 'Button / not available', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Space is not available', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'front_save_price', 'frontend', 'Label / Save price', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Save %1s on regular price<br/>for selected period', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'front_extras', 'frontend', 'Label / Extras', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Extras', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'front_space', 'frontend', 'Label / Space', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Space', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'front_change', 'frontend', 'Label / change', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'change', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'front_no_extras_found', 'frontend', 'Label / No extras found', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'No extras found', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'front_add_extras_question', 'frontend', 'Label / Add extras question', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Would you like to add any extras to your booking?', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'front_btn_add', 'frontend', 'Button / Add', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Add', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'front_btn_remove', 'frontend', 'Button / Remove', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Remove', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'front_na', 'frontend', 'Label / n/a', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'n/a', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'front_btn_proceed_to_payment', 'frontend', 'Button / Proceed to payment', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Proceed to payment', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'front_payment', 'frontend', 'Label / Payment', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Payment', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'front_form_confirm_title', 'frontend', 'Label / Form Confirm Title', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Fill the booking form and submit the payment', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'front_personal_details', 'frontend', 'Label / Personal details', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Personal details', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'front_choose', 'frontend', 'Label / Choose', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Choose', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'front_title', 'frontend', 'Label / Title', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Title', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'front_name', 'frontend', 'Label / Name', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Name', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'front_required_ARRAY_title', 'arrays', 'front_required_ARRAY_title', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Title is required.', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'front_required_ARRAY_name', 'arrays', 'front_required_ARRAY_name', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Name is required.', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'front_required_ARRAY_email', 'arrays', 'front_required_ARRAY_email', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Email is required.', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'front_email_invalid', 'frontend', 'Label / Email is invalid.', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Email is invalid.', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'front_required_ARRAY_phone', 'arrays', 'front_required_ARRAY_phone', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Phone is required.', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'front_required_ARRAY_company', 'arrays', 'front_required_ARRAY_company', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Company is required.', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'front_required_ARRAY_address', 'arrays', 'front_required_ARRAY_address', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Address is required.', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'front_required_ARRAY_country', 'arrays', 'front_required_ARRAY_country', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Country is required.', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'front_required_ARRAY_state', 'arrays', 'front_required_ARRAY_state', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'State is required.', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'front_required_ARRAY_city', 'arrays', 'front_required_ARRAY_city', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'City is required.', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'front_required_ARRAY_zip', 'arrays', 'front_required_ARRAY_zip', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Zip is required.', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'front_required_ARRAY_notes', 'arrays', 'front_required_ARRAY_notes', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Notes is required.', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'front_car_details', 'frontend', 'Label / Car details', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Car details', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'front_required_ARRAY_payment', 'arrays', 'front_required_ARRAY_payment', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Payment method is required.', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'front_required_ARRAY_cc_type', 'arrays', 'front_required_ARRAY_cc_type', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'CC type is required.', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'front_required_ARRAY_cc_num', 'arrays', 'front_required_ARRAY_cc_num', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'CC number is required.', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'front_required_ARRAY_cc_code', 'arrays', 'front_required_ARRAY_cc_code', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'CC code is required.', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'front_required_ARRAY_cc_exp_month', 'arrays', 'front_required_ARRAY_cc_exp_month', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Expiration month is required.', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'front_required_ARRAY_cc_exp_year', 'arrays', 'front_required_ARRAY_cc_exp_year', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Expiration year is required.', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'front_required_ARRAY_captcha', 'arrays', 'front_required_ARRAY_captcha', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Captcha is required.', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'front_required_ARRAY_terms', 'arrays', 'front_required_ARRAY_terms', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'You need to agree with Terms & conditions.', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'front_payment_method', 'frontend', 'Payment method', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Payment method', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'front_bank_account', 'frontend', 'Label / Bank account', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Bank account', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'front_cc_type', 'frontend', 'Label / CC type', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'CC type', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'front_cc_num', 'frontend', 'Label / CC number', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'CC number', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'front_cc_code', 'frontend', 'Label / CC code', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'CC code', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'front_cc_exp', 'frontend', 'Label / CC expiration', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'CC expiration', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'front_captcha', 'frontend', 'Label / Captcha', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Captcha', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'front_payment_details', 'frontend', 'Label / Payment details', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Payment details', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'front_promo_code', 'frontend', 'Label / Promo-code', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Promo-code', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'front_btn_add_promotion', 'frontend', 'Label / Add promotion', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Add promotion', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'front_make', 'frontend', 'Label / Make', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Make', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'front_model', 'frontend', 'Label / Model', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Model', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'front_regno', 'frontend', 'Label / Registration no.', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Registration no.', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'front_notes', 'frontend', 'Label / Notes', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Notes', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'front_zip', 'frontend', 'Label / Zip', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Zip', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'front_city', 'frontend', 'Label / City', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'City', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'front_state', 'frontend', 'Label / State', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'State', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'front_country', 'frontend', 'Label / Country', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Country', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'front_address', 'frontend', 'Label / Address', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Address', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'front_company', 'frontend', 'Label / Company', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Company', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'front_phone', 'frontend', 'Label / Phone', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Phone', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'front_email', 'frontend', 'Label / Email', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Email', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'front_car_space', 'frontend', 'Label / Car space', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Car space', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'front_rental_days', 'frontend', 'Label / Rental days', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Rental days', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'front_sub_total', 'frontend', 'Label / Sub-total', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Sub-total', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'front_total', 'frontend', 'Label / Total', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Total', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'front_deposit', 'frontend', 'Label / Deposit', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Deposit', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'front_tax', 'frontend', 'Label / Tax', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Tax', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'front_btn_review_confirm', 'frontend', 'Label / Review & Confirm', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Review & Confirm', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'front_promo_code_added', 'frontend', 'Label / Promo code added', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Promo code added', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'front_discount_text', 'frontend', 'Label / discount', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'discount', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'front_remove_promo_code', 'frontend', 'Label / Remove promo code', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Remove promo code', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'front_invalid_promo_code', 'frontend', 'Label / Invalid promo code', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Invalid promo code', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'front_terms', 'frontend', 'Label / I agree with Terms & conditions', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'I agree with Terms & conditions', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'front_terms_title', 'frontend', 'Label / Terms & conditions', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Terms & conditions', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'front_btn_close', 'frontend', 'Label / Close', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Close', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'front_required_ARRAY_regno', 'arrays', 'front_required_ARRAY_regno', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Registration no. is required.', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'front_required_ARRAY_model', 'arrays', 'front_required_ARRAY_model', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Model is required.', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'front_required_ARRAY_make', 'arrays', 'front_required_ARRAY_make', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Make is required.', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'front_incorrect_captcha', 'frontend', 'Label / Captcha is incorrect.', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Captcha is incorrect.', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'front_review_confirm', 'frontend', 'Label / Review & Confirm', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Review & Confirm', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'front_read_booking_review', 'frontend', 'Label / Read booking review', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Please read careful and correct if you need to', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'front_btn_confirm_booking', 'frontend', 'Label / Confirm Booking', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Confirm Booking', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'front_btn_back', 'frontend', 'Label / Back', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Back', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'front_booking_completed', 'frontend', 'Label / Booking Completed', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Booking Completed', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'front_btn_start_over', 'frontend', 'Label / Start over', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Start over', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'front_booking_statuses_ARRAY_1', 'arrays', 'front_booking_statuses_ARRAY_1', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Thank you! Your booking has been made. Please click on the "Start over" button to make new booking.', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'front_booking_statuses_ARRAY_0', 'arrays', 'front_booking_statuses_ARRAY_0', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Please wait while redirect to secure payment processor webpage complete...', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'cancel_err_ARRAY_200', 'arrays', 'cancel_err_ARRAY_200', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'The booking has been cancelled successfully.', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'cancel_err_ARRAY_1', 'arrays', 'cancel_err_ARRAY_1', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Missing parameters', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'cancel_err_ARRAY_2', 'arrays', 'cancel_err_ARRAY_2', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Booking with such ID does not exist.', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'cancel_err_ARRAY_3', 'arrays', 'cancel_err_ARRAY_3', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Security hash did not match.', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'cancel_err_ARRAY_4', 'arrays', 'cancel_err_ARRAY_4', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Booking is already cancelled.', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'front_cancel_heading', 'frontend', 'Label / Your booking details', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Your booking details', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'front_cancel_booking_id', 'frontend', 'Label / Booking ID', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Booking ID', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'front_booking_created', 'frontend', 'Label / Booking created', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Booking created', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'front_label_txn_id', 'frontend', 'Label / Paypal Transaction ID', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Paypal Transaction ID', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'front_label_processed_on', 'frontend', 'Label / Processed on', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Processed on', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'front_button_confirm', 'frontend', 'Button / Confirm', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Confirm', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'front_missing_parameters', 'backend', 'Label / Missing parameters', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Missing parameters. Please click "Start over" button to make a booking.', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'infoReportsTitle', 'backend', 'Infobox / Reports', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Reports', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'infoReportsDesc', 'backend', 'Infobox / Reports', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Select data range and view a report for all bookings during that period.', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'btnReport', 'backend', 'Button / Report', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Report', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'front_date_range_singluar', 'frontend', 'Label / Date range', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', '%u day from %1s to %2s', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'lblAvailableTokens', 'backend', 'Label / Available tokens', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'You can use tokens in the email messages to personalize them.<br/><br/><label>{Title}</label><label>{Name}</label><label>{Email}</label><label>{Phone}</label><label>{Country}</label><label>{City}</label><label>{State}</label><label>{Zip}</label><label>{Address}</label><label>{Company}</label><label>{Notes}</label><label>{RegNo}</label><label>{Make}</label><label>{Model}</label><label>{DtFrom}</label><label>{DtTo}</label><label>{Space}</label><label>{Extras}</label><label>{BookingID}</label><label>{UniqueID}</label><label>{Deposit}</label><label>{Total}</label><label>{Tax}</label><label>{PaymentMethod}</label><label>{CCType}</label><label>{CCNum}</label><label>{CCExp}</label><label>{CCSec}</label><label>{CancelURL}</label>', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'infoUsersTitle', 'backend', 'Infobox / List of users', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'List of users', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'infoUsersDesc', 'backend', 'Infobox / List of users', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Below you can see users who have access to the Car Park Booking administration pages. There are two types of users Administrators and Editors only. Click on "+ Add user" button to add a new user.', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'btnAddUser', 'backend', 'Button / Add user', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Add user', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'infoAddUserTitle', 'backend', 'Infobox / Add user', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Add user', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'infoAddUserDesc', 'backend', 'Infobox / Add user', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'You can add administrator user who has full access to administration page or add an editor user who will only be able to access bookings, spaces, reports and will not be able to modify options, other users.', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'infoUpdateUserTitle', 'backend', 'Infobox / Update user', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Update user', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'infoUpdateUserDesc', 'backend', 'Infobox / Update user', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'You can make any change on the form below and click "Save" button to update user information.', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'lblSpacesAvailable', 'backend', 'Label / Spaces available for selected period', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Spaces available for selected period', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'btnAddPeriod', 'backend', 'Button / Add period', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Add period', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'lblOccupiedNow', 'backend', 'Label / Occupied now', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Occupied now', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'lblAvailableNow', 'backend', 'Label / Available now', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Available now', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'lblPriceToday', 'backend', 'Label / Price today', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Price today', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'lblSetPrice', 'backend', 'Label / set price', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'set price', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'lblDashSpacesOccupiedToday', 'backend', 'Label / spaces occupied', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'spaces occupied', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'lblDashSpaceOccupiedToday', 'backend', 'Label / space occupied', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'space occupied', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'lblDashCarsComingToday', 'backend', 'Label / cars coming', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'cars coming', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'lblDashCarComingToday', 'backend', 'Label / car coming', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'car coming', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'lblDashCarsLeavingToday', 'backend', 'Label / cars leaving', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'cars leaving', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'lblDashCarLeavingToday', 'backend', 'Label / car leaving', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'car leaving', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'lblDashLatestBookings', 'backend', 'Label / Latest bookings', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Latest bookings', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'lblDashComingToday', 'backend', 'Label / Coming today', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Coming today', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'lblDashLeavingToday', 'backend', 'Label / Leaving today', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Leaving today', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'lblDashName', 'backend', 'Label / Name', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Name', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'lblDashMake', 'backend', 'Label / Make', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Make', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'lblDashModel', 'backend', 'Label / Model', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Model', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'lblDashRegistration', 'backend', 'Label / Registration', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Registration', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'lblDashDays', 'backend', 'Label / Days', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Days', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'lblDashDay', 'backend', 'Label / Day', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Day', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'lblDashNoBookingsFound', 'backend', 'Label / No bookings found', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'No bookings found', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'lblDashNoCarsFound', 'backend', 'Label / No cars found', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'No cars found', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'lblBookings', 'backend', 'Label / Bookings', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Bookings', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'lblTotalPrice', 'backend', 'Label / Total price', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Total price', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'btnAddBooking', 'backend', 'Button / Add booking', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Add booking', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'tabExport', 'backend', 'Tab / Export', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Export', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'lblBookingFilterDates', 'backend', 'Tab / Booking dates', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Booking dates', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'lblEnterPassword', 'backend', 'Label / Enter password', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Enter password', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'lblNoAccessToFeed', 'backend', 'Label / No access to feed', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'No access to feed', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'coming_arr_ARRAY_1', 'arrays', 'coming_arr_ARRAY_1', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Today', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'coming_arr_ARRAY_2', 'arrays', 'coming_arr_ARRAY_2', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Tomorrow', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'coming_arr_ARRAY_3', 'arrays', 'coming_arr_ARRAY_3', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'This week', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'coming_arr_ARRAY_4', 'arrays', 'coming_arr_ARRAY_4', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Next week', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'coming_arr_ARRAY_5', 'arrays', 'coming_arr_ARRAY_5', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'This month', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'coming_arr_ARRAY_6', 'arrays', 'coming_arr_ARRAY_6', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Next month', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'made_arr_ARRAY_1', 'arrays', 'made_arr_ARRAY_1', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Today', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'made_arr_ARRAY_2', 'arrays', 'made_arr_ARRAY_2', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Yesterday', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'made_arr_ARRAY_3', 'arrays', 'made_arr_ARRAY_3', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'This week', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'made_arr_ARRAY_4', 'arrays', 'made_arr_ARRAY_4', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Last week', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'made_arr_ARRAY_5', 'arrays', 'made_arr_ARRAY_5', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'This month', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'made_arr_ARRAY_6', 'arrays', 'made_arr_ARRAY_6', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Last month', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'infoBookingsFeedTitle', 'backend', 'Infobox / Bookings Feed URL', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Bookings Feed URL', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'infoBookingsFeedDesc', 'backend', 'Infobox / Bookings Feed URL', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Use the URL below to have access to all bookings. Please, note that if you change the password the URL will change too as password is used in the URL itself so no one else can open it.', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'error_titles_ARRAY_AR21', 'arrays', 'error_titles_ARRAY_AR21', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Export bookings', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'error_bodies_ARRAY_AR21', 'arrays', 'error_bodies_ARRAY_AR21', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'You can export bookings in different formats. You can either download a file with booking details or use a link for a feed which loads all the bookings.', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'export_formats_ARRAY_ical', 'arrays', 'export_formats_ARRAY_ical', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'iCal', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'export_formats_ARRAY_xml', 'arrays', 'export_formats_ARRAY_xml', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'XML', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'export_formats_ARRAY_csv', 'arrays', 'export_formats_ARRAY_csv', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'CSV', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'export_types_ARRAY_file', 'arrays', 'export_types_ARRAY_file', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'File', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'export_types_ARRAY_feed', 'arrays', 'export_types_ARRAY_feed', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Feed', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'export_periods_ARRAY_next', 'arrays', 'export_periods_ARRAY_next', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Coming', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'export_periods_ARRAY_last', 'arrays', 'export_periods_ARRAY_last', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Created or Modified', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'btnExport', 'backend', 'Button / Export', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Export', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'btnGetFeedURL', 'backend', 'Button / Get Feed URL', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Get Feed URL', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'lblFormat', 'backend', 'Label / Format', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Format', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'front_no_spaces_available', 'frontend', 'Label / No spaces available.', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'No spaces available.', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'lblDuplicatedPeriodTitle', 'backend', 'Label / Duplicated period', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Duplicated period', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'lblDuplicatedPeriodDesc', 'backend', 'Label / Duplicated period', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'You have set the same period for the same space. Please check again.', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'buttons_ARRAY_ok', 'arrays', 'buttons_ARRAY_ok', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'OK', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'lblDuplicatedDiscountTitle', 'backend', 'Label / Duplicated discounts', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Duplicated discounts', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'lblDuplicatedDiscountDesc', 'backend', 'Label / Duplicated discounts', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'You have set duplicated discounts. Please check again!', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'front_btn_apply_code', 'frontend', 'Button / Apply code', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Apply code', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'lblPrintBookingDetails', 'backend', 'Label / Print booking details', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Print booking details', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'lblSendConfirmation', 'backend', 'Label / Resend confirmation', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Resend confirmation', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'lblID', 'backend', 'Label / Booking ID', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Booking ID', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'lblUniqueID', 'backend', 'Label / Unique ID', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Unique ID', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'lblProcessedOn', 'backend', 'Label / Processed on', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Processed on', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'lblSendTo', 'backend', 'Label / Send to', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Send to', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'lblSubject', 'backend', 'Label / Subject', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Subject', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'lblMessage', 'backend', 'Label / Message', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Message', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'buttons_ARRAY_send', 'arrays', 'buttons_ARRAY_send', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Send', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'lblDateTimeMade', 'backend', 'Label / Date & time made', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Date & time made', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'send_text_ARRAY_100', 'arrays', 'send_text_ARRAY_100', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Email cannot be sent.', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'send_text_ARRAY_200', 'arrays', 'send_text_ARRAY_200', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Email was sent.', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'enum_arr_ARRAY_mail', 'arrays', 'enum_arr_ARRAY_mail', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'PHP mail()', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'enum_arr_ARRAY_smtp', 'arrays', 'enum_arr_ARRAY_smtp', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'SMTP', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'enum_arr_ARRAY_Day', 'arrays', 'enum_arr_ARRAY_Day', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Day', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'enum_arr_ARRAY_Night', 'arrays', 'enum_arr_ARRAY_Night', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Night', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'enum_arr_ARRAY_24Hour', 'arrays', 'enum_arr_ARRAY_24Hour', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', '24 Hour', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'enum_arr_ARRAY_confirmed', 'arrays', 'enum_arr_ARRAY_confirmed', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Confirmed', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'enum_arr_ARRAY_pending', 'arrays', 'enum_arr_ARRAY_pending', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Pending', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'enum_arr_ARRAY_cancelled', 'arrays', 'enum_arr_ARRAY_cancelled', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Cancelled', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'enum_arr_ARRAY_Yes', 'arrays', 'enum_arr_ARRAY_Yes', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Yes', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'enum_arr_ARRAY_No', 'arrays', 'enum_arr_ARRAY_No', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'No', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'enum_arr_ARRAY_0', 'arrays', 'enum_arr_ARRAY_0', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'No', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'enum_arr_ARRAY_1', 'arrays', 'enum_arr_ARRAY_1', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Yes', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'enum_arr_ARRAY_2', 'arrays', 'enum_arr_ARRAY_2', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Yes (required)', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'lblTotalBookings', 'backend', 'Label / Total bookings', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Total bookings', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'lblTotalExtras', 'backend', 'Label / Total extras', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Total extras', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'lblPricesSavedTitle', 'backend', 'Label / Prices saved', 'script', '2016-01-11 03:17:24');
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Prices saved', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'lblPricesSavedDesc', 'backend', 'Label / Prices saved', 'script', '2016-01-11 03:17:53');
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'All prices have been deleted.', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'lblDiscountCode', 'backend', 'Label / Discount code', 'script', '2016-03-11 05:13:55');
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Discount code', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'btnApply', 'backend', 'Button / Apply', 'script', '2016-03-11 05:20:06');
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Apply', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'btnRemove', 'backend', 'Button / Remove', 'script', '2016-03-11 05:20:29');
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Remove', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'front_field_required', 'frontend', 'Label / This field is required.', 'script', '2016-07-05 08:24:08');
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'This field is required.', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'front_booking_success', 'backend', 'Frontend / Booking success', 'script', '2015-03-20 11:37:44');
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Your reservation has been successfully sent to the administrator.', 'script');


INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'menuSettings', 'backend', 'Menu / Settings', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Settings', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'settingsTabBookings', 'backend', 'Tab Bookings', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Bookings', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'settingsTabPayments', 'backend', 'Tab Payments', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Payments', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'settingsTabBookingForm', 'backend', 'Tab Booking Form', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Booking Form', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'settingsTabNotifications', 'backend', 'Tab Notifications', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Notifications', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'settingsTabTerms', 'backend', 'Tab Terms & Conditions', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Terms & Conditions', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'script_name', 'backend', 'Car Park Booking', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Car Park Booking', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'error_titles_ARRAY_AS09', 'arrays', 'error_titles_ARRAY_AS09', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Parking Spaces', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'error_bodies_ARRAY_AS09', 'arrays', 'error_bodies_ARRAY_AS09', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Below you can see list of available parking space types. Add as many space types as you need.', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'error_titles_ARRAY_AS10', 'arrays', 'error_titles_ARRAY_AS10', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Add new space', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'error_bodies_ARRAY_AS10', 'arrays', 'error_bodies_ARRAY_AS10', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Add space type name and description. You can set different number of available parking spaces for different periods during the year. For example you can create a space type with 100 spaces for 1st Jan - 31 May, and then during the summer season 1st June - 31th Aug you can set different amount of available spaces for this same type.', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'error_titles_ARRAY_AS11', 'arrays', 'error_titles_ARRAY_AS11', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Update space', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'error_bodies_ARRAY_AS11', 'arrays', 'error_bodies_ARRAY_AS11', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'You can make changes on the form below and click "Save" button to update space information.', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'error_titles_ARRAY_AP09', 'arrays', 'error_titles_ARRAY_AP09', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Prices', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'error_bodies_ARRAY_AP09', 'arrays', 'error_bodies_ARRAY_AP09', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'For each parking space you can define different periods and prices. Add as many price variations as you need.', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'btnAddPrice', 'backend', 'Button / Add price', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Add price', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'lblFieldPriceInvalid', 'backend', 'Error / Please enter a valid price.', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Please enter a valid price.', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'btnOk', 'backend', 'Button / OK', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'OK', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'error_titles_ARRAY_AP10', 'arrays', 'error_titles_ARRAY_AP10', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Discounts', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'error_bodies_ARRAY_AP10', 'arrays', 'error_bodies_ARRAY_AP10', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'You can create different discounts based on the length of the booking. Select parking space type and one of its available periods. Then add booking length range (minimum and maximum days) and set daily price. All bookings that fit the booking length range for the selected period will be priced based on the daily price entered.', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'btnAddDiscount', 'backend', 'Button / Add discount', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Add discount', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'lblFieldRequired', 'backend', 'Error / This field is required.', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'This field is required.', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'prices_invalid_input', 'backend', 'Label / The price value cannot be greater than 99999999999999.99', 'script', '2018-11-19 07:06:08');
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjBaseField', '::LOCALE::', 'title', 'The price value cannot be greater than 99999999999999.99', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'prices_invalid_price', 'backend', 'Label / Please enter a valid price.', 'script', '2018-11-19 07:16:00');
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjBaseField', '::LOCALE::', 'title', 'Please enter a valid price.', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'extra_name', 'backend', 'Label / Name', 'script', '2018-11-19 07:06:08');
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjBaseField', '::LOCALE::', 'title', 'Name', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'extra_description', 'backend', 'Label / Description', 'script', '2018-11-19 07:06:08');
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjBaseField', '::LOCALE::', 'title', 'Description', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'extra_price', 'backend', 'Label / Price', 'script', '2018-11-19 07:06:08');
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjBaseField', '::LOCALE::', 'title', 'Price', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'extra_type', 'backend', 'Label / Type', 'script', '2018-11-19 07:06:08');
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjBaseField', '::LOCALE::', 'title', 'Type', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'extra_count', 'backend', 'Label / Count', 'script', '2018-11-19 07:06:08');
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjBaseField', '::LOCALE::', 'title', 'Count', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'label_extra_per', 'backend', 'Label / Per', 'script', '2018-11-19 07:06:08');
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjBaseField', '::LOCALE::', 'title', 'Per', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, '_price_based_on_ARRAY_Day', 'arrays', '_price_based_on_ARRAY_Day', 'script', '2018-11-19 07:06:08');
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjBaseField', '::LOCALE::', 'title', 'Day', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, '_price_based_on_ARRAY_Night', 'arrays', '_price_based_on_ARRAY_Night', 'script', '2018-11-19 07:06:08');
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjBaseField', '::LOCALE::', 'title', 'Night', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, '_price_based_on_ARRAY_24Hour', 'arrays', '_price_based_on_ARRAY_24Hour', 'script', '2018-11-19 07:06:08');
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjBaseField', '::LOCALE::', 'title', '24 Hour', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, '_booking_statuses_ARRAY_confirmed', 'arrays', '_booking_statuses_ARRAY_confirmed', 'script', '2018-11-19 07:06:08');
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjBaseField', '::LOCALE::', 'title', 'Confirmed', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, '_booking_statuses_ARRAY_pending', 'arrays', '_booking_statuses_ARRAY_pending', 'script', '2018-11-19 07:06:08');
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjBaseField', '::LOCALE::', 'title', 'Pending', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, '_booking_statuses_ARRAY_cancelled', 'arrays', '_booking_statuses_ARRAY_cancelled', 'script', '2018-11-19 07:06:08');
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjBaseField', '::LOCALE::', 'title', 'Cancelled', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'opt_o_payment_disable', 'backend', 'Options / Disable payments', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Disable payments', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'opt_o_payment_disable_text', 'backend', 'Options / Disable payments', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Select \'Yes\' if you want to disable payments and only collect booking details', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'error_titles_ARRAY_AO24', 'arrays', 'error_titles_ARRAY_AO24', 'script', '2015-03-20 11:37:44');
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Booking form', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'error_titles_ARRAY_AO25', 'arrays', 'error_titles_ARRAY_AO25', 'script', '2015-03-20 11:37:44');
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Confirmation', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'error_titles_ARRAY_AO26', 'arrays', 'error_titles_ARRAY_AO26', 'script', '2015-03-20 11:37:44');
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Terms and Confirmations', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'error_bodies_ARRAY_AO24', 'arrays', 'error_bodies_ARRAY_AO24', 'script', '2015-03-20 11:37:44');
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Choose the fields that should be available on the booking form.', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'error_bodies_ARRAY_AO25', 'arrays', 'error_bodies_ARRAY_AO25', 'script', '2015-03-20 11:37:44');
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Email notifications will be sent to people who make a reservation after reservation form is completed or/and payment is made. If you leave subject field blank no email will be sent.', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'error_bodies_ARRAY_AO26', 'arrays', 'error_bodies_ARRAY_AO26', 'script', '2015-03-20 11:37:44');
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Enter booking terms and conditions.', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'error_titles_ARRAY_AO27', 'arrays', 'error_titles_ARRAY_AO27', 'script', '2015-03-20 11:37:44');
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Payments', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'error_bodies_ARRAY_AO27', 'arrays', 'error_bodies_ARRAY_AO27', 'script', '2015-03-20 11:37:44');
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'You can acitve/deactive any payment methods by click on specific payment method.', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'script_required_field', 'backend', 'Label / Offline Payment Methods', 'script', '2015-03-20 11:37:44');
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'This field is required', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'opt_o_allow_cash', 'backend', 'Label / Allow Cash payments', 'script', '2015-03-20 11:37:44');
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Allow Cash payments', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'opt_o_allow_bank', 'backend', 'Label / Allow bank transfer', 'script', '2015-03-20 11:37:44');
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Provide Bank account details for wire transfers', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'opt_o_allow_cash_text', 'backend', 'Label / Allow Cash payments', 'script', '2015-03-20 11:37:44');
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', '', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'opt_o_allow_bank_text', 'backend', 'Label / Allow bank transfer', 'script', '2015-03-20 11:37:44');
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', '', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'opt_o_bank_account', 'backend', 'Label / Bank account', 'script', '2015-03-20 11:37:44');
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Bank account', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'opt_payment_label', 'backend', 'Label / Label', 'script', '2015-03-20 11:37:44');
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Label', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'notifications_main_title', 'backend', 'Notifications', 'script', '2015-03-20 11:37:44');
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Notifications', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'notifications_main_subtitle', 'backend', 'Notifications (sub-title)', 'script', '2015-03-20 11:37:44');
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Automated messages are sent both to client and administrator on specific events. Select message type to edit it - enable/disable or just change message text. For SMS notifications you need to enable SMS service. See more <a href=\"https://www.phpjabbers.com/web-sms/\" target=\"_blank\">here</a>.', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'notifications_recipient', 'backend', 'Notifications / Recipient', 'script', '2015-03-20 11:37:44');
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Recipient', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'notifications_tokens_note', 'backend', 'Notifications / Tokens (note)', 'script', '2015-03-20 11:37:44');
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Personalize the message by including any of the available tokens and it will be replaced with corresponding data.', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'notifications_tokens', 'backend', 'Notifications / Tokens', 'script', '2015-03-20 11:37:44');
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Available tokens:', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'recipients_ARRAY_client', 'arrays', 'Recipients / Client', 'script', '2015-03-20 11:37:44');
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Client', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'recipients_ARRAY_admin', 'arrays', 'Recipients / Administrator', 'script', '2015-03-20 11:37:44');
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Administrator', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'recipient_admin_note', 'backend', 'Recipients / Administrator (note)', 'script', '2015-03-20 11:37:44');
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Go to <a href=\"index.php?controller=pjBaseUsers&action=pjActionIndex\">Users menu</a> and edit each administrator profile to select if they should receive \"Admin notifications\" or not.', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'opt_o_email_body_text', 'backend', 'Options / Email body text', 'script', '2015-03-20 11:37:44');
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', '<div class=\"col-xs-12\">
<div><small>{Title} - customer title;</small></div>
<div><small>{Name} - customer name;</small></div>
<div><small>{Phone} - customer phone number;</small></div>
<div><small>{Email} - customer e-mail address;</small></div>
<div><small>{Country} - country;</small></div>
<div><small>{City} - city;</small></div>
<div><small>{State} - state;</small></div>
<div><small>{Zip} - zip code;</small></div>
<div><small>{Address} - address;</small></div>
<div><small>{Company} - company;</small></div>
<div><small>{Notes} - additional notes;</small></div>
<div><small>{RegNo} - registration no;</small></div>
<div><small>{Make} - make;</small></div>
<div><small>{Model} - model;</small></div>
<div><small>{DateFrom} - booking start date;</small></div>
<div><small>{DateTo} - booking end date;</small></div>
<div><small>{Space} - space;</small></div>
<div><small>{Extras} - extras;</small></div>
<div><small>{BookingID} - booking ID;</small></div>
<div><small>{UniqueID} - booking UUID;</small></div>
<div><small>{Deposit} - deposit amount;</small></div>
<div><small>{Total} - total amount;</small></div>
<div><small>{Tax} - tax amount;</small></div>
<div><small>{PaymentMethod} - selected payment method;</small></div>
<div><small>{CCType} - CC type;</small></div>
<div><small>{CCNum} - CC number;</small></div>
<div><small>{CCExp} - CC expire;</small></div>
<div><small>{CCSec} - CC CVC;</small></div>
<div><small>{CancelURL} - link for booking cancellation;</small></div>
 </div>', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'notifications_ARRAY_client_email_confirmation', 'arrays', 'Notifications / Client email confirmation', 'script', '2015-03-20 11:37:44');
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Send confirmation email', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'notifications_ARRAY_client_email_payment', 'arrays', 'Notifications / Client email payment', 'script', '2015-03-20 11:37:44');
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Send payment confirmation email', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'notifications_ARRAY_client_email_cancel', 'arrays', 'Notifications / Client email cancel', 'script', '2015-03-20 11:37:44');
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Send cancellation email', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'notifications_ARRAY_admin_email_confirmation', 'arrays', 'Notifications / Admin email confirmation', 'script', '2015-03-20 11:37:44');
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Send confirmation email', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'notifications_ARRAY_admin_email_payment', 'arrays', 'Notifications / Admin email payment', 'script', '2015-03-20 11:37:44');
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Send payment confirmation email', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'notifications_ARRAY_admin_email_cancel', 'arrays', 'Notifications / Admin email cancel', 'script', '2015-03-20 11:37:44');
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Send cancellation email', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'notifications_titles_ARRAY_client_email_confirmation', 'arrays', 'Notifications / Client email confirmation (title)', 'script', '2015-03-20 11:37:44');
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Booking Confirmation email sent to Client', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'notifications_titles_ARRAY_client_email_payment', 'arrays', 'Notifications / Client email payment (title)', 'script', '2015-03-20 11:37:44');
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Payment Confirmation email sent to Client', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'notifications_titles_ARRAY_client_email_cancel', 'arrays', 'Notifications / Client email cancel (title)', 'script', '2015-03-20 11:37:44');
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Booking Cancellation email sent to Client', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'notifications_titles_ARRAY_admin_email_confirmation', 'arrays', 'Notifications / Admin email confirmation (title)', 'script', '2015-03-20 11:37:44');
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'New Booking Received email sent to Admin', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'notifications_titles_ARRAY_admin_email_payment', 'arrays', 'Notifications / Admin email payment (title)', 'script', '2015-03-20 11:37:44');
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Payment Confirmation email sent to Admin', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'notifications_titles_ARRAY_admin_email_cancel', 'arrays', 'Notifications / Admin email cancel (title)', 'script', '2015-03-20 11:37:44');
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Cancellation email sent to Admin', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'notifications_subtitles_ARRAY_client_email_confirmation', 'arrays', 'Notifications / Client email confirmation (sub-title)', 'script', '2015-03-20 11:37:44');
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'This email is sent to the client when a new reservation is made.', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'notifications_subtitles_ARRAY_client_email_payment', 'arrays', 'Notifications / Client email payment (sub-title)', 'script', '2015-03-20 11:37:44');
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'This email is sent to the client when a new payment is made.', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'notifications_subtitles_ARRAY_client_email_cancel', 'arrays', 'Notifications / Client email cancel (sub-title)', 'script', '2015-03-20 11:37:44');
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'This email is sent to client when cancel the reservation.', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'notifications_subtitles_ARRAY_admin_email_confirmation', 'arrays', 'Notifications / Admin email confirmation (sub-title)', 'script', '2015-03-20 11:37:44');
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'This email is sent to the administrator when a new reservation is made.', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'notifications_subtitles_ARRAY_admin_email_payment', 'arrays', 'Notifications / Admin email payment (sub-title)', 'script', '2015-03-20 11:37:44');
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'This email is sent to the administrator when a new payment is made.', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'notifications_subtitles_ARRAY_admin_email_cancel', 'arrays', 'Notifications / Admin email cancel (sub-title)', 'script', '2015-03-20 11:37:44');
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'This email is sent to the administrator when client cancel the booking.', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'notifications_subject', 'backend', 'Subject', 'script', '2015-03-20 11:37:44');
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Subject', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'notifications_message', 'backend', 'Message', 'script', '2015-03-20 11:37:44');
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Message', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'notifications_is_active', 'backend', 'Send this message', 'script', '2015-03-20 11:37:44');
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Send this message', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'notifications_sms_na', 'backend', 'SMS not available', 'script', '2015-03-20 11:37:44');
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'SMS notifications are currently not available for your website. See details', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'notifications_sms_na_desc', 'backend', 'Label / To use SMS notification, please add you SMS key', 'script', '2015-03-20 11:37:44');
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'To use SMS notification, please add you SMS key', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'notifications_sms_na_here', 'backend', 'here', 'script', '2015-03-20 11:37:44');
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'here', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'notifications_send', 'backend', 'Notifications / Send', 'script', '2015-03-20 11:37:44');
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Send', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'notifications_do_not_send', 'backend', 'Notifications / Do not send', 'script', '2015-03-20 11:37:44');
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Do not send', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'notifications_status', 'backend', 'Notifications / Status', 'script', '2015-03-20 11:37:44');
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Status', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'notifications_msg_to_client', 'backend', 'Notifications / Messages sent to Clients', 'script', '2015-03-20 11:37:44');
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Messages sent to Clients', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'notifications_msg_to_admin', 'backend', 'Notifications / Messages sent to Admin', 'script', '2015-03-20 11:37:44');
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Messages sent to Admin', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'notifications_msg_to_default', 'backend', 'Notifications / Messages sent to Default', 'script', '2015-03-20 11:37:44');
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Messages sent', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'notifications_ARRAY_client_sms_confirmation', 'arrays', 'Notifications / Booking confirmation SMS', 'script', '2015-03-20 11:37:44');
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Booking confirmation SMS', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'notifications_ARRAY_admin_sms_confirmation', 'arrays', 'Notifications / Booking confirmation SMS', 'script', '2015-03-20 11:37:44');
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Booking confirmation SMS', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'notifications_ARRAY_admin_sms_payment', 'arrays', 'Notifications / Payment confirmation SMS', 'script', '2015-03-20 11:37:44');
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Payment confirmation SMS', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'notifications_titles_ARRAY_client_sms_confirmation', 'arrays', 'Notifications / Client sms confirmation (title)', 'script', '2015-03-20 11:37:44');
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Booking Confirmation SMS to Client', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'notifications_subtitles_ARRAY_client_sms_confirmation', 'arrays', 'Notifications / Client sms confirmation (sub-title)', 'script', '2015-03-20 11:37:44');
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'This SMS is sent to client when a booking is made.', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'notifications_titles_ARRAY_admin_sms_confirmation', 'arrays', 'Notifications / Admin sms confirmation (title)', 'script', '2015-03-20 11:37:44');
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Booking Confirmation SMS to Admin', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'notifications_subtitles_ARRAY_admin_sms_confirmation', 'arrays', 'Notifications / Client sms confirmation (sub-title)', 'script', '2015-03-20 11:37:44');
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'This SMS is sent to administrator when a booking is made.', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'notifications_titles_ARRAY_admin_sms_payment', 'arrays', 'Notifications / Admin sms confirmation (title)', 'script', '2015-03-20 11:37:44');
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Payment Confirmation SMS to Admin', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'notifications_subtitles_ARRAY_admin_sms_payment', 'arrays', 'Notifications / Client sms confirmation (sub-title)', 'script', '2015-03-20 11:37:44');
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'This SMS is sent to administrator when a payment is made for a new booking.', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'tabBookings', 'backend', 'Label / Bookings', 'script', '2015-03-20 11:37:44');
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Bookings', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'advance_search', 'backend', 'Label / Advance Search', 'script', '2015-03-20 11:37:44');
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Advance Search', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'label_to', 'backend', 'Label / to', 'script', '2015-03-20 11:37:44');
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'to', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'error_titles_ARRAY_ABK09', 'arrays', 'error_titles_ARRAY_ABK09', 'script', '2015-03-20 11:37:44');
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Booking failed to add.', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'error_bodies_ARRAY_ABK09', 'arrays', 'error_bodies_ARRAY_ABK09', 'script', '2015-03-20 11:37:44');
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Duplicated Booking ID.', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'error_titles_ARRAY_ABK10', 'arrays', 'error_titles_ARRAY_ABK10', 'script', '2015-03-20 11:37:44');
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Booking failed to update.', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'error_bodies_ARRAY_ABK10', 'arrays', 'error_bodies_ARRAY_ABK10', 'script', '2015-03-20 11:37:44');
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Duplicated Booking ID.', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'existing_uuid', 'backend', 'Label / Booking ID already existed', 'script', '2015-03-20 11:37:44');
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Booking ID already existed', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'booking_invalid_datetime_from', 'backend', 'Label / Date/time from must be lesser than date/time to', 'script', '2015-03-20 11:37:44');
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', '"From" date and time must precede "To" date and time.', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'booking_invalid_datetime_to', 'backend', 'Label / Date/time to must be greater than date/time from', 'script', '2015-03-20 11:37:44');
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', '"From" date and time must precede "To" date and time.', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'script_online_payment_gateway', 'backend', 'Label / Online payment gateway', 'script', '2015-03-20 11:37:44');
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Online payment gateway', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'script_offline_payment', 'backend', 'Label / Offline payment', 'script', '2015-03-20 11:37:44');
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Offline payment', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'lblPersonalDetails', 'backend', 'Label / Personal details', 'script', '2015-03-20 11:37:44');
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Personal details', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'lblVehicleDetails', 'backend', 'Label / Vehicle details', 'script', '2015-03-20 11:37:44');
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Vehicle details', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'lblEmailInvalid', 'backend', 'Label / Email is invalid.', 'script', '2015-03-20 11:37:44');
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Email is invalid.', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'lblDiscountCodeInvalid', 'backend', 'Label / Discount code is invalid.', 'script', '2015-03-20 11:37:44');
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Discount code is invalid.', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'booking_confirmation', 'backend', 'Bookings / Email confirmation', 'script', '2015-03-20 11:37:44');
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Email confirmation', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'booking_c_email', 'backend', 'Email / Email', 'script', '2015-03-20 11:37:44');
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Email', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'booking_subject', 'backend', 'Email / Subject', 'script', '2015-03-20 11:37:44');
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Subject', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'booking_message', 'backend', 'Email / Message', 'script', '2015-03-20 11:37:44');
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Message', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'lblEmailNotificationNotSet', 'backend', 'Email / Email notificaton has not been set', 'script', '2015-03-20 11:37:44');
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Email notificaton has not been set', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'label_today', 'backend', 'Label / Today', 'script', '2015-03-20 11:37:44');
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Today', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'lblDashTotalBookingToday', 'backend', 'Label / Total booking today', 'script', '2015-03-20 11:37:44');
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Total <strong>%s</strong> booking today', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'lblDashTotalBookingsToday', 'backend', 'Label / Total booking today', 'script', '2015-03-20 11:37:44');
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Total <strong>%s</strong> bookings today', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'lblDashTotalComingToday', 'backend', 'Label / Total coming today', 'script', '2015-03-20 11:37:44');
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Total <strong>%s</strong> coming today', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'lblDashTotalLeavingToday', 'backend', 'Label / Total leaving today', 'script', '2015-03-20 11:37:44');
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Total <strong>%s</strong> leaving today', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'lblDashViewAll', 'backend', 'Label / View all', 'script', '2015-03-20 11:37:44');
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'View all', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'lblInstallLanguageConfig', 'backend', 'Label / Language configuration', 'script', '2015-03-20 11:37:44');
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Language configuration', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'lblInstallCode', 'backend', 'Label / Install Code', 'script', '2015-03-20 11:37:44');
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Install Code', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'lblInstallCodeDesc', 'backend', 'Label / Copy the code below and put it on your web page. It will show the front end booking engine. ', 'script', '2015-03-20 11:37:44');
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Copy the code below and put it on your web page. It will show the front end booking engine. ', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'error_titles_ARRAY_AO40', 'arrays', 'error_titles_ARRAY_AO40', 'script', '2015-03-20 11:37:44');
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Preview front end', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'error_bodies_ARRAY_AO40', 'arrays', 'error_bodies_ARRAY_AO40', 'script', '2015-03-20 11:37:44');
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'To put the booking engine on your website go to <a href=\"index.php?controller=pjAdminOptions&action=pjActionInstall\">Install</a> page.', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'script_change_labels', 'backend', 'Label / Change Labels', 'script', '2015-03-20 11:37:44');
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Change Labels', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'lblChooseTheme', 'backend', 'Label / Choose color theme', 'script', '2015-03-20 11:37:44');
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Choose color theme', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'script_preview_your_website', 'backend', 'Label / Open in new window', 'script', '2015-03-20 11:37:44');
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Open in new window', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'script_install_your_website', 'backend', 'Label / Install your website', 'script', '2015-03-20 11:37:44');
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Install your website', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'front_validate_captcha', 'frontend', 'Frontend / Validate: Captcha', 'script', '2015-03-20 11:37:44');
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Captcha is required', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'front_validate_captcha_remote', 'frontend', 'Frontend / Validate: Captcha remote', 'script', '2015-03-20 11:37:44');
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Captcha doesn\'t match', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'front_entry_datetime_invalid', 'frontend', 'Label / Entry date & time is invalid', 'script', '2015-03-20 11:37:44');
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Entry date & time is invalid', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'front_exit_datetime_invalid', 'frontend', 'Label / Exit date & time is invalid', 'script', '2015-03-20 11:37:44');
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Exit date & time is invalid', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'pjAdmin_pjActionIndex', 'backend', 'pjAdmin_pjActionIndex', 'script', '2015-03-20 11:37:44');
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Dashboard', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'pjAdminBookings', 'backend', 'pjAdminBookings', 'script', '2015-03-20 11:37:44');
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Bookings Menu', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'pjAdminBookings_pjActionIndex', 'backend', 'pjAdminBookings_pjActionIndex', 'script', '2015-03-20 11:37:44');
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Bookings List', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'pjAdminBookings_pjActionCreate', 'backend', 'pjAdminBookings_pjActionCreate', 'script', '2015-03-20 11:37:44');
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Add bookings', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'pjAdminBookings_pjActionUpdate', 'backend', 'pjAdminBookings_pjActionUpdate', 'script', '2015-03-20 11:37:44');
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Update bookings', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'pjAdminBookings_pjActionDeleteBooking', 'backend', 'pjAdminBookings_pjActionDeleteBooking', 'script', '2015-03-20 11:37:44');
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Delete single booking', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'pjAdminBookings_pjActionDeleteBookingBulk', 'backend', 'pjAdminBookings_pjActionDeleteBookingBulk', 'script', '2015-03-20 11:37:44');
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Delele multiple bookings', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'pjAdminBookings_pjActionExportBookings', 'backend', 'pjAdminBookings_pjActionExportBookings', 'script', '2015-03-20 11:37:44');
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Export bookings', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'pjAdminSpaces', 'backend', 'pjAdminSpaces', 'script', '2015-03-20 11:37:44');
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Spaces Menu', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'pjAdminSpaces_pjActionIndex', 'backend', 'pjAdminSpaces_pjActionIndex', 'script', '2015-03-20 11:37:44');
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Spaces List', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'pjAdminSpaces_pjActionCreate', 'backend', 'pjAdminSpaces_pjActionCreate', 'script', '2015-03-20 11:37:44');
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Add space', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'pjAdminSpaces_pjActionUpdate', 'backend', 'pjAdminSpaces_pjActionUpdate', 'script', '2015-03-20 11:37:44');
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Update space', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'pjAdminSpaces_pjActionDelete', 'backend', 'pjAdminSpaces_pjActionDelete', 'script', '2015-03-20 11:37:44');
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Delete single space', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'pjAdminSpaces_pjActionDeleteBulk', 'backend', 'pjAdminSpaces_pjActionDeleteBulk', 'script', '2015-03-20 11:37:44');
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Delete mulitple spaces', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'pjAdminPrices', 'backend', 'pjAdminPrices', 'script', '2015-03-20 11:37:44');
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Prices Menu', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'pjAdminPrices_pjActionIndex', 'backend', 'pjAdminPrices_pjActionIndex', 'script', '2015-03-20 11:37:44');
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Regular', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'pjAdminPrices_pjActionDiscount', 'backend', 'pjAdminPrices_pjActionDiscount', 'script', '2015-03-20 11:37:44');
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Discounts', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'pjAdminExtras', 'backend', 'pjAdminExtras', 'script', '2015-03-20 11:37:44');
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Extras Menu', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'pjAdminExtras_pjActionIndex', 'backend', 'pjAdminExtras_pjActionIndex', 'script', '2015-03-20 11:37:44');
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Extras List', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'pjAdminExtras_pjActionCreate', 'backend', 'pjAdminExtras_pjActionCreate', 'script', '2015-03-20 11:37:44');
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Add extra', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'pjAdminExtras_pjActionUpdate', 'backend', 'pjAdminExtras_pjActionUpdate', 'script', '2015-03-20 11:37:44');
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Update extra', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'pjAdminExtras_pjActionDelete', 'backend', 'pjAdminExtras_pjActionDelete', 'script', '2015-03-20 11:37:44');
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Delete single extra', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'pjAdminExtras_pjActionDeleteBulk', 'backend', 'pjAdminExtras_pjActionDeleteBulk', 'script', '2015-03-20 11:37:44');
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Delete multiple extras', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'pjAdminReports_pjActionIndex', 'backend', 'pjAdminReports_pjActionIndex', 'script', '2015-03-20 11:37:44');
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Reports Menu', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'pjAdminOptions', 'backend', 'pjAdminOptions', 'script', '2015-03-20 11:37:44');
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Options Menu', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'pjAdminOptions_pjActionBooking', 'backend', 'pjAdminOptions_pjActionBooking', 'script', '2015-03-20 11:37:44');
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Bookings', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'pjPayments_pjActionIndex', 'backend', 'pjPayments_pjActionIndex', 'script', '2015-03-20 11:37:44');
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Payments', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'pjAdminOptions_pjActionBookingForm', 'backend', 'pjAdminOptions_pjActionBookingForm', 'script', '2015-03-20 11:37:44');
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Booking Form', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'pjAdminOptions_pjActionTerm', 'backend', 'pjAdminOptions_pjActionTerm', 'script', '2015-03-20 11:37:44');
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Terms', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'pjAdminOptions_pjActionNotifications', 'backend', 'pjAdminOptions_pjActionNotifications', 'script', '2015-03-20 11:37:44');
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Notifications', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'pjAdminOptions_pjActionPreview', 'backend', 'pjAdminOptions_pjActionPreview', 'script', '2015-03-20 11:37:44');
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Preview Menu', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'pjAdminOptions_pjActionInstall', 'backend', 'pjAdminOptions_pjActionInstall', 'script', '2015-03-20 11:37:44');
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Install Menu', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'lblInvalidDateRange', 'backend', 'lblInvalidDateRange', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjBaseField', '::LOCALE::', 'title', '"From" date must precede "To" date.', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'lblDuplicatedPeriod', 'backend', 'lblDuplicatedPeriod', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjBaseField', '::LOCALE::', 'title', 'The added periods are overlapping. Please check again!', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'front_err_ARRAY_109', 'arrays', 'front_err_ARRAY_109', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjBaseField', '::LOCALE::', 'title', 'Form data is missing.', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'front_err_ARRAY_110', 'arrays', 'front_err_ARRAY_110', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjBaseField', '::LOCALE::', 'title', 'Captcha is not correct.', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'front_err_ARRAY_112', 'arrays', 'front_err_ARRAY_112', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjBaseField', '::LOCALE::', 'title', 'Missing, empty or invalid form data. Please check again the field %s.', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'front_err_ARRAY_119', 'arrays', 'front_err_ARRAY_119', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjBaseField', '::LOCALE::', 'title', 'The booking could not be saved correctly.', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'front_err_ARRAY_113', 'arrays', 'front_err_ARRAY_113', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjBaseField', '::LOCALE::', 'title', 'Please correct your email address.', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'opt_o_cancel_page', 'backend', 'Option / Cancel URL', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjBaseField', '::LOCALE::', 'title', 'Cancel booking page', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'option_themes_ARRAY_1', 'arrays', 'option_themes_ARRAY_1', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjBaseField', '::LOCALE::', 'title', 'Theme 1', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'option_themes_ARRAY_2', 'arrays', 'option_themes_ARRAY_2', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjBaseField', '::LOCALE::', 'title', 'Theme 2', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'option_themes_ARRAY_3', 'arrays', 'option_themes_ARRAY_3', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjBaseField', '::LOCALE::', 'title', 'Theme 3', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'option_themes_ARRAY_4', 'arrays', 'option_themes_ARRAY_4', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjBaseField', '::LOCALE::', 'title', 'Theme 4', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'option_themes_ARRAY_5', 'arrays', 'option_themes_ARRAY_5', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjBaseField', '::LOCALE::', 'title', 'Theme 5', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'option_themes_ARRAY_6', 'arrays', 'option_themes_ARRAY_6', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjBaseField', '::LOCALE::', 'title', 'Theme 6', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'option_themes_ARRAY_7', 'arrays', 'option_themes_ARRAY_7', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjBaseField', '::LOCALE::', 'title', 'Theme 7', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'option_themes_ARRAY_8', 'arrays', 'option_themes_ARRAY_8', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjBaseField', '::LOCALE::', 'title', 'Theme 8', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'option_themes_ARRAY_9', 'arrays', 'option_themes_ARRAY_9', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjBaseField', '::LOCALE::', 'title', 'Theme 9', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'option_themes_ARRAY_10', 'arrays', 'option_themes_ARRAY_10', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjBaseField', '::LOCALE::', 'title', 'Theme 10', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'lblInstallTheme', 'backend', 'lblInstallTheme', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjBaseField', '::LOCALE::', 'title', 'Choose theme', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'front_ip_address_blocked', 'frontend', 'Label / Your IP address was blocked.', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjBaseField', '::LOCALE::', 'title', 'Your IP address was blocked.', 'script');


INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'front_date_night_range', 'frontend', 'Label / Date range', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', '%u nights from %1s to %2s', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'front_date_night_range_singluar', 'frontend', 'Label / Date range', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', '%u night from %1s to %2s', 'script');

INSERT INTO `carpark_plugin_base_fields` VALUES (NULL, 'front_rental_nights', 'frontend', 'Label / Rental nights', 'script', NULL);
SET @id := (SELECT LAST_INSERT_ID());
INSERT INTO `carpark_plugin_base_multi_lang` VALUES (NULL, @id, 'pjField', '::LOCALE::', 'title', 'Rental nights', 'script');


INSERT INTO `carpark_plugin_auth_permissions` (`id`, `parent_id`, `key`) VALUES (NULL, NULL, 'pjAdmin_pjActionIndex');
INSERT INTO `carpark_plugin_auth_permissions` (`id`, `parent_id`, `key`) VALUES (NULL, NULL, 'pjAdminBookings');
SET @level_1_id := (SELECT LAST_INSERT_ID());

  INSERT INTO `carpark_plugin_auth_permissions` (`id`, `parent_id`, `key`) VALUES (NULL, @level_1_id, 'pjAdminBookings_pjActionIndex');
  SET @level_2_id := (SELECT LAST_INSERT_ID());
  
    INSERT INTO `carpark_plugin_auth_permissions` (`id`, `parent_id`, `key`) VALUES (NULL, @level_2_id, 'pjAdminBookings_pjActionCreate');
    INSERT INTO `carpark_plugin_auth_permissions` (`id`, `parent_id`, `key`) VALUES (NULL, @level_2_id, 'pjAdminBookings_pjActionUpdate');
    INSERT INTO `carpark_plugin_auth_permissions` (`id`, `parent_id`, `key`) VALUES (NULL, @level_2_id, 'pjAdminBookings_pjActionDeleteBooking');
    INSERT INTO `carpark_plugin_auth_permissions` (`id`, `parent_id`, `key`) VALUES (NULL, @level_2_id, 'pjAdminBookings_pjActionDeleteBookingBulk');

  INSERT INTO `carpark_plugin_auth_permissions` (`id`, `parent_id`, `key`) VALUES (NULL, @level_1_id, 'pjAdminBookings_pjActionExportBookings');

INSERT INTO `carpark_plugin_auth_permissions` (`id`, `parent_id`, `key`) VALUES (NULL, NULL, 'pjAdminSpaces');
SET @level_1_id := (SELECT LAST_INSERT_ID());

  INSERT INTO `carpark_plugin_auth_permissions` (`id`, `parent_id`, `key`) VALUES (NULL, @level_1_id, 'pjAdminSpaces_pjActionIndex');
  SET @level_2_id := (SELECT LAST_INSERT_ID());

    INSERT INTO `carpark_plugin_auth_permissions` (`id`, `parent_id`, `key`) VALUES (NULL, @level_2_id, 'pjAdminSpaces_pjActionCreate');
    INSERT INTO `carpark_plugin_auth_permissions` (`id`, `parent_id`, `key`) VALUES (NULL, @level_2_id, 'pjAdminSpaces_pjActionUpdate');
    INSERT INTO `carpark_plugin_auth_permissions` (`id`, `parent_id`, `key`) VALUES (NULL, @level_2_id, 'pjAdminSpaces_pjActionDelete');
    INSERT INTO `carpark_plugin_auth_permissions` (`id`, `parent_id`, `key`) VALUES (NULL, @level_2_id, 'pjAdminSpaces_pjActionDeleteBulk');
    
  INSERT INTO `carpark_plugin_auth_permissions` (`id`, `parent_id`, `key`) VALUES (NULL, @level_1_id, 'pjAdminPrices');
  SET @level_2_id := (SELECT LAST_INSERT_ID());
		
	INSERT INTO `carpark_plugin_auth_permissions` (`id`, `parent_id`, `key`) VALUES (NULL, @level_2_id, 'pjAdminPrices_pjActionIndex');
	INSERT INTO `carpark_plugin_auth_permissions` (`id`, `parent_id`, `key`) VALUES (NULL, @level_2_id, 'pjAdminPrices_pjActionDiscount');
    
INSERT INTO `carpark_plugin_auth_permissions` (`id`, `parent_id`, `key`) VALUES (NULL, NULL, 'pjAdminExtras');
SET @level_1_id := (SELECT LAST_INSERT_ID());

  INSERT INTO `carpark_plugin_auth_permissions` (`id`, `parent_id`, `key`) VALUES (NULL, @level_1_id, 'pjAdminExtras_pjActionIndex');
  SET @level_2_id := (SELECT LAST_INSERT_ID());

    INSERT INTO `carpark_plugin_auth_permissions` (`id`, `parent_id`, `key`) VALUES (NULL, @level_2_id, 'pjAdminExtras_pjActionCreate');
    INSERT INTO `carpark_plugin_auth_permissions` (`id`, `parent_id`, `key`) VALUES (NULL, @level_2_id, 'pjAdminExtras_pjActionUpdate');
    INSERT INTO `carpark_plugin_auth_permissions` (`id`, `parent_id`, `key`) VALUES (NULL, @level_2_id, 'pjAdminExtras_pjActionDelete');
    INSERT INTO `carpark_plugin_auth_permissions` (`id`, `parent_id`, `key`) VALUES (NULL, @level_2_id, 'pjAdminExtras_pjActionDeleteBulk');
    
INSERT INTO `carpark_plugin_auth_permissions` (`id`, `parent_id`, `key`) VALUES (NULL, NULL, 'pjAdminReports_pjActionIndex');


INSERT INTO `carpark_plugin_auth_permissions` (`id`, `parent_id`, `key`) VALUES (NULL, NULL, 'pjAdminOptions');
SET @level_1_id := (SELECT LAST_INSERT_ID());

  INSERT INTO `carpark_plugin_auth_permissions` (`id`, `parent_id`, `key`) VALUES (NULL, @level_1_id, 'pjAdminOptions_pjActionBooking'); 
  INSERT INTO `carpark_plugin_auth_permissions` (`id`, `parent_id`, `key`) VALUES (NULL, @level_1_id, 'pjPayments_pjActionIndex');
  INSERT INTO `carpark_plugin_auth_permissions` (`id`, `parent_id`, `key`) VALUES (NULL, @level_1_id, 'pjAdminOptions_pjActionBookingForm');
  INSERT INTO `carpark_plugin_auth_permissions` (`id`, `parent_id`, `key`) VALUES (NULL, @level_1_id, 'pjAdminOptions_pjActionNotifications'); 
  INSERT INTO `carpark_plugin_auth_permissions` (`id`, `parent_id`, `key`) VALUES (NULL, @level_1_id, 'pjAdminOptions_pjActionTerm');
  
INSERT INTO `carpark_plugin_auth_permissions` (`id`, `parent_id`, `key`) VALUES (NULL, NULL, 'pjAdminOptions_pjActionPreview');
INSERT INTO `carpark_plugin_auth_permissions` (`id`, `parent_id`, `key`) VALUES (NULL, NULL, 'pjAdminOptions_pjActionInstall');
