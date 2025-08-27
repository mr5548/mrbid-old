;(function(ASM) {
	
	/**
	 * 디버그
	 * 
	 * @param url
	 */
	ASM.debug = function(message, level) {
		console.log(message);
		
	}

	/**
	 * 로그
	 * 
	 * @param url
	 */
	ASM.log = function(message, level) {
		console.log(message);
	}

	/**
	 * 에러
	 * 
	 * @param url
	 */
	ASM.error = function(message, level) {
		console.log(message);
	}

	/**
	 * 프로토콜을 조회한다.
	 * 
	 * @param url
	 */
	ASM.error = function(message, level) {
		console.error(message);
	}
	
	/**
	 * 프로토콜을 조회한다.
	 * 
	 * @param url
	 */
	ASM.getProtocol = function(url) {
		
		var href = url || location.href;
		var urlArr = href.split('//');
		
		return urlArr[0];
	}

	/**
	 * 도메인을 조회한다.
	 * 
	 * @param url
	 */
	ASM.getDomain = function(url) {
		
		var href = url || location.href;
		var urlArr = href.split('/');
		var domainArr = urlArr[2];
		
		var domain = domainArr.split(':')[0];
		
		return domain;
		
	}

	/**
	 * 포트를 조회한다.
	 * 
	 * @param url
	 */
	ASM.getPort = function(url) {
		
		var href = url || location.href;
		var urlArr = href.split(':');
		
		return urlArr.length > 2 ? urlArr[2].split('/')[0] : '';
	}

	/**
	 * 도메인을 조회한다.
	 * 
	 * @param url
	 */
	ASM.getDomainPort = function(url) {
		
		var domain = ASM.getDomain(url);
		var port = ASM.getPort(url);
		
		return port != '' ? domain + ':' + port : domain;
		
	}
	
	/**
	 * 프로토콜 및 도메인 포트를 조회한다.
	 * 
	 * @param url
	 */
	ASM.getProtocolDomainPort = function(url) {
		
		var href = url || location.href;
		var urlArr = href.split('/');
		
		urlArr.length = 3;
		
		var domain = urlArr.join('/');
		
		return domain;
	}

	
	/**
	 * 프로토콜 및 도메인을 조회한다.
	 * 
	 * @param url
	 */
	ASM.getProtocolDomain = function(url) {
		return ASM.getProtocolDomainPort(url).split(':')[0];
	}

	/**
	 * 동일한 도메인과 포트인지 확인한다.
	 * 
	 * @param url
	 */
	ASM.equalsDomainPort = function(url) {
		return ASM.getDomainPort() == ASM.getDomainPort(url);
	}

	/**
	 * 요청 URI를 조회한다.
	 * 
	 * @param url
	 */
	ASM.getRequestURI = function(url) {
		
		var href = url || location.href;
		var urlArr = href.split('?')[0].split('/');

		return '/' + urlArr.slice(3).join('/');
	}

	/**
	 * 요청 URL을 조회한다.
	 * 
	 * @param url
	 */
	ASM.getRequestURL = function(url) {
		return url || location.href;
	}
	
	/**
	 * URL에서 파라미터 스트링을 가져온다.
	 * 
	 * @param sec
	 * @param format
	 */
	ASM.getParameterString = function(url) {
		var target = url || location.href;
		
		return typeof(target) == 'string' && target.indexOf('?') > -1 ? target.split('?')[1] : target;
	}

	/**
	 * URL에서 파라미터 값을 조회한다.
	 * 
	 * @param sec
	 * @param format
	 */
	ASM.getParameter = function(key, url) {
		
		var values = this.getParameterValues(key, url);
		
		return values.length > 0 ? values[0] : '';
	}

	/**
	 * URL에서 파라미터명 배열을 조회한다.
	 * 
	 * @param sec
	 * @param format
	 */
	ASM.getParameterNames = function(url) {
		
		var nameList = new Array();
		
		var paramStr = this.getParameterString(url);
		var paramArr = paramStr.split("&");
		
		for (var i = 0; i < paramArr.length; i++) {
			var paramKey = paramArr[i].split('=')[0];
			
			nameList.push(paramKey);
		}
		
		return nameList;
	}

	/**
	 * URL에서 파라미터값 배열을 조회한다.
	 * 
	 * @param sec
	 * @param format
	 */
	ASM.getParameterValues = function(key, url) {
		
		var valueList = new Array();
		
		var paramStr = this.getParameterString(url);
		var paramArr = paramStr.split("&");
		
		for (var i = 0; i < paramArr.length; i++) {
			var paramKey = paramArr[i].split('=')[0];
			var paramValue = paramArr[i].split('=')[1];
			
			if (paramKey == key) {
				valueList.push(paramValue);
			}
		}
		
		return valueList;
		
	}

	/**
	 * 페이지를 이동 한다.
	 */
	ASM.send = function(url, method, target) {

		var $form = $('<form/>');
		
		if (method) {
			$form.prop('method', method);
		}
		
		if (target) {
			$form.prop('target', target);
		}
		
		var urlArr = url.split("?");
		
		// action 설정
		$form.attr('action', urlArr[0]);
		
		if (urlArr.length > 1) {
			var paramsArr = urlArr[1].split('&');
			
			for (var i = 0; i < paramsArr.length; i++) {
				var paramArr = paramsArr[i].split('=');
				
				$form.append($('<input/>').attr({
					type : 'hidden',
					name : paramArr[0]
				}).val(paramArr[1]));
			}
		}

		$form.appendTo('body').submit().remove();
	}

	/**
	 * Document를 reloading 시킨다.
	 */
	ASM.reload = function(url) {
		location.reload();
	}

	/**
	 * Popup을 호출한다.
	 * 
	 * - url : 요청 URL
	 * - target : 팝업타겟 (팝업은 내부에서 띄움)
	 * - width : 팝업넓이
	 * - height : 팝업높이
	 * - params : 전송되는 파라미터
	 */
	ASM.open = function (url, options) {

		var opts = {
			target : '_popup',
			width : 640,
			height : 800,
			toolbar : "no",
			location : "no",
			scrollbars : "no",
			left : 100,
			top : 100,
			params : {
				
			}
		};

		opts = $.extend(opts, options);
		
		for (var key in opts.params) {
			
			if (url.indexOf('?') > 0) {
				url += '&' + key + '=' + eval('opts.params.' + key);
			} else {
				url += '?' + key + '=' + eval('opts.params.' + key);
			}
		}
		
		window.open(url, opts.target, 'width=' + opts.width +', height=' + opts.height + ', toolbar=' + opts.toolbar + ', location=' + opts.location + ', scrollbars=' + opts.scrollbars+ ', left=' + opts.left+ ', top=' + opts.top);

	}

	/**
	 * 쿠키를 설정한다.
	 * 
	 * - name : 이름
	 * - value : 값
	 * - day : 유지일
	 * - path : 경로
	 * - domain : 도메인
	 * - secure : 보안여부
	 */
	ASM.setCookie = function(name, value, day, path, domain, secure) {
		var cookie = name + "=" + escape(value);
		
		if (day) {
		  var expires = new Date();
		  expires.setDate(expires.getDate() + day);
		  
		  cookie += "; expires=" + expires.toGMTString();
		}
		
		if (path) {
			cookie += "; path=" + escape (path);
		}
		
		if (domain) {
			cookie += "; domain=" + escape (domain);
		}
		
		if (secure) {
			cookie += "; secure";
		}
		
		document.cookie = cookie;
	}

	/**
	 * 쿠키를 조회한다.
	 * 
	 * - name : 이름
	 */
	ASM.getCookie = function(name) {
		var results = document.cookie.match ( '(^|;) ?' + name + '=([^;]*)(;|$)' );
		return results ? unescape(results[2]) : null;
	}

	/**
	 * 쿠키를 삭제한다.
	 * 
	 * - name : 이름
	 */
	ASM.removeCookie = function(name) {
		  var date = new Date ( );  // current date & time
		  date.setTime(date.getTime() - 1);
		  document.cookie = name += "=; expires=" + date.toGMTString();
		
	}

	/**
	 * 브라우저의 Locale을 조회한다.
	 * 
	 * - name : 이름
	 */
	ASM.getBrowserLocale = function() {
		return navigator.language ? navigator.language : navigator.userLanguage;
	}

	/**
	 * 화면 프린트
	 * 
	 * - target : 프린트 대상 (selector 또는 html)
	 */
	ASM.print = function(target) {

		var $printContainer = $('<div/>');
		
		if (target) {

			// target이 selector 형태인 경우 내부에서 selector의 html을 등록한다.
			if (target.indexOf('#') > -1
					|| target.indexOf('.') > -1) {
				
				$printContainer.append($(target).clone().wrapAll("<div/>").parent().html());
				
			// selector가 아니면 html로 인식하여 등록한다.
			} else {
				
				$printContainer.append(target);
				
			}
			
			// body 영역을 숨기고 복사 영역 등록
			$('body > *').hide();
			$('body').append($printContainer);
			
			// 프린트
			window.print();
			
			// 복사할 영역 삭제 후 body 영역을 노출
			$printContainer.remove();
			$('body > *').show();
			
		} else {

			// 프린트
			window.print();
		}
	}

	/**
	 * 화면 프린트
	 * 
	 * - target : 프린트 대상 (selector 또는 html)
	 */
	ASM.bookmark = function(url, title) {
		
		// Internet Explorer
		if(document.all) {
			try {
				window.external.AddFavorite(url, title);
			} catch (e) {
			   alert("Ctrl+D키를 누르시면 즐겨찾기에 추가하실 수 있습니다.");
			}
		// Firefox
		} else if (window.sidebar) {
		    window.sidebar.addPanel(title, url, ""); 
		// Opera
		} else if(window.opera && window.print) {
			var elem = document.createElement('a'); 
			elem.setAttribute('href',url); 
			elem.setAttribute('title',title); 
			elem.setAttribute('rel','sidebar'); 
			elem.click(); 
		} else {
		   alert("Ctrl+D키를 누르시면 즐겨찾기에 추가하실 수 있습니다.");
		}
	}
	
})(ASM);