<!DOCTYPE html>
<html>
	<head>
		<title>Car Park Booking System by PHPJabbers.com - Preview</title>
		<meta charset="utf-8">
	    <meta http-equiv="X-UA-Compatible" content="IE=edge">
	    <meta name="viewport" content="width=device-width, initial-scale=1">
	    <link href="core/framework/libs/pj/css/pj.bootstrap.min.css" type="text/css" rel="stylesheet" />
	    <link href="index.php?controller=pjFront&action=pjActionLoadCss" type="text/css" rel="stylesheet" />
	</head>
	<body>
		<div style="max-width: 1060px; margin:10px auto;">
			<script type="text/javascript" src="index.php?controller=pjFront&action=pjActionLoad<?php echo isset($_GET['locale']) ? '&locale=' . $_GET['locale'] : null; ?><?php echo isset($_GET['hide']) ? '&hide=' . $_GET['hide'] : null; ?>"></script>
		</div>
	</body>
</html>