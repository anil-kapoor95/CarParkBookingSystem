<?php
$stop = false;
if (isset($_GET['controller']) && $_GET['controller'] == 'pjInstaller')
{
	$stop = true;
	if (isset($_GET['install']))
	{
		switch ($_GET['install'])
		{
			case 1:
				$stop = true;
				break;
			default:
				$stop = false;
				break;
		}
	}

  if (in_array($_GET['action'], array('pjActionLicense', 'pjActionHash')) || strpos($_GET['action'], 'pjActionSecure') === 0)
	{
		$stop = false;
	}
}

if (!$stop)
{
	require dirname(__FILE__) . '/config.inc.php';

	if (!defined("PJ_HOST") || preg_match('/\[hostname\]/', PJ_HOST))
	{
		header("Location: index.php?controller=pjInstaller&action=pjActionStep1&install=1");
		exit;
	}
}

if (!defined("PJ_APP_PATH")) define("PJ_APP_PATH", ROOT_PATH . "app/");
if (!defined("PJ_CORE_PATH")) define("PJ_CORE_PATH", ROOT_PATH . "core/");
if (!defined("PJ_LIBS_PATH")) define("PJ_LIBS_PATH", "core/libs/");
if (!defined("PJ_THIRD_PARTY_PATH")) define("PJ_THIRD_PARTY_PATH", "third-party/");
if (!defined("PJ_FRAMEWORK_PATH")) define("PJ_FRAMEWORK_PATH", PJ_CORE_PATH . "framework/");
if (!defined("PJ_FRAMEWORK_LIBS_PATH")) define("PJ_FRAMEWORK_LIBS_PATH", "core/framework/libs/");
if (!defined("PJ_CONFIG_PATH")) define("PJ_CONFIG_PATH", PJ_APP_PATH . "config/");
if (!defined("PJ_CONTROLLERS_PATH")) define("PJ_CONTROLLERS_PATH", PJ_APP_PATH . "controllers/");
if (!defined("PJ_COMPONENTS_PATH")) define("PJ_COMPONENTS_PATH", PJ_APP_PATH . "controllers/components/");
if (!defined("PJ_MODELS_PATH")) define("PJ_MODELS_PATH", PJ_APP_PATH . "models/");
if (!defined("PJ_PLUGINS_PATH")) define("PJ_PLUGINS_PATH", "plugins/");
if (!defined("PJ_VIEWS_PATH")) define("PJ_VIEWS_PATH", PJ_APP_PATH . "views/");
if (!defined("PJ_WEB_PATH")) define("PJ_WEB_PATH", PJ_APP_PATH . "web/");
if (!defined("PJ_CSS_PATH")) define("PJ_CSS_PATH", "app/web/css/");
if (!defined("PJ_IMG_PATH")) define("PJ_IMG_PATH", "app/web/img/");
if (!defined("PJ_JS_PATH")) define("PJ_JS_PATH", "app/web/js/");
if (!defined("PJ_UPLOAD_PATH")) define("PJ_UPLOAD_PATH", "app/web/upload/");

if (!defined("PJ_SCRIPT_VERSION")) define("PJ_SCRIPT_VERSION", "4.1");
if (!defined("PJ_SCRIPT_ID")) define("PJ_SCRIPT_ID", "108");
if (!defined("PJ_SCRIPT_BUILD")) define("PJ_SCRIPT_BUILD", "4.0.0");
if (!defined("PJ_SCRIPT_PREFIX")) define("PJ_SCRIPT_PREFIX", "carpark_");
if (!defined("PJ_TEST_MODE")) define("PJ_TEST_MODE", false);
if (!defined("PJ_DISABLE_MYSQL_CHECK")) define("PJ_DISABLE_MYSQL_CHECK", false);
if (!defined("PJ_ENABELE_OFFLINE_PAYMENTS")) define("PJ_ENABELE_OFFLINE_PAYMENTS", true);

if (!defined("PJ_RSA_MODULO")) define("PJ_RSA_MODULO", '1481520313354086969195005236818182195268088406845365735502215319550493699869327120616729967038217547');
if (!defined("PJ_RSA_PRIVATE")) define("PJ_RSA_PRIVATE", '7');

if (!defined("PJ_INVOICE_PLUGIN")) define("PJ_INVOICE_PLUGIN", 'index.php?controller=pjAdminBookings&action=pjActionUpdate&uuid={ORDER_ID}');

$CONFIG = array();
$CONFIG['plugins'] = array('pjBase', 'pjAuth', 'pjInstaller', 'pjVouchers', 'pjPayments', 'pjPaypal', 'pjAuthorize', 'pj2checkout', 'pjBraintree', 'pjMollie', 'pjPaypalExpress', 'pjSkrill', 'pjStripe');
$CONFIG['plugins_base_auth_updates'] = true; // Execute pjBase and pjAuth updates before script database.sql
$CONFIG['role_permissions_admin'] = array('*'); // Full access
$CONFIG['role_permissions_editor'] = array(
	// Script dashboard permission
	'pjAdmin_pjActionIndex',
	// Script permissions
    'pjBaseUsers_pjActionProfile',
	'pjAdminBookings*',
	'pjAdminOptions_pjActionPreview'
);
$CONFIG['spam_protection'] = array(
		'banned_words' => false,
		'banned_ips' => true,
);
$CONFIG['api_keys'] = array(
		'google_api_key' => false,
);
$CONFIG['permission_items_order'] = array(
    'pjAdmin_pjActionIndex',
    'pjAdminBookings',
    'pjAdminSpaces',
    'pjAdminPrices',
    'pjVouchers',
    'pjAdminExtras',
    'pjAdminReports_pjActionIndex',
    'pjAdminOptions',
    'pjBaseOptions',
    'pjBaseUsers',
    'pjBaseUsers_pjActionProfile',
    'pjAdminOptions_pjActionPreview',
    'pjAdminOptions_pjActionInstall',
);
/**
 * Request whitespace normalisation. Runs once, before the framework copies $_GET / $_POST into its input objects,
 * so every admin and front-end form (and every plugin) receives clean values:
 *  - zero-width characters are removed, leading / trailing white space (incl. non-breaking spaces) is trimmed
 *  - single-line values also get runs of spaces collapsed to one (settings / templates are only trimmed)
 *  - passwords are never touched; multi-line text keeps its line breaks
 */
if (!function_exists('pjCpbCleanInput'))
{
	function pjCpbCleanInput($value, $key = '', $collapse = true, $depth = 0)
	{
		if (is_array($value))
		{
			if ($depth > 8)
			{
				return $value;
			}
			foreach ($value as $k => $v)
			{
				$value[$k] = pjCpbCleanInput($v, (string) $k, $collapse, $depth + 1);
			}
			return $value;
		}
		if (!is_string($value) || $value === '' || preg_match('/pass|pwd/i', (string) $key))
		{
			return $value;
		}
		$clean = preg_replace('/[\x{200B}-\x{200D}\x{2060}\x{FEFF}]/u', '', $value);
		if ($clean === NULL)
		{
			return $value;
		}
		$trimmed = preg_replace('/^[\s\x{00A0}]+|[\s\x{00A0}]+$/u', '', $clean);
		if ($trimmed === NULL)
		{
			return $value;
		}
		if ($collapse && strpos($trimmed, "\n") === false && strpos($trimmed, "\r") === false)
		{
			$collapsed = preg_replace('/[ \t\x{00A0}]{2,}/u', ' ', $trimmed);
			if ($collapsed !== NULL)
			{
				$trimmed = $collapsed;
			}
		}
		return $trimmed;
	}
	
	function pjCpbNormalizeRequest()
	{
		$script = isset($_SERVER['SCRIPT_NAME']) ? basename($_SERVER['SCRIPT_NAME']) : '';
		$controller = isset($_GET['controller']) && is_string($_GET['controller']) ? $_GET['controller'] : '';
		$action = isset($_GET['action']) && is_string($_GET['action']) ? $_GET['action'] : '';
		// Payment gateway callbacks and cron are verified against the exact data the gateway sent
		if (in_array($script, array('payments_webhook.php', 'cron.php'), true) || $controller == 'pjInstaller' || preg_match('/Webhook|Notify|IPN|Callback/i', $action) || (preg_match('/^pj(Paypal|PaypalExpress|Stripe|Authorize|Mollie|2checkout|Braintree|Skrill)$/i', $controller) && preg_match('/Confirm|Return|Cancel/i', $action)))
		{
			return;
		}
		// Option / template screens are only trimmed, never collapsed
		$collapse = !preg_match('/Options$|Payments$|Notifications|Term/i', $controller . ' ' . $action);
		if (isset($_POST) && is_array($_POST))
		{
			$_POST = pjCpbCleanInput($_POST, '', $collapse);
		}
		if (isset($_GET) && is_array($_GET))
		{
			$_GET = pjCpbCleanInput($_GET, '', $collapse);
		}
	}
	pjCpbNormalizeRequest();
}
?>
