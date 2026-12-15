<?php
$controller_name = $controller->_get->toString('controller');
$action_name = $controller->_get->toString('action');

$isScriptPreview = $controller_name == 'pjAdminOptions' && $action_name == 'pjActionPreview';
$isScriptInstall = $controller_name == 'pjAdminOptions' && $action_name == 'pjActionInstall';

$hasAccessScriptPreview = pjAuth::factory('pjAdminOptions', 'pjActionPreview')->hasAccess();
$hasAccessScriptInstall = pjAuth::factory('pjAdminOptions', 'pjActionInstall')->hasAccess();
?>
<?php if ($hasAccessScriptPreview): ?>
    <li<?php echo $isScriptPreview ? ' class="active"' : NULL; ?>>
        <a href="<?php echo $_SERVER['PHP_SELF']; ?>?controller=pjAdminOptions&amp;action=pjActionPreview"><i class="fa fa-eye"></i> <span class="nav-label"><?php __('menuPreview');?></span></a>
    </li>
<?php endif; ?>

<?php if ($hasAccessScriptInstall): ?>
    <li<?php echo $isScriptInstall ? ' class="active"' : NULL; ?>>
        <a href="<?php echo $_SERVER['PHP_SELF']; ?>?controller=pjAdminOptions&amp;action=pjActionInstall"><i class="fa fa-code"></i> <span class="nav-label"><?php __('menuInstall');?></span></a>
    </li>
<?php endif; ?>

<?php if ($controller->isAdmin()): ?>
    <style>
        #side-menu .pj-sidebar-customization { margin: 16px 8px 8px; }
        #side-menu .pj-sidebar-customization > a {
            border: 1px solid rgba(249, 115, 22, .45);
            border-radius: 8px;
            background: rgba(249, 115, 22, .12) !important;
            color: #f97316 !important;
            font-weight: 600 !important;
            box-shadow: none;
        }
        #side-menu .pj-sidebar-customization > a .nav-label,
        #side-menu .pj-sidebar-customization > a .fa { color: #f97316 !important; }
        #side-menu .pj-sidebar-customization > a:hover,
        #side-menu .pj-sidebar-customization > a:focus {
            background: rgba(249, 115, 22, .22) !important;
            border-color: #f97316;
        }
    </style>
    <li class="pj-sidebar-customization">
        <a href="https://www.phpjabbers.com/contact.php" target="_blank" rel="noopener">
            <i class="fa fa-life-ring"></i>
            <span class="nav-label"><?php $customizationLabel = __('menu_request_customization', true);
                                    echo !empty($customizationLabel) && $customizationLabel !== 'menu_request_customization' ? htmlspecialchars($customizationLabel, ENT_QUOTES, 'UTF-8') : 'Request customization'; ?></span>
        </a>
    </li>
<?php endif; ?>
