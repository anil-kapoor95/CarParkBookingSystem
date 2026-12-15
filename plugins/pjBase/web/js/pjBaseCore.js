var jQuery_1_8_2 = jQuery_1_8_2 || jQuery.noConflict();
(function ($, undefined) {
	$(function () {
		"use strict";
		
		var validate = ($.fn.validate !== undefined);
		
		if (validate) {
			$.validator.setDefaults({
				highlight: function(element) {
					$(element).closest('.form-group').addClass('has-error');
				},
				unhighlight: function(element) {
					$(element).closest('.form-group').removeClass('has-error');
				},
				errorElement: 'span',
				errorClass: 'help-block',
				errorPlacement: function(error, element) {
					if (element.hasClass('select2-hidden-accessible')) {
                        error.insertAfter(element.next('.select2'));
                    } else if (element.parent('.input-group').length) {
						error.insertAfter(element.parent());
					} else if (element.parent().parent('.btn-group').length) {
                        error.insertAfter(element.parent().parent());
                    } else {
						error.insertAfter(element);
					}
			    },
                submitHandler: function (form) {
				    var ladda_buttons = $(form).find('.ladda-button');
				    if(ladda_buttons.length > 0)
                    {
                        var l = ladda_buttons.ladda();
                        l.ladda('start');
                    }
                    return true;
                }
			});
		}
		
		$.ajaxSetup({
			error: function (jqXHR, textStatus, errorThrown) {
				if (jqXHR.status === 401) {
					if (typeof swal === "function") {
						swal(errorThrown, "Authorization is required.", "error");
					}
				} else if (jqXHR.status === 403) {
					if (typeof swal === "function") {
						swal(errorThrown, "Requested operation is forbidden.", "error");
					}
				}
			}
		});
	});
})(jQuery_1_8_2);

/* Whitespace: admin text fields are trimmed when left and again before any form is submitted (server side trims too) */
(function () {
	var collapse = !/Options|Payments|Notifications|Term/.test(location.search);
	function clean(el) {
		if (!el || !el.tagName || el.disabled || el.readOnly || el.hasAttribute('data-keep-spaces')) { return; }
		var tag = el.tagName.toUpperCase(), t = (el.type || '').toLowerCase();
		if (tag === 'INPUT') {
			if (['text', 'email', 'tel', 'url', 'search', ''].indexOf(t) < 0) { return; }
		} else if (tag !== 'TEXTAREA') { return; }
		if (/pass|pwd/i.test((el.name || '') + ' ' + (el.id || ''))) { return; }
		var v = el.value, n = v.replace(/[\u200B-\u200D\u2060\uFEFF]/g, '').replace(/^[\s]+|[\s]+$/g, '');
		if (collapse && !/[\r\n]/.test(n)) { n = n.replace(/[ \t \u00A0]{2,}/g, ' '); }
		if (n !== v) { el.value = n; }
	}
	document.addEventListener('focusout', function (e) { clean(e.target); }, true);
	document.addEventListener('submit', function (e) {
		var f = e.target, i;
		if (f && f.elements) { for (i = 0; i < f.elements.length; i++) { clean(f.elements[i]); } }
	}, true);
})();
