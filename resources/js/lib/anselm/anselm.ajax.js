;(function(ASM) {
	
	if (!ASM.ajax) {
		ASM.ajax = {};
	};
	
	var proxyUrl = '/webcmm/rest/proxy/send.do';
	
	ASM.ajax = {

		valid : function(formSelector, options) {
			var validateOption = $.extend({
				onkeyup:false,
				onclick:false,
				onfocusout:false,
				ignore : [],
				showErrors:function(errorMap, errorList){
					if (errorList && errorList.length > 0) {
						alert(errorList[0].message);
						
						if ($(errorList[0].element).prop('type') == 'hidden') {
							
							var elementName = $(errorList[0].element).prop('name');
							$('[id^=' + elementName + ']').not(':hidden').eq(0).focus();
							
						} else {
							errorList[0].element.focus();
						}
					}
				}
			}, options || {});
			
			$(formSelector).validate(validateOption);
			
			return $(formSelector).valid();
		},
			
		/**
		 * Ajax 요청을 한다.
		 * 
		 * @param url
		 * @param method HTTP METHOD (get / post)
		 * @param options 옵션
		 *         - enableMessage  : 메시지 노출 여부 (default : true)
		 *         - process        : process result data 처리 사용 여부 (default : true)
		 *         - blockui        : 모달 (defalut : true)
		 *         - formSelector   : 대상 Form의 selector (default : null) 
		 *         - data           : 전송 데이터 (default : null)
		 *                            - formSelector가 우선순위가 더 높음
		 *                            - json 포맷으로 사용 { param1 : value1 }
		 *         - before         : 호출전 callback (default : null)
		 *         - success        : 성공시 callback
		 *         - fail           : 실패시 callback
		 * @description
		 *  1) 프로세스 처리 기능 제공
		 *   - 서버 사이드에 해당 기능 정의 되어 있어야 함.
		 *  2) Prox 기능 제공
		 *   - 호출 url이 Full 도메인으로 사용시 현재 location과 확인하여 proxy 처리 방식으로 호출
		 *   - 서버 사이드에 해당 기능 정의 되어 있어야 함.
		 * 
		 */
		send : function(url, method, options) {
			
			var requestId = Math.floor(Math.random() * 100000000);
			
			var opts = $.extend({
				enableAjaxForm : false, // ajaxForm 사용 여부
				enableMessage : true, // 메시지 노출 여부
				process : true, // process result data 처리 사용 여부
				blockui : true //모달
			}, options || {});

			// 데이터 검증
			if (opts.formSelector && options.validate) {
				if (!this.valid(opts.formSelector, options.validate)) {
					return false;
				}
			}
			
			// ajax 요청 option 세팅
			var settings = $.extend({
				type : method
				,async : true
				,cache : false
				,beforeSend : function(jqXHR, settings) {
					
					if ($.isFunction(opts.before) && !opts.before(jqXHR, settings)) {
						ASM.debug('[' + requestId + '] Ajax Before Process Cancel..');
						return false; 
					}
					
					if(opts.blockui){
						$.blockUI({message: "processing..."});
					}
					
					ASM.debug('[' + requestId + '] Ajax Before Process..92');
				}
				,error : function(xqXHR, textStatus, errorThrown) {
					ASM.debug('로그인이 필요한 경우');
					ASM.debug('[' + requestId + '] Ajax Error..');
					ASM.debug('로그인이 필요한 경우'+xqXHR);
					// 로그인이 필요한 경우
					if (xqXHR.status == 705) {
						alert('로그인이 필요한 메뉴 입니다.');
						ASM.send('/login.do');
					}
				}
				,complete : function(jqXHR, textStatus) {

					ASM.debug('[' + requestId + '] Ajax Complete..106');
					ASM.debug(jqXHR);
					
					if(opts.blockui){
						$.unblockUI();
					}
				}
			}, opts.option || {});

			// parameter 세팅
			if (opts.formSelector) {
				settings.data = $(opts.formSelector).serialize();
			} else if (opts.data) {
				settings.data = opts.data;
			}
			
			// 외부 도메인으로 요청시 Proxy를 이용한다.
			if (url.indexOf('http') == 0 && !ASM.equalsDomainPort(url)) {

				ASM.debug('[' + requestId + '] Proxy Ajax Call..');
				
				// proxy url 설정
				settings.url = proxyUrl;
				
				// 파라미터 설정
				if (typeof(settings.data) == 'object') {
					settings.data = $.extend({}, settings.data || { proxy_request_url : url.replace('?', '&') });
				} else if (typeof(settings.data) == 'string') {
					settings.data = settings.data + '&proxy_request_url=' + url.replace('?', '&');
				} else {
					settings.data = 'proxy_request_url=' + url.replace('?', '&');
				}

				// proxy에서 return 해주는 mime type 등은 해당 서버에서 제공하므로
				// success를 사용자가 직접 설정해줘야함.
				if ($.isFunction(opts.success)) {
					settings.success = function(data, textStatus, jqXHR) {

						ASM.debug('[' + requestId + '] Ajax Proxy Success..');
						
						opts.success(data, textStatus, jqXHR);
					}
				}
				
			// 일반 요청시 일반 방식으로 진행한다.
			} else {

				ASM.debug('[' + requestId + '] Default Ajax Call..');
				
				settings.url = url;
				
				if (opts.process) {
					// 성공시 callback 세팅
					
					settings.success = function(data, textStatus, jqXHR) {

						ASM.debug('[' + requestId + '] Ajax Process Success..162');
						
						var processResult = data.processResult;
					
						if (processResult) {

							ASM.debug('[' + requestId + '] Processing..');
							ASM.debug('[' + requestId + '] - resultCode : ' + processResult.resultCode);
							ASM.debug('[' + requestId + '] - message : ' + processResult.message);
							
							if (opts.enableMessage && processResult.message) {
								alert(processResult.message);
							}
						
							if (processResult.resultCode == 200) {																
								if ($.isFunction(opts.success)) {
									opts.success(data, processResult);
								}
							} else {
								if ($.isFunction(opts.fail)) {
									opts.fail(data, processResult);
								}
							}
						} else {
							
							opts.success(data, textStatus, jqXHR);
							
						}
					};
					
				} else {
					settings.success = function(data, textStatus, jqXHR) {

						ASM.debug('Ajax Default Success..');
						
						opts.success(data, textStatus, jqXHR);
					}
				}
				
			}

			// ajax 요청 debug
			ASM.debug('[' + requestId + '] Ajax Request..');
			ASM.debug(settings);
			
			// ajax 전송
			$.ajax(settings);
		},

		/**
		 * AjaxSubmit 요청을 한다.
		 * 
		 * @param url
		 * @param options 옵션
		 *         - enableMessage  : 메시지 노출 여부 (default : true)
		 *         - process        : process result data 처리 사용 여부 (default : true)
		 *         - blockui        : 모달창 (default : true)
		 *         - formSelector   : 대상 Form의 selector (default : null) 
		 *         - data           : 전송 데이터 (default : null)
		 *                            - formSelector가 우선순위가 더 높음
		 *                            - json 포맷으로 사용 { param1 : value1 }
		 *         - before         : 호출전 callback (default : null)
		 *         - success        : 성공시 callback
		 *         - fail           : 실패시 callback
		 * @description
		 *  1) 프로세스 처리 기능 제공
		 *   - 서버 사이드에 해당 기능 정의 되어 있어야 함.
		 * 
		 */
		form : function(formSelector, url, options) {

			var actionUrl = url;
			
			if (actionUrl.indexOf('?') > 0) {
				actionUrl += '&X-Requested-With=AjaxFormRequest';
			} else {
				actionUrl += '?X-Requested-With=AjaxFormRequest';
			}
			
			var requestId = Math.floor(Math.random() * 100000000);

			var opts = $.extend({
				enableAjaxForm : false, // ajaxForm 사용 여부
				enableMessage : true, // 메시지 노출 여부
				process : true, // process result data 처리 사용 여부
				blockui : true //모달
			}, options || {});

			// 데이터 검증
			if (formSelector && options.validate) {
				if (!this.valid(formSelector, options.validate)) {
					return false;
				}
			}
			
			// ajax 요청 option 세팅
			var settings = $.extend({
				type : 'post'
				,async : true
				,cache : false
				,beforeSubmit : function(formData, jqForm, options) {
					
					if ($.isFunction(opts.before) && !opts.before(formData, jqForm, options)) {
						ASM.debug('[' + requestId + '] Ajax Before Process Cancel..');
						return false; 
					}

					if(opts.blockui){
						$.blockUI({message: "processing..."});
					}
					
					ASM.debug('[' + requestId + '] Ajax Before Process..');
				}
			}, opts.option || {});
			
			ASM.debug('[' + requestId + '] Default Ajax Call..');
			
			settings.url = actionUrl;
			
			if (opts.process) {
				// 성공시 callback 세팅
				settings.success = function(responseText, statusText, xhr, $form) {
					$.unblockUI();

					ASM.debug('[' + requestId + '] Ajax form Process Success..');
					
					var data = responseText;
				 
					var pattern = /<[^>]+>/g; //<pre>태그 제거
					 
					//data = data.replace(pattern, '');
					   
					//data = $.parseJSON(data);
					var processResult = data.processResult;
					
					if (processResult) {

						ASM.debug('[' + requestId + '] Ajax form Processing..');
						ASM.debug('[' + requestId + '] - Ajax form resultCode : ' + processResult.resultCode);
						ASM.debug('[' + requestId + '] - Ajax form message : ' + processResult.message);
						
						if (opts.enableMessage && processResult.message) {
							alert(processResult.message);
						}
					
						if (processResult.resultCode == 200) {
							if ($.isFunction(opts.success)) {
								opts.success(data, processResult);
							}
						} else {
							if ($.isFunction(opts.fail)) {
								opts.fail(data, processResult);
							}
						}
					} else {					
						opts.success(responseText, statusText, xhr, $form);
						
					}

					ASM.debug('[' + requestId + '] Ajax form Complete..');
					ASM.debug(xhr);
					
				};
				
			} else {
				settings.success = function(responseText, statusText, xhr, $form) {
					if(opts.blockui){
						$.unblockUI();
					}
					
					ASM.debug('Ajax form Default Success..');
					
					opts.success(responseText, statusText, xhr, $form);

					ASM.debug('[' + requestId + '] Ajax form Complete..');
					ASM.debug(xhr);
					
				}
			}
			
	        $(formSelector).ajaxSubmit(settings); 
		}
	
		/**
		 * POST 방식으로 ajax 요청을 한다.
		 * 
		 * @param url
		 */
		,post : function(url, options) {
			this.send(url, 'post', options);
			
		}
	
		/**
		 * GET 방식으로 ajax 요청을 한다.
		 * 
		 * @param url
		 */
		,get : function(url, options) {
			this.send(url, 'get' , options);
			
		}
	
		/**
		 * GET 방식으로 ajax 요청을 한다.
		 * 
		 * @param url
		 */
		,html : function(url, appendSelector, data) {
			
			var options = {
				process : false,
				data : data,
				success : function (data) {
					$(appendSelector).html(data);
				}
			}
			
			this.send(url, 'post' , options);
			
		}
		
		,layer : function(opt) {
			
			var ajaxOption = {
				enableMessage : false,
				prcess : false,
				data : opt.data,
				success : function (html) {
					
					var layerId = 'anselm_layer_popup_' + Math.floor(Math.random() * 100000) + 1;
					
					var $layerContainer = $('<div/>');
					var $layerComponent;
					
					$layerContainer.attr({
						id : layerId
					});
					$layerContainer.html(html);
					$layerContainer.appendTo('body');

					var option = $.extend({
						onClose: function() {
							
							if ($layerComponent) {
								$layerComponent.remove();
							}
							$layerContainer.remove();
							
							return true;
						}
					}, opt.layerOption || {});
					
					console.log('layer - option');
					console.log(option);
					
					if (opt.layerSelector) {
						$layerComponent = $(opt.layerSelector).bPopup(option);
					} else {
						
						console.log($layerContainer.find('*:first'));
//						$('#' + layerId).bPopup(option);
						$layerComponent = $layerContainer.find('*:first').bPopup(option);
					}
				}
			}
			
			console.log('layer - ajaxoption')
			console.log(ajaxOption);
			
			this.send(opt.url, 'post' , ajaxOption);
		}
	}
	
})(ASM);
