var jQuery = jQuery || $.noConflict();
(function ($, undefined) {
	$(function () {
		"use strict";

		var validate = ($.fn.validate !== undefined),
	    	multilang = ($.fn.multilang !== undefined),
	    	$document = $(document),
	    	$frmOptConfirmation = $("#frmOptConfirmation"),
			$frmUpdateOptions = $('#frmUpdateOptions'),
			$frmNotifications = $('#frmNotifications'),
			$tabs = $("#tabs"),
			tabs = ($.fn.tabs !== undefined);

		if($frmUpdateOptions.length > 0)
		{
			$frmUpdateOptions.validate({
			});
		}
		function myTinyMceDestroy() {
			
			if (window.tinymce === undefined) {
				return;
			}
			
			var iCnt = tinymce.editors.length;
			
			if (!iCnt) {
				return;
			}
			
			for (var i = 0; i < iCnt; i++) {
				tinymce.remove(tinymce.editors[i]);
			}
		}
		
		function myTinyMceInit(pSelector) {
			
			if (window.tinymce === undefined) {
				return;
			}
			
			tinymce.init({
				relative_urls : false,
				remove_script_host : false,
				convert_urls : true,
			    selector: pSelector,
			    theme: "silver",
			    height: 480,
			    plugins: [
			        'link image imagetools table'
			      ],
			    contextmenu: "link image imagetools table",
			    setup: function (editor) {
			    	editor.on('change', function (e) {
			    		editor.editorManager.triggerSave();
			    	});
			    }
			});
		}
		
		if ($('.mceEditor').length > 0) {
			myTinyMceDestroy.call(null);
			myTinyMceInit.call(null, 'textarea.mceEditor');
        }
		
        if (multilang && 'pjCmsLocale' in window) {
			$(".multilang").multilang({
				langs: pjCmsLocale.langs,
				flagPath: pjCmsLocale.flagPath,
				tooltip: "",
				select: function (event, ui) {
					$("input[name='locale_id']").val(ui.index);
				}
			});
		}
		
		if($(".field-int").length > 0)
        {
            $(".field-int").TouchSpin({
                verticalbuttons: true,
                buttondown_class: 'btn btn-white',
                buttonup_class: 'btn btn-white',
                max: 4294967295
            });
        }

		// ---------------------------------------------------------------------
		function notificationsGetMetaData() {
			var $box = $("#boxNotificationsMetaData");
			if (!$box.length) {
				return;
			}
			
			// show preloader
			$box.empty().addClass("ibox-content-notification");
			
			$('<div class="ibox-content-overlay"></div> \
				<div class="sk-spinner sk-spinner-double-bounce"> \
					<div class="sk-double-bounce1"></div> \
					<div class="sk-double-bounce2"></div> \
				</div>').appendTo($box);
			
			$box.find(".ibox-content-overlay, .sk-spinner").show();
	
			var search = window.location.search,
				variant = search.match(/&?variant=(\w+)/),
				transport = search.match(/&?transport=(\w+)/),
				params = {
					recipient: $('input[name="recipient"]:checked').val()
				};
			
			if (variant !== null && transport !== null) {
				params.variant = variant[1];
				params.transport = transport[1];
			}
			
			$.get("index.php?controller=pjAdminOptions&action=pjActionNotificationsGetMetaData", params).done(function (data) {
				
				$box.html(data);
				
				if (variant !== null && transport !== null) {
					$box.find(['#variant', transport[1], variant[1]].join("_")).trigger("change");
				} else {
					$box.find('input[name="variant"]:first').trigger("change");
				}
				
			});
		}
		
		function notificationsGetContent() {
			var $box = $("#boxNotificationsContent");
			if (!$box.length) {
				return;
			}
			
			// show preloader
			$box.empty().addClass("ibox-content-notification");
			
			$('<div class="ibox-content-overlay"></div> \
				<div class="sk-spinner sk-spinner-double-bounce"> \
					<div class="sk-double-bounce1"></div> \
					<div class="sk-double-bounce2"></div> \
				</div>').appendTo($box);
			
			$box.find(".ibox-content-overlay, .sk-spinner").show();
			
			var $checked = $('input[name="variant"]:checked');
			
			$.get("index.php?controller=pjAdminOptions&action=pjActionNotificationsGetContent", {
				recipient: $('input[name="recipient"]:checked').val(),
				variant: $checked.val(),
				transport: $checked.data("transport")
			}).done(function (data) {
				
				$box.html(data);
				
				myTinyMceDestroy.call(null);
				myTinyMceInit.call(null, 'textarea.mceEditor');
				
				var index = $(".pj-form-langbar-item.btn-primary").data("index");
				if (index !== undefined) {
					$box.find('.pj-multilang-wrap[data-index!="' + index + '"]').hide();
					$box.find('.pj-multilang-wrap[data-index="' + index + '"]').show();
				}
				$('.hbNotifyTokens').hide();
				if($checked.val() == 'account' || $checked.val() == 'forgot')
				{
					$('.hbAccountTokens').show();
				}else if($checked.val() == 'extra_payments'){
					$('.hbExtraPaymentsTokens').show();
				}else{
					$('.hbBookingTokens').show();
				}
			});
		}
		
		function notificationsSetContent(toggle) {
			
			var $box = $("#boxNotificationsContent");
			if (!$box.length) {
				return;
			}
			
			// show preloader
			$box.addClass("notification-box");
			
			$('<div class="ibox-content-overlay"></div> \
				<div class="sk-spinner sk-spinner-double-bounce"> \
					<div class="sk-double-bounce1"></div> \
					<div class="sk-double-bounce2"></div> \
				</div>').appendTo($box);
			
			$box.find(".ibox-content-overlay, .sk-spinner").show();
			
			var postData,
				$form = $box.find("form");
			
			if (toggle) {
				postData = $.param({
					is_active: ($form.find("#is_active").is(":checked") ? 1 : 0),
					id: $form.find('input[name="id"]').val()
				});
			} else {
				postData = $form.serialize();
				postData = postData.replace(/&?is_active=(\w+)?/, "");
				
				var l = Ladda.create($form.find(":submit").get(0));
				l.start();
			}
			
			$.post("index.php?controller=pjAdminOptions&action=pjActionNotificationsSetContent", postData).done(function (data) {
				
				if (data && data.status && data.status === "OK") {
					
					notificationsGetMetaData.call(null);
					
				}
				
			});
		}
		
		$("#boxNotificationsWrapper").on("change", 'input[name="recipient"]', function () {
			
			var search = window.location.search,
				recipient = search.match(/&?recipient=(\w+)/),
				variant = search.match(/&?variant=(\w+)/),
				transport = search.match(/&?transport=(\w+)/);
			
			var arr = [];
			arr.push("index.php?controller=pjAdminOptions&action=pjActionNotifications&recipient=");
			arr.push(this.value);
			
			if (recipient !== null && recipient[1] === this.value) {
				if (variant !== null && transport !== null) {
					arr.push("&transport=");
					arr.push(transport[1]);
					arr.push("&variant=");
					arr.push(variant[1]);
				}
			}
			
			var url = arr.join("");
			history.pushState({
				url: url,
				title: null
			}, null, url);
			
			notificationsGetMetaData.call(null);
			
		}).on("change", 'input[name="variant"]', function () {
			
			var $this = $(this);
			
			var url = ["index.php?controller=pjAdminOptions&action=pjActionNotifications&recipient=", $('input[name="recipient"]:checked').val(), "&transport=", $this.data("transport"), "&variant=", $this.val()].join("");
			history.pushState({
				url: url,
				title: null
			}, null, url);
			
			notificationsGetContent.call(null);
			
		}).on("change", '#is_active', function () {
			
			notificationsSetContent.call(null, true);
			
			var $this = $(this),
				$hidden = $this.closest("form").find(".notification-area");
			
			if ($this.is(":checked")) {
				$hidden.removeClass("hidden");
			} else {
				$hidden.addClass("hidden");
			}
			
		}).on("submit", "form", function (e) {
			e.preventDefault();
			
			notificationsSetContent.call(null, false);
			
			return false;
		});
		
		$('input[name="recipient"]:checked').trigger("change");
		
		$(window).on("popstate", function (e) {
			var state = e.originalEvent.state;
			if (state !== null) {
				//load
			} else {
				//empty
			}
		});
		// ---------------------------------------------------------------------
	
		if ($frmNotifications.length && validate) {
			$frmNotifications.validate();
	
			changeEmailBox();
		}
	
	    function changeEmailBox()
		{
		    var tab_id = $('.nav-tabs .active a').attr('href').substring(1),
	            id = $('#' + tab_id + '_email_notify').val();
			$('#' + tab_id).find('.boxEmail').hide();
			var activeSwitch = $('#switch_' + id);
			if(activeSwitch.length)
	        {
	            if(activeSwitch.is(':checked'))
	            {
	                $('.boxEmail-' + id).show();
	            }
	            else
	            {
	                activeSwitch.closest('.boxEmail-' + id).show();
	            }
	        }
		}

    	if($('#hidden_code').length > 0)
		{
			installRestore.call(null);
			reDrawCode.call(null);
		}
		
		function installStore(key, val) {
			try { window.localStorage.setItem("cpInstall_" + key, val); } catch (err) {}
		}
		
		function installRestore() {
			var $hide = $("input[name='install_hide']"),
				$loc = $("select[name='install_locale']"),
				hide = null, loc = null;
			if (!$hide.length) {
				return;
			}
			try {
				hide = window.localStorage.getItem("cpInstall_hide");
				loc = window.localStorage.getItem("cpInstall_locale");
			} catch (err) {}
			if (hide !== null) {
				$hide.prop("checked", hide === "1");
			}
			if (loc !== null && $loc.find("option[value='" + loc + "']").length) {
				$loc.val(loc);
			}
		}
		
		function reDrawCode() {
			var code = $("#hidden_code").text(),
				locale = $("select[name='install_locale']").find("option:selected").val(),
				hide = $("input[name='install_hide']").is(":checked") ? "&hide=1" : "";
			locale = parseInt(locale.length, 10) > 0 ? "&locale=" + locale : "";
						
			$("#install_code").text(code.replace(/&action=pjActionLoadJS/g, function(match) {
	            return ["&action=pjActionLoad", locale, hide].join("");
	        }));
		}
		
		$document.on("focus", ".textarea_install", function (e) {
			var $this = $(this);
			$this.select();
			$this.mouseup(function() {
				$this.unbind("mouseup");
				return false;
			});
		}).on("change", "select[name='theme']", function(e) {
            
            reDrawCode.call(null);
            
		}).on("change", "select[name='install_locale']", function(e) {
            
            installStore.call(null, "locale", $(this).val());
            reDrawCode.call(null);
            
		}).on("change", "input[name='install_hide']", function (e) {
			
			installStore.call(null, "hide", $(this).is(":checked") ? "1" : "0");
			reDrawCode.call(null);
			
		}).on("change", "select[name='email_type']", function (e) {
			$.get("index.php?controller=pjAdminOptions&action=pjActionUpdateEmail", {
				"type": $(this).find("option:selected").val()
			}).done(function (data) {
				$("#boxEmails").html(data);
				attachTinyMce.call(null);
			});
		}).on("click", ".btn-example", function (e) {
			if (e && e.preventDefault) {
				e.preventDefault();
			}
			if ($dialogExample.length > 0 && dialog) {
				$dialogExample.dialog("open");
			}
			return false;
		}).on("change", "select[name='value-enum-o_theme']", function () {
			var $this = $(this),
				value = $this.find("option:selected").val(),
				theme = value.match(/::(\d+)$/),
				$a = $this.siblings("a.pj-table-icon-eye");
			
			if ($a.length > 0 && theme !== null) {
				$a.attr("href", $a.attr("href").replace(/&theme=(\d+)/, '&theme=' + theme[1]));
			}
		}).on("keydown", ".digits", function (e) {
			if (e.shiftKey == true) {
                e.preventDefault();
            }
			if ((e.keyCode >= 48 && e.keyCode <= 57) || (e.keyCode >= 96 && e.keyCode <= 105) || e.keyCode == 8 || e.keyCode == 9 || e.keyCode == 37 || e.keyCode == 39 || e.keyCode == 46) {
				
            } else {
            	e.preventDefault();
            } 
		}).on( 'change', '.onoffswitch-checkbox', function (e) {
			var name = $(this).attr('name');
			if($(this).is(':checked'))
			{
				$('input[name="value-enum-'+name+'"]').val('1|0::1');
			}else{
				$('input[name="value-enum-'+name+'"]').val('1|0::0');
			}
		});
		
		var $topMenu = $("#page-wrapper").children(".row.border-bottom"),
			$iframe = $("#iframeEditor"),
			$body = $("body"),
			$window = $(window);
	
		function resizeIframe() {
			if (!$iframe.length) {
				return;
			}
	
			$iframe.height($window.height() - $topMenu.outerHeight());
		}
	
		if ($iframe.length) {
	
			$iframe.on('load', function () {
			    var body = this.contentWindow.document.body;
			    if (body.getAttribute('data-editor'))
	            {
	                var script = document.createElement('script');
	                script.type = 'text/javascript';
	                script.async = true;
	                script.src = body.getAttribute('data-editor');
	                window.setTimeout(function () {
	                    body.appendChild(script);
	                }, 1200);
	            }
	
				var head = this.contentWindow.document.getElementsByTagName('head')[0],
					style = document.createElement('link');
				style.rel = 'stylesheet';
				style.href = 'third-party/font_awesome/4.7.0/css/font-awesome.min.css';
				head.appendChild(style);
			});
	
			$body.addClass("page-editor");
			resizeIframe.call(null);
	
			$window.on("resize", function () {
				resizeIframe.call(null);
			});
		}
	
		/* Theme 11: "Customize design" panel */
		if ($("#t11Admin").length) {
			var $t11 = $("#t11Admin"),
				t11Presets = $t11.data("presets"),
				t11Shapes = $t11.data("shapes"),
				t11Fonts = $t11.data("fonts"),
				t11Vars = $t11.data("vars"),
				t11Def = String($t11.data("default") || "boarding|spacegrotesk|soft|1px").split("|"),
				t11Pal = $t11.find(".t11-pal-btn.on").data("pal") || "custom",
				$t11Live = $("#t11Live");
			function t11Refresh() {
				$t11.find("[data-c]").each(function () {
					var $i = $(this), key = $i.data("c");
					$i.closest(".t11-color").find("code").text($i.val().toUpperCase());
					if (t11Vars[key]) { $t11Live[0].style.setProperty(t11Vars[key], $i.val()); }
				});
				var shape = t11Shapes[$t11.find('input[name="t11_shape"]:checked').val()] || t11Shapes.soft,
					font = $t11.find('input[name="t11_font"]:checked').val();
				$t11Live[0].style.setProperty("--r", shape[0]);
				$t11Live[0].style.setProperty("--ri", shape[1]);
				$t11Live[0].style.setProperty("--rb", shape[2]);
				$t11Live[0].style.setProperty("--tip", shape[3] || "14px");
				$t11Live[0].style.setProperty("--ov", shape[4] || "-8px");
				$t11Live[0].style.setProperty("--bw", $t11.find('input[name="t11_bw"]:checked').val());
				$t11Live[0].style.setProperty("--font", t11Fonts[font] || "'Space Grotesk'");
				$t11.find(".t11-font, .t11-seg label").each(function () {
					$(this).toggleClass("on", $(this).find("input").prop("checked"));
				});
			}
			t11Refresh();
			$t11.on("click", ".t11-pal-btn", function () {
				var key = $(this).data("pal"), p = t11Presets[key];
				if (!p) { return; }
				t11Pal = key;
				$t11.find(".t11-pal-btn").removeClass("on");
				$(this).addClass("on");
				$t11.find("[data-c]").each(function () { $(this).val(p[$(this).data("c")].toLowerCase()); });
				t11Refresh();
			}).on("input change", "[data-c]", function () {
				t11Pal = "custom";
				$t11.find(".t11-pal-btn").removeClass("on");
				t11Refresh();
			}).on("change", 'input[name="t11_font"], input[name="t11_shape"], input[name="t11_bw"]', t11Refresh)
			.on("click", "#t11Reset", function () {
				$t11.find('.t11-pal-btn[data-pal="' + t11Def[0] + '"]').trigger("click");
				$t11.find('input[name="t11_font"][value="' + t11Def[1] + '"]').prop("checked", true);
				$t11.find('input[name="t11_shape"][value="' + t11Def[2] + '"]').prop("checked", true);
				$t11.find('input[name="t11_bw"][value="' + t11Def[3] + '"]').prop("checked", true);
				t11Refresh();
			}).on("click", "#t11Save", function () {
				var design = {palette: t11Pal, colors: {}, font: $t11.find('input[name="t11_font"]:checked').val(), shape: $t11.find('input[name="t11_shape"]:checked').val(), bw: $t11.find('input[name="t11_bw"]:checked').val()};
				$t11.find("[data-c]").each(function () { design.colors[$(this).data("c")] = $(this).val(); });
				$.post("index.php?controller=pjAdminOptions&action=pjActionSaveDesign", {design: design}).done(function (res) {
					if (res && res.status === "OK") {
						$("#t11Msg").stop(true, true).fadeIn(150).delay(2200).fadeOut(300);
						// show the new design in the preview below
						var frame = document.getElementById("iframeEditor");
						if (frame && frame.contentWindow) { frame.contentWindow.location.reload(); }
					}
				});
			});
			$(document).on("click", "#t11Open", function () {
				$("#t11Drawer").addClass("open");
			}).on("click", "#t11Close", function () {
				$("#t11Drawer").removeClass("open");
			}).on("click", "#t11Drawer", function (e) {
				if (e.target === this) { $(this).removeClass("open"); }
			});
		}

		$(document).on('click', '.device-view', function (e) {
			e.preventDefault();
	
			var $this = $(this),
				device = $this.data('device'),
				orientation = $this.data('orientation'),
				$device = $('#iframeDevice'),
				$holder = $('#iframeHolder');
	
			$this.closest('.row').find('.device-view.active').removeClass('active').end().end().addClass('active');
	
			switch (device) {
			case 'desktop':
				$device.addClass('hidden');
				$iframe.insertBefore($device);
				$body.addClass('page-editor');
				$window.trigger('resize');
				break;
			case 'tablet':
			case 'phone':
				$iframe.appendTo($holder);
				$holder.removeClass().addClass(device + '-view-' + orientation);
				$device.removeClass('hidden');
				$body.removeClass('page-editor');
				$('#device_title').html($(['#', device, '_', orientation].join('')).html());
				$('#device_info').html($(['#', device, '_', orientation, '_info'].join('')).html());
				break;
			}
	
			return false;
		}).on('click', '[data-theme]', function (e) {
		    e.preventDefault();
		    
		    var $this = $(this);
		    $.post("index.php?controller=pjAdminOptions&action=pjActionUpdateTheme", {
		    	theme: $this.data("index")
		    }).done(function (data) {
		    	if (data && data.status && data.status === "OK") {
		    		$this.closest(".dropdown-menu").find(".thumbnail").removeClass("active");
		    		$this.addClass("active");
		    	}
		    });
	
		    // the design panel belongs to Theme 11 only
		    var t11On = ($this.data("index") === "theme11");
		    $("#t11Open").toggle(t11On);
		    
		    var $link = $(".open-new-window");
		    if ($link.length) {
		    	$link.attr("href", $link.attr("href").replace(/(&?theme=)\d+/, '$1' + $this.data("index")));
		    }
			$iframe.attr('src', $this.attr('href'));
		}).on("change", ".onoffswitch-allow-pending-time .onoffswitch-checkbox", function (e) {
			if ($(this).prop('checked')) {
				$('.set-pending-time').show();
            }else {
            	$('.set-pending-time').hide();
            }
		}).on("change", ".number", function (e) {
			var val = parseFloat(this.value);
		    if (!isNaN(val)) {
		    	this.value = val.toFixed(2);
		    	if (parseFloat(this.value) >= 99999999999999.99) {
			    	this.value = '99999999999999.99';
			    }
		    }
		});

	});
})(jQuery);