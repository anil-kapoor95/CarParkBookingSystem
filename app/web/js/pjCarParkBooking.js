/*!
 * Car Park Booking Script v2.0
 * http://www.phpjabbers.com/car-park-booking/
 * 
 * Copyright 2014, PHPJabbers
 * 
 */
(function (window, undefined){
	"use strict";
	
	pjQ.$.ajaxSetup({
		xhrFields: {
			withCredentials: true
		}
	});
	
	var document = window.document,
		validate = (pjQ.$.fn.validate !== undefined),
		dialog = (pjQ.$.fn.dialog !== undefined),
		routes = [
		          	{pattern: /^#!\/Search$/, eventName: "loadSearch"},
		          	{pattern: /^#!\/Spaces$/, eventName: "loadSpaces"},
		          	{pattern: /^#!\/Spaces\/sortby:(\S+)?$/, eventName: "loadSpaces"},
		          	{pattern: /^#!\/Extras$/, eventName: "loadExtras"},
		          	{pattern: /^#!\/Extras\/space_id:(\d+)?$/, eventName: "loadExtras"},
		          	{pattern: /^#!\/Checkout$/, eventName: "loadCheckout"},
		          	{pattern: /^#!\/Checkout\/space_id:(\d+)?$/, eventName: "loadCheckout"},
		          	{pattern: /^#!\/Preview$/, eventName: "loadPreview"},
		          	{pattern: /^#!\/IpBlocked$/, eventName: "loadIpBlocked"}
		          ];
	
	function log() {
		if (window.console && window.console.log) {
			for (var x in arguments) {
				if (arguments.hasOwnProperty(x)) {
					window.console.log(arguments[x]);
				}
			}
		}
	}
	
	function assert() {
		if (window && window.console && window.console.assert) {
			window.console.assert.apply(window.console, arguments);
		}
	}
	
	function hashBang(value) {
		if (value !== undefined && value.match(/^#!\//) !== null) {
			if (window.location.hash == value) {
				return false;
			}
			window.location.hash = value;
			return true;
		}
		
		return false;
	}
	
	function onHashChange() {
		var i, iCnt, m;
		for (i = 0, iCnt = routes.length; i < iCnt; i++) {
			m = window.location.hash.match(routes[i].pattern);
			if (m !== null) {
				pjQ.$(window).trigger(routes[i].eventName, m.slice(1));
				break;
			}
		}
		if (m === null) {
			pjQ.$(window).trigger("loadEvents");
		}
	}
	pjQ.$(window).on("hashchange", function (e) {
    	onHashChange.call(null);
    });
	
	function CarParkBooking(opts) {
		if (!(this instanceof CarParkBooking)) {
			return new CarParkBooking(opts);
		}
				
		this.reset.call(this);
		this.init.call(this, opts);
		
		return this;
	}
	
	CarParkBooking.inObject = function (val, obj) {
		var key;
		for (key in obj) {
			if (obj.hasOwnProperty(key)) {
				if (obj[key] == val) {
					return true;
				}
			}
		}
		return false;
	};
	
	CarParkBooking.size = function(obj) {
		var key,
			size = 0;
		for (key in obj) {
			if (obj.hasOwnProperty(key)) {
				size += 1;
			}
		}
		return size;
	};
	
	CarParkBooking.prototype = {
		reset: function () {
			this.$container = null;
			this.container = null;
			this.opts = {};
			
			this.sortby = null;
			this.space_id = null;
			return this;
		},
		disableButtons: function () {
			var $el;
			this.$container.find(".pjCpbSelectorButton").each(function (i, el) {
				$el = pjQ.$(el).attr("disabled", "disabled");
			});
		},
		enableButtons: function () {
			this.$container.find(".pjCpbSelectorButton").removeAttr("disabled");
		},
		
		init: function (opts) {
			var self = this;
			this.opts = opts;
			this.container = document.getElementById("cpContainer_" + this.opts.index);
			this.$container = pjQ.$(this.container);
			// Whitespace: text fields are trimmed when left and again before a form is submitted
			if (self.container && self.container.addEventListener) {
				var cleanField = function (el) {
					if (!el || !el.tagName || el.disabled || el.readOnly || el.hasAttribute('data-keep-spaces')) { return; }
					var tag = el.tagName.toUpperCase(), t = (el.type || '').toLowerCase();
					if (tag === 'INPUT') {
						if (['text', 'email', 'tel', 'url', 'search', ''].indexOf(t) < 0) { return; }
					} else if (tag !== 'TEXTAREA') { return; }
					if (/pass|pwd/i.test((el.name || '') + ' ' + (el.id || ''))) { return; }
					var v = el.value, n = v.replace(/[\u200B-\u200D\u2060\uFEFF]/g, '').replace(/^[\s]+|[\s]+$/g, '');
					if (!/[\r\n]/.test(n)) { n = n.replace(/[ \t \u00A0]{2,}/g, ' '); }
					if (n !== v) { el.value = n; }
				};
				self.container.addEventListener('focusout', function (e) { cleanField(e.target); }, true);
				self.container.addEventListener('submit', function (e) {
					var f = e.target, i;
					if (f && f.elements) { for (i = 0; i < f.elements.length; i++) { cleanField(f.elements[i]); } }
				}, true);
			}
			
			this.$container.on("click.cp", ".cpSelectorLocale", function (e) {
				if (e && e.preventDefault) {
					e.preventDefault();
				}
				if (pjQ.$(this).hasClass("pjCpbBtnActive"))
				{
					return false;
				}
				var locale = pjQ.$(this).data("id");
				self.opts.locale = locale;
				pjQ.$(this).addClass("cpLocaleFocus").parent().parent().find("a.cpSelectorLocale").not(this).removeClass("cpLocaleFocus");
				
				pjQ.$.get([self.opts.folder, "index.php?controller=pjFront&action=pjActionLocale", "&session_id=", self.opts.session_id].join(""), {
					"locale_id": locale
				}).done(function (data) {	
					var i, iCnt, m;
					for (i = 0, iCnt = routes.length; i < iCnt; i++) {
						m = window.location.hash.match(routes[i].pattern);
						if (m !== null) {
							pjQ.$(window).trigger(routes[i].eventName, m.slice(1));
							break;
						}
					}
					if (m === null) {
						if(!hashBang("#!/Search"))
						{
							self.loadSearch.call(self);
						}
					}
				}).fail(function () {
					log("Deferred is rejected");
				});
				return false;
			}).on('click.cp', '.pjCbCalendar .input-group-addon', function (e) {
				pjQ.$(this).siblings().focus();
			}).on("click.cp", ".pjCpbChangeDates", function (e) {
				if (e && e.preventDefault) {
					e.preventDefault();
				}
				hashBang("#!/Search");
			}).on("change.cp", ".pjCpbSortBy", function (e) {
				if (e && e.preventDefault) {
					e.preventDefault();
				}
				hashBang("#!/Spaces/sortby:" + pjQ.$(this).val());
			}).on("click.cp", ".pjCpbBtnBookNow", function (e) {
				if (e && e.preventDefault) {
					e.preventDefault();
				}
				self.space_id = pjQ.$(this).attr('data-id');
				if(pjQ.$(this).attr('data-extras') == '0')
				{
					hashBang("#!/Checkout/space_id:" + self.space_id);
				}else{
					hashBang("#!/Extras/space_id:" + self.space_id);
				}
			}).on("click.cp", ".pjCpbChangeSpace", function (e) {
				if (e && e.preventDefault) {
					e.preventDefault();
				}
				hashBang("#!/Spaces");
			}).on("click.cp", ".pjCpbBtnAddExtra", function (e) {
				if (e && e.preventDefault) {
					e.preventDefault();
				}
				self.handleExtras.call(self, pjQ.$(this).attr('data-id'), 1);
			}).on("change.cp", ".pjCpbExtraCount", function (e) {
				if (e && e.preventDefault) {
					e.preventDefault();
				}
				self.handleExtras.call(self, pjQ.$(this).attr('data-id'), pjQ.$(this).val());
			}).on("click.cp", ".pjCpbBtnRemoveExtra", function (e) {
				if (e && e.preventDefault) {
					e.preventDefault();
				}
				self.handleExtras.call(self, pjQ.$(this).attr('data-id'), 0);
			}).on("click.cp", ".pjCpbBackToSpaces", function (e) {
				if (e && e.preventDefault) {
					e.preventDefault();
				}
				self.disableButtons.call(self);
				hashBang("#!/Spaces");
			}).on("click.cp", ".pjCpbProceedPayment", function (e) {
				if (e && e.preventDefault) {
					e.preventDefault();
				}
				self.disableButtons.call(self);
				hashBang("#!/Checkout");
			}).on("click.cp", ".pjCpbChangeExtras", function (e) {
				if (e && e.preventDefault) {
					e.preventDefault();
				}
				hashBang("#!/Extras/space_id:" + pjQ.$(this).attr('data-space_id'));
			}).on("click.cp", ".pjCpbBtnAddPromoCode", function (e) {
				if (e && e.preventDefault) {
					e.preventDefault();
				}
				var $frmCheckout = pjQ.$('#pjCpbCheckoutform_' + self.opts.index),
					code = String($frmCheckout.find("input[name='code']").val() || '').replace(/[\u200B-\u200D\u2060\uFEFF]/g, '').replace(/^\s+|\s+$/g, '');
				$frmCheckout.find("input[name='code']").val(code);
				if(code == '')
				{
					var $invalid = pjQ.$('#pjCpbPromoContainer_' + self.opts.index).next(),
						$msg = $invalid.find('strong');
					if ($msg.data('default') === undefined) {
						$msg.data('default', $msg.text());
					}
					$msg.text(self.opts.promo_empty_message || $msg.data('default'));
					$invalid.stop(true, true).show().delay(2000).fadeOut(function () {
						$msg.text($msg.data('default'));
					});
				}
				if(code != '')
				{
					self.disableButtons.call(self);
					pjQ.$.get([self.opts.folder, "index.php?controller=pjFront&action=pjActionAddPromo", "&session_id=", self.opts.session_id, "&code=", code].join("")).done(function (data) {
						if(data != '100')
						{
							pjQ.$('#pjCpbPromoContainer_' + self.opts.index).html(data).show();
							pjQ.$('#pjCpbPromoContainer_' + self.opts.index).closest('.t11Promo').addClass('t11PromoOn');
							self.loadPrices.call(self);
						}else{
							self.enableButtons.call(self);
							pjQ.$('#pjCpbPromoContainer_' + self.opts.index).next().show().delay(2000).fadeOut();
						}
					}).fail(function () {
						self.enableButtons.call(self);
					});
				}
			}).on("click.cp", ".pjCpbBtnRemovePromoCode", function (e) {
				if (e && e.preventDefault) {
					e.preventDefault();
				}
				self.disableButtons.call(self);
				pjQ.$.get([self.opts.folder, "index.php?controller=pjFront&action=pjActionRemovePromo", "&session_id=", self.opts.session_id].join("")).done(function (data) {
					if(data.code == '200')
					{
						pjQ.$('#pjCpbPromoContainer_' + self.opts.index).hide();
						pjQ.$('#pjCpbPromoContainer_' + self.opts.index).closest('.t11Promo').removeClass('t11PromoOn').find("input[name='code']").val('');
						self.loadPrices.call(self);
					}
				}).fail(function () {
					self.enableButtons.call(self);
				});
			}).on("change.tb", "select[name='payment_method']", function () {
				self.$container.find(".pjCpbCcWrap").hide();
				self.$container.find(".pjCpbBankWrap").hide();
				switch (pjQ.$("option:selected", this).val()) {
				case 'creditcard':
					self.$container.find(".pjCpbCcWrap").show();
					break;
				case 'bank':
					self.$container.find(".pjCpbBankWrap").show();
					break;
				}
			}).on("click.cp", ".pjCpbBackToExtras", function (e) {
				if (e && e.preventDefault) {
					e.preventDefault();
				}
				self.disableButtons.call(self);
				if(pjQ.$(this).attr('data-extras') == '0')
				{
					hashBang("#!/Spaces");
				}else{
					hashBang("#!/Extras/space_id:" + pjQ.$(this).attr('data-space_id'));
				}
			}).on("click.cp", ".pjCpbBackToCheckout", function (e) {
				if (e && e.preventDefault) {
					e.preventDefault();
				}
				self.disableButtons.call(self);
				hashBang("#!/Checkout");
			}).on("click.cp", ".pjCpbBtnStartOver", function (e) {
				if (e && e.preventDefault) {
					e.preventDefault();
				}
				hashBang("#!/Search");
			}).on("click.cp", "#pjCpCaptchaImage", function (e) {
				if (e && e.preventDefault) {
					e.preventDefault();
				}
				var $captcha = pjQ.$(this);
				var $form = $captcha.closest("form");
				$captcha.attr("src", $captcha.attr("src").replace(/(&rand=)\d+/g, '\$1' + Math.ceil(Math.random() * 99999)));
				pjQ.$('#pjCpCaptchaField').val("").removeData("previousValue");
				return false;
			});
			
			pjQ.$(window).on("loadSearch", this.container, function (e) {
				self.loadSearch.call(self);
			}).on("loadSpaces", this.container, function (e) {
				switch (arguments.length) {
					case 1:
						break;
					case 2:
						self.sortby = arguments[1];
						break;
				}
				self.loadSpaces.call(self);
			}).on("loadExtras", this.container, function (e) {
				switch (arguments.length) {
					case 1:
						break;
					case 2:
						self.space_id = arguments[1];
						break;
				}
				self.loadExtras.call(self);
			}).on("loadCheckout", this.container, function (e) {
				switch (arguments.length) {
					case 1:
						break;
					case 2:
						self.space_id = arguments[1];
					break;
				}
				self.loadCheckout.call(self);
			}).on("loadPreview", this.container, function (e) {
				self.loadPreview.call(self);
			}).on("loadIpBlocked", this.container, function (e) {
				self.loadIpBlocked.call(self);
			});
			
			if (window.location.hash.length === 0) {
				this.loadSearch.call(this);
			} else {
				onHashChange.call(null);
			}
			
			pjQ.$(document).on("click.cp", 'button[data-dismiss="modal"]', function (e) {
				if (e && e.preventDefault) {
					e.preventDefault();
				}
				var $modal = pjQ.$(this).closest('.modal');
				if ($modal !== undefined && $modal.length > 0) {
					$modal.modal('hide');
					pjQ.$('body').removeClass('modal-open');
				}
				return false;
			});
		},
		loadIpBlocked: function () {
			var self = this,
				index = this.opts.index,
				params = 	{
					"locale": this.opts.locale,
					"theme": this.opts.theme,
					"hide": this.opts.hide,
					"index": this.opts.index
				};
			pjQ.$.get([this.opts.folder, "index.php?controller=pjFront&action=pjActionIpBlocked", "&session_id=", self.opts.session_id].join(""), params).done(function (data) {
				self.$container.html(data);
				pjQ.$('html, body').animate({
			        scrollTop: self.$container.offset().top
			    }, 500);
			});
		},
		handleExtras: function(extra_id, cnt){
			var self = this,
				index = this.opts.index,
				params = 	{
						"extra_id": extra_id,
						"cnt": cnt
					};
			self.disableButtons.call(self);
			pjQ.$.get([this.opts.folder, "index.php?controller=pjFront&action=pjActionHandleExtras", "&session_id=", self.opts.session_id].join(""), params).done(function (data) {
				self.loadExtras.call(self);
			}).fail(function () {
				self.enableButtons.call(self);
			});
		},
		loadPrices: function(){
			var self = this,
				index = this.opts.index;
			self.disableButtons.call(self);
			pjQ.$.get([this.opts.folder, "index.php?controller=pjFront&action=pjActionGetPrices", "&session_id=", self.opts.session_id].join(""), {"theme": this.opts.theme}).done(function (data) {
				pjQ.$('#pjCpbPriceContainer_' + self.opts.index).html(data);
				self.enableButtons.call(self);
			}).fail(function () {
				self.enableButtons.call(self);
			});
		},
		loadSearch: function () {
			var self = this,
				index = this.opts.index,
				params = 	{
								"theme": this.opts.theme,
								"locale": this.opts.locale,
								"hide": this.opts.hide,
								"index": this.opts.index
							};
			pjQ.$.get([this.opts.folder, "index.php?controller=pjFront&action=pjActionSearch", "&session_id=", self.opts.session_id].join(""), params).done(function (data) {
				if (data.code != undefined && data.status == 'ERR') {
					hashBang("#!/IpBlocked");
				}else{
					self.$container.html(data);
					if(self.opts.first_load == false)
					{
						self.opts.first_load == false;
						pjQ.$('html, body').animate({
					        scrollTop: self.$container.offset().top
					    }, 500);
						
					}
					var $frmSearch = pjQ.$('#pjCpSearchForm_' + self.opts.index);
					function validateTime($frm, $obj)
					{
						pjQ.$.ajax({
							type: 'POST',
							async: false, 
							url: self.opts.folder + "index.php?controller=pjFront&action=pjActionCheckTime&session_id=" + self.opts.session_id + "&field=" + $obj.attr('name'),
							data: $frm.serialize(),
							success: function(data){
								if (data.code == 101) {
									$frm.find("input[name='from']").attr('data-wt', 'closed').valid();
								} else if (data.code == 102) {
									$frm.find("input[name='to']").attr('data-wt', 'closed').valid();
								} else if (data.code == 103) {
									if ($obj.attr('name') == 'from') {
										$frm.find("input[name='from']").attr('data-wt', 'closed').valid();
									} else {
										$frm.find("input[name='to']").attr('data-wt', 'closed').valid();
									}
								} else {
									$frm.find("input[name='from']").attr('data-wt', 'open').valid();
									$frm.find("input[name='to']").attr('data-wt', 'open').valid();
								}
							}
						});
					}
					
					if(pjQ.$('#pjCpCalendarLocale_' + self.opts.index).length > 0)
					{
						var $optionsEle = pjQ.$('#pjCpCalendarLocale_' + self.opts.index),
							date = new Date(),
							today = new Date(date.getFullYear(), date.getMonth(), date.getDate());
						
						moment.updateLocale('en', {
							week: { dow: parseInt($optionsEle.data('wstart'), 10) },
							months : $optionsEle.data('months').split("_"),
					        weekdaysMin : $optionsEle.data('days').split("_")
						});
						var datetimeOptions = {
								format: $optionsEle.data('format'),
								locale: moment.locale('en'),
								allowInputToggle: true,
								ignoreReadonly: true,
								minDate: today,
								useCurrent: false
							};
						var $dt_from = pjQ.$('.pjCpbDateTimeFrom'),
							$dt_to = pjQ.$('.pjCpbDateTimeTo');
						if (self.$container.find('.t11Dates').length > 0) {
							/* Theme 11: day strip, month arrows, quick picks and time selects. They fill the real "from" / "to" fields. */
							(function () {
								var $root = self.$container.find('.t11Dates'),
									fmt = $optionsEle.data('format'),
									tfmt = $optionsEle.data('timeformat') || 'HH:mm',
									mon = String($optionsEle.data('months')).split('_'),
									wdn = String($optionsEle.data('days')).split('_'),
									$cards = $root.find('.t11Card'),
									$strip = $root.find('.t11Strip'),
									$alert = $root.find('.t11Alert'),
									todayM = moment(today),
									pick = 'in',
									inM = moment($dt_from.val(), fmt),
									outM = moment($dt_to.val(), fmt),
									dIn, dOut, tIn, tOut, cm;
								if (!inM.isValid()) { inM = moment(today).add(1, 'days').hour(10).minute(0); }
								if (!outM.isValid() || outM.valueOf() <= inM.valueOf()) { outM = inM.clone().add(1, 'days'); }
								dIn = inM.clone().startOf('day');
								dOut = outM.clone().startOf('day');
								tIn = inM.hours() * 60 + inM.minutes();
								tOut = outM.hours() * 60 + outM.minutes();
								cm = dIn.clone().startOf('month');
								
								function lbl(tpl, n) { return String(tpl).replace('%s', n); }
								function dow(m) { return wdn[m.day()]; }
								function timeText(mins) { return moment(today).startOf('day').add(mins, 'minutes').format(tfmt); }
								/* Time picker: separate hour and minute lists (plus AM/PM for a 12-hour time format) */
								var twelve = /a/i.test(tfmt);
								function pad(n) { return (n < 10 ? '0' : '') + n; }
								function fillTimes($box, cur) {
									var h24 = Math.floor(cur / 60), mi = cur % 60, h = '', i, hv, lab, hsel, apSel = h24 >= 12 ? 'pm' : 'am';
									h += '<select class="t11Time t11Hh" data-p="h" aria-label="' + $root.data('hour-lbl') + '">';
									if (twelve) {
										hsel = h24 % 12 === 0 ? 12 : h24 % 12;
										for (i = 1; i <= 12; i++) { h += '<option value="' + i + '"' + (i === hsel ? ' selected' : '') + '>' + pad(i) + '</option>'; }
									} else {
										for (i = 0; i < 24; i++) { h += '<option value="' + i + '"' + (i === h24 ? ' selected' : '') + '>' + pad(i) + '</option>'; }
									}
									h += '</select><span class="t11Colon">:</span><select class="t11Time t11Mm" data-p="m" aria-label="' + $root.data('min-lbl') + '">';
									for (i = 0; i < 60; i += 5) { h += '<option value="' + i + '"' + (i === mi ? ' selected' : '') + '>' + pad(i) + '</option>'; }
									if (mi % 5 !== 0) { h += '<option value="' + mi + '" selected>' + pad(mi) + '</option>'; }
									h += '</select>';
									if (twelve) {
										h += '<select class="t11Time t11Ap" data-p="a" aria-label="' + $root.data('hour-lbl') + '">'
											+ '<option value="am"' + (apSel === 'am' ? ' selected' : '') + '>' + moment(today).startOf('day').format(/A/.test(tfmt) ? 'A' : 'a') + '</option>'
											+ '<option value="pm"' + (apSel === 'pm' ? ' selected' : '') + '>' + moment(today).startOf('day').add(12, 'hours').format(/A/.test(tfmt) ? 'A' : 'a') + '</option></select>';
									}
									$box.html(h);
								}
								function t11CloseList() { pjQ.$('.t11List').remove(); }
								pjQ.$(document).off('mousedown.t11l keydown.t11l').on('mousedown.t11l', function (e) {
									if (!pjQ.$(e.target).closest('.t11List, .t11Time').length) { t11CloseList(); }
								}).on('keydown.t11l', function (e) {
									if (e.which === 27) { t11CloseList(); }
								});
								function readTime($box) {
									var hh = parseInt($box.find('[data-p="h"]').val(), 10) || 0, mm = parseInt($box.find('[data-p="m"]').val(), 10) || 0;
									if (twelve) {
										hh = hh % 12;
										if ($box.find('[data-p="a"]').val() === 'pm') { hh += 12; }
									}
									return hh * 60 + mm;
								}
								function startMs() { return dIn.valueOf() + tIn * 60000; }
								function endMs() { return dOut.valueOf() + tOut * 60000; }
								function duration() {
									var mins = Math.round((endMs() - startMs()) / 60000), hrs, n;
									if (mins <= 0) { return {txt: '', hrs: 0, n: 0}; }
									hrs = Math.round(mins / 6) / 10;
									/* Same rule as the server (Options / Price based on), so the days shown here match the next steps and the price */
									n = dOut.diff(dIn, 'days');
									switch ($optionsEle.data('pricebased')) {
										case 'Night': break;
										case '24Hour': n = Math.ceil(mins / 1440); break;
										default: n += 1;
									}
									if (n < 1) { n = 1; }
									if ($optionsEle.data('pricebased') === 'Night') { return {txt: lbl(n === 1 ? $root.data('night') : $root.data('nights'), n), hrs: hrs, n: n}; }
									return {txt: lbl(n === 1 ? $root.data('day') : $root.data('days'), n), hrs: hrs, n: n};
								}
								function sync() {
									$dt_from.val(dIn.clone().add(tIn, 'minutes').format(fmt));
									$dt_to.val(dOut.clone().add(tOut, 'minutes').format(fmt));
									$dt_to.attr('data-min', dIn.clone().add(tIn, 'minutes').format('YYYY-MM-DD-HH-mm-0'));
								}
								function draw() {
									var dim = cm.daysInMonth(), h = '', d, dt, c, d0, d1, dur = duration();
									$cards.eq(0).find('.t11Big').text(dIn.date());
									$cards.eq(0).find('.t11Dow').text(dow(dIn) + ', ' + mon[dIn.month()] + ' ' + dIn.year());
									$cards.eq(1).find('.t11Big').text(dOut.date());
									$cards.eq(1).find('.t11Dow').text(dow(dOut) + ', ' + mon[dOut.month()] + ' ' + dOut.year());
									$cards.removeClass('en').filter('[data-pick="' + pick + '"]').addClass('en');
									$root.find('.t11Days').text(dur.txt);
									$root.find('.t11Total').text(lbl(dur.hrs === 1 ? $root.data('hour') : $root.data('hours'), dur.hrs));
									$root.find('.t11Quick button').each(function () {
										var n = parseInt(pjQ.$(this).data('n'), 10);
										pjQ.$(this).toggleClass('on', dur.n === n);
									});
									$root.find('.t11Month').text(mon[cm.month()] + ' ' + cm.year());
									$root.find('.t11Prev').prop('disabled', cm.valueOf() <= todayM.clone().startOf('month').valueOf());
									for (d = 1; d <= dim; d++) {
										dt = cm.clone().date(d);
										c = [];
										if (dt.day() === 0 || dt.day() === 6) { c.push('wk'); }
										if (dt.valueOf() < todayM.valueOf()) { c.push('off'); }
										if (dt.valueOf() === dIn.valueOf() || dt.valueOf() === dOut.valueOf()) { c.push('edge'); }
										else if (dt.valueOf() > dIn.valueOf() && dt.valueOf() < dOut.valueOf()) { c.push('in'); }
										h += '<div class="' + c.join(' ') + '" data-t="' + dt.valueOf() + '">' + wdn[dt.day()] + '<b>' + d + '</b></div>';
									}
									$strip.html(h);
									$root.find('.t11CalHint').text(pick === 'in' ? $root.data('pick-in') : $root.data('pick-out'));
									var $edge = $strip.find('.edge').first();
									if ($edge.length) { $strip.scrollLeft(Math.max(0, $edge[0].offsetLeft - 60)); }
								}
								function check() {
									var bad = endMs() <= startMs();
									$frmSearch.data('t11bad', bad);
									if (bad) { $alert.text($root.data('bad')).show(); } else { $alert.hide(); }
									return !bad;
								}
								function changed(validate) {
									sync();
									check();
									draw();
									if (validate !== false && $frmSearch.data('t11bad') !== true) { validateTime($frmSearch, $dt_from); }
								}
								fillTimes($cards.eq(0).find('.t11TimeBox'), tIn);
								fillTimes($cards.eq(1).find('.t11TimeBox'), tOut);
								
								$root.on('click', '.t11Strip div:not(.off)', function () {
									var day = moment(parseInt(pjQ.$(this).data('t'), 10)).startOf('day'), gap;
									if (pick === 'in') {
										gap = Math.max(0, dOut.diff(dIn, 'days'));
										dIn = day;
										dOut = day.clone().add(gap, 'days');
										pick = 'out';
									} else {
										dOut = day;
										pick = 'in';
									}
									changed();
								}).on('click', '.t11Card', function (e) {
									if (pjQ.$(e.target).closest('select, .t11List').length) { return; }
									pick = pjQ.$(this).data('pick');
									draw();
								}).on('mousedown', '.t11Time', function (e) {
									/* Keep the hour/minute list inside the widget (the native list can open outside of it) */
									var $sel = pjQ.$(this), $box = $sel.closest('.t11TimeBox'), open = $box.find('.t11List').data('for') === $sel[0], list = '', cur = $sel.val();
									e.preventDefault();
									t11CloseList();
									if (open) { return; }
									$sel.find('option').each(function () {
										list += '<li data-v="' + this.value + '" role="option"' + (this.value === cur ? ' class="on"' : '') + '>' + pjQ.$(this).text() + '</li>';
									});
									var $ul = pjQ.$('<ul class="t11List" role="listbox">' + list + '</ul>').data('for', $sel[0]).appendTo($box);
									$ul.css({left: $sel[0].offsetLeft, top: $sel[0].offsetTop + $sel[0].offsetHeight + 2});
									var $on = $ul.find('li.on');
									if ($on.length) { $ul.scrollTop($on[0].offsetTop - 60); }
								}).on('click', '.t11List li', function (e) {
									var $ul = pjQ.$(this).closest('.t11List'), $sel = pjQ.$($ul.data('for'));
									e.stopPropagation();
									$sel.val(pjQ.$(this).data('v')).trigger('change');
									t11CloseList();
								}).on('change', '.t11Time', function () {
									var $box = pjQ.$(this).closest('.t11TimeBox'), v = readTime($box);
									if ($box.data('w') === 'in') { tIn = v; } else { tOut = v; }
									changed();
								}).on('click', '.t11Quick button', function () {
									/* Quick pick = number of billed days, using the same rule as the price (Options / Price based on) */
									var qn = parseInt(pjQ.$(this).data('n'), 10);
									if ($optionsEle.data('pricebased') === 'Day') {
										dOut = dIn.clone().add(qn - 1, 'days');
										tOut = tIn;
										if (qn === 1) { tOut = tIn < 1380 ? Math.min(tIn + 60, 1439) : 1439; if (tOut <= tIn) { dOut = dIn.clone().add(1, 'days'); tOut = tIn; } }
									} else {
										dOut = dIn.clone().add(qn, 'days');
										tOut = tIn;
									}
									fillTimes($cards.eq(1).find('.t11TimeBox'), tOut);
									pick = 'in';
									changed();
								}).on('click', '.t11Prev', function () {
									cm.add(-1, 'months');
									draw();
								}).on('click', '.t11Next', function () {
									cm.add(1, 'months');
									draw();
								});
								changed(false);
							})();
						} else {

						$dt_from.datetimepicker(datetimeOptions).on('dp.change', function (e) {
							var $from = e.date.valueOf(),
								$to = $dt_to.data("DateTimePicker").date().valueOf();
							if ($to < $from) {
								$dt_to.val($dt_from.val());
							}
							$dt_to.data("DateTimePicker").minDate(e.date);
							validateTime($frmSearch, pjQ.$(this));
						});
						if($dt_to.attr('data-min') != '')
						{
							var min_str = $dt_to.attr('data-min');
							var min_arr = min_str.split("-");
							var year = parseInt(min_arr[0], 10),
								month = parseInt(min_arr[1], 10) - 1,
								day = parseInt(min_arr[2], 10),
								hour = parseInt(min_arr[3], 10),
								minute = parseInt(min_arr[4], 10),
								second = parseInt(min_arr[5], 10);
							datetimeOptions.minDate = new Date(year, month, day, hour, minute, second);
						}
						$dt_to.datetimepicker(datetimeOptions).on('dp.change', function (e) {
							$dt_from.data("DateTimePicker").maxDate(e.date);
							validateTime($frmSearch, pjQ.$(this));
						});
						}
					}
					
					if($frmSearch.length > 0 && validate)
					{
						pjQ.$.validator.addMethod('fromTime',
						    function (value, element) {
								if(pjQ.$(element).attr('data-wt') == 'open')
								{
									return true;
								}else{
									return false;
								}
						    }
						);
						pjQ.$.validator.addMethod('toTime',
						    function (value, element) {
								if(pjQ.$(element).attr('data-wt') == 'open')
								{
									return true;
								}else{
									return false;
								}
						    }
						);
						$frmSearch.validate({
							rules: {
								"from":{
									fromTime: true
								},
								"to":{
									toTime: true
								}
							},
							messages: {
								"from":{
									fromTime: self.opts.entry_datetime_invalid_message
								},
								"to":{
									toTime: self.opts.exit_datetime_invalid_message
								}
							},
							onkeyup: false,
							errorElement: 'li',
							errorPlacement: function (error, element) {
								error.appendTo(element.parent().next().find('ul'));
							},
				            highlight: function(ele, errorClass, validClass) {
				            	var element = pjQ.$(ele);
				            	element.parent().parent().parent().parent().addClass('has-error');
				            },
				            unhighlight: function(ele, errorClass, validClass) {
				            	var element = pjQ.$(ele);
				            	element.parent().parent().parent().parent().removeClass('has-error').addClass('has-success');
				            },
							submitHandler: function (form) {
								
								if ($frmSearch.data('t11bad') === true) {
									return false;
								}
								if($frmSearch.find('#from').attr('data-wt') == 'open' && $frmSearch.find('#to').attr('data-wt') == 'open')
								{
									self.disableButtons.call(self);
									pjQ.$.post([self.opts.folder, "index.php?controller=pjFront&action=pjActionSetDateTimes", "&session_id=", self.opts.session_id].join(""), $frmSearch.serialize()).done(function (data) {
										if(data.status == 'OK')
										{
											hashBang("#!/Spaces");
										}else{
											if (data.code == 101) {
												$frmSearch.find("input[name='from']").attr('data-wt', 'closed').valid();
											} else if (data.code == 102) {
												$frmSearch.find("input[name='to']").attr('data-wt', 'closed').valid();
											} else if (data.code == 103) {
												$frmSearch.find("input[name='to']").attr('data-wt', 'closed').valid();
											}
											self.enableButtons.call(self);
										}
									}).fail(function () {
										log("Deferred is rejected");
									});
								}	
								return false;
							}
						});
					}
				}
			}).fail(function () {
				self.enableButtons.call(self);
			});
		},
		loadSpaces: function () {
			var self = this,
				index = this.opts.index,
				params = 	{
								"theme": this.opts.theme,
								"locale": this.opts.locale,
								"hide": this.opts.hide,
								"index": this.opts.index
							};
			if (self.sortby !== null) {
				params = pjQ.$.extend(params, {
					"sortby": self.sortby
				});
			}
			pjQ.$.get([this.opts.folder, "index.php?controller=pjFront&action=pjActionSpaces", "&session_id=", self.opts.session_id].join(""), params).done(function (data) {
				if (data.code != undefined && data.status == 'ERR') {
					hashBang("#!/IpBlocked");
				}else{
					self.$container.html(data);
					pjQ.$('html, body').animate({
				        scrollTop: self.$container.offset().top
				    }, 500);	
				}
			}).fail(function () {
				self.enableButtons.call(self);
			});
		},
		loadExtras: function () {
			var self = this,
				index = this.opts.index,
				params = 	{
								"theme": this.opts.theme,
								"locale": this.opts.locale,
								"hide": this.opts.hide,
								"index": this.opts.index
							};
			if (self.space_id !== null) {
				params = pjQ.$.extend(params, {
					"space_id": self.space_id
				});
			}
			pjQ.$.get([this.opts.folder, "index.php?controller=pjFront&action=pjActionExtras", "&session_id=", self.opts.session_id].join(""), params).done(function (data) {
				if (data.code != undefined && data.status == 'ERR') {
					hashBang("#!/IpBlocked");
				}else{
					self.$container.html(data);
					pjQ.$('html, body').animate({
				        scrollTop: self.$container.offset().top
				    }, 500);
				}
			}).fail(function () {
				self.enableButtons.call(self);
			});
		},
		loadCheckout: function () {			
			var self = this,
				index = this.opts.index,
				params = 	{
							"locale": this.opts.locale,
							"theme": this.opts.theme,
							"hide": this.opts.hide,
							"index": this.opts.index
						};
			if (self.space_id !== null) {
				params = pjQ.$.extend(params, {
					"space_id": self.space_id
				});
			}
			pjQ.$.get([this.opts.folder, "index.php?controller=pjFront&action=pjActionCheckout", "&session_id=", self.opts.session_id].join(""), params).done(function (data) {
				if (data.code != undefined && data.status == 'ERR') {
					hashBang("#!/IpBlocked");
				}else{
					self.$container.html(data);
					pjQ.$('html, body').animate({
				        scrollTop: self.$container.offset().top
				    }, 500);
					pjQ.$('.modal-dialog').css("z-index", "9999"); 
					
					var $reCaptcha = self.$container.find('#g-recaptcha');
					if ($reCaptcha.length > 0)
		            {
		                grecaptcha.render($reCaptcha.attr('id'), {
		                    sitekey: $reCaptcha.data('sitekey'),
		                    callback: function(response) {
		                        var elem = pjQ.$("input[name='recaptcha']");
		                        elem.val(response);
		                        elem.valid();
		                    }
		                });
		            }
					
					var captcha_url = self.opts.folder + "index.php?controller=pjFront&action=pjActionCheckCaptcha";
					if(self.opts.session_id != '')
					{
						captcha_url += "&session_id=" + self.opts.session_id
					}
					
					if (validate) 
					{
						var $form = pjQ.$('#pjCpbCheckoutform_'+ self.opts.index);
						$form.validate({
							rules: {
								captcha: {
									required: true,
									remote: captcha_url
								},
								"recaptcha": {
			                        remote: self.opts.folder + "index.php?controller=pjFront&action=pjActionCheckReCaptcha&session_id=" + self.opts.session_id
			                    }
							},
							onkeyup: false,
							ignore: ':hidden:not([id^="captchaContainer"]:visible #recaptcha)',
							errorElement: 'li',
							errorPlacement: function (error, element) {
								if(element.attr('name') == 'terms')
								{
									error.appendTo(element.siblings().find('ul'));
								}else{
									error.appendTo(element.next().find('ul'));
								}
							},
				            highlight: function(ele, errorClass, validClass) {
				            	var element = pjQ.$(ele);
				            	if(element.attr('name') == 'captcha')
								{
									element.parent().parent().parent().addClass('has-error');
								}else{
									element.parent().addClass('has-error');
								}
				            },
				            unhighlight: function(ele, errorClass, validClass) {
				            	var element = pjQ.$(ele);
				            	if(element.attr('name') == 'captcha')
								{
									element.parent().parent().parent().removeClass('has-error').addClass('has-success');
								}else{
									element.parent().removeClass('has-error').addClass('has-success');
								}
				            },
							submitHandler: function (form) {
								self.disableButtons.call(self);
								var $form = pjQ.$(form);
								pjQ.$.post([self.opts.folder, "index.php?controller=pjFront&action=pjActionCheckout", "&session_id=", self.opts.session_id].join(""), $form.serialize()).done(function (data) {
									if (data.status == "OK") {
										hashBang("#!/Preview");
									} else {
										// required value was blank (e.g. only invisible characters): show the standard required message
										var errs = {};
										pjQ.$.each(data.fields || [], function (i, name) {
											errs[name] = pjQ.$.validator.messages.required;
										});
										self.enableButtons.call(self);
										pjQ.$(form).validate().showErrors(errs);
									}
								}).fail(function () {
									self.enableButtons.call(self);
								});
								return false;
							}
						});
					}
				}
			});
		},
		loadPreview: function () {
			var self = this,
				index = this.opts.index,
				params = 	{
					"locale": this.opts.locale,
					"theme": this.opts.theme,
					"hide": this.opts.hide,
					"index": this.opts.index
				};
			pjQ.$.get([this.opts.folder, "index.php?controller=pjFront&action=pjActionPreview", "&session_id=", self.opts.session_id].join(""), params).done(function (data) {
				if (data.code != undefined && data.status == 'ERR') {
					hashBang("#!/IpBlocked");
				}else{
					self.$container.html(data);
					pjQ.$('html, body').animate({
				        scrollTop: self.$container.offset().top
				    }, 500);
					pjQ.$('.modal-dialog').css("z-index", "9999"); 
					if (validate) {
						pjQ.$('#pjCpbPreviewForm_'+ self.opts.index).validate({
							rules: {},
							onkeyup: false,
							onclick: false,
							onfocusout: false,
							submitHandler: function (form) {
								self.disableButtons.call(self);
								var $form = pjQ.$(form);
								pjQ.$.post([self.opts.folder, "index.php?controller=pjFront&action=pjActionSaveBooking", "&session_id=", self.opts.session_id].join(""), $form.serialize()).done(function (data) {
									if (data.code == "200") {
										self.getPaymentForm.call(self, data);
									} else {
										self.enableButtons.call(self);
										pjQ.$('#pjCpbPreviewMessage').html(data.text);
										pjQ.$('#pjCpbPreviewModal').modal('show');
									}
								}).fail(function () {
									self.enableButtons.call(self);
								});
								return false;
							}
						});
					}
				}
			});
		},
		getPaymentForm: function(obj){
			var self = this,
				index = this.opts.index;
			var params = {
					"locale": this.opts.locale,
					"hide": this.opts.hide,
					"index": this.opts.index,
					"booking_id": obj.booking_id, 
					"payment_method": obj.payment,
					"theme": this.opts.theme,
				};
			pjQ.$.get([this.opts.folder, "index.php?controller=pjFront&action=pjActionGetPaymentForm", "&session_id=", self.opts.session_id].join(""), params).done(function (data) {
				if (data.code != undefined && data.status == 'ERR') {
					hashBang("#!/IpBlocked");
				}else{
					self.$container.html(data);
					pjQ.$('html, body').animate({
				        scrollTop: self.$container.offset().top
				    }, 500);
					var $payment_form = self.$container.find("form[name='pjOnlinePaymentForm']").first();
					if ($payment_form.length > 0) {
						$payment_form.trigger('submit');
					}
				}
			}).fail(function () {
				log("Deferred is rejected");
			});
		}
	};
	
	window.CarParkBooking = CarParkBooking;	
})(window);