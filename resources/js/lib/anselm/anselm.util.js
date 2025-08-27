;(function(ASM) {
	
	if (!ASM.util) {
		ASM.util = {};
	};
	
	ASM.util = {

		/**
		 * 공백인지 확인 합니다.
		 * @param str
		 */
		isEmpty : function(str) {
			return typeof(str) == 'undefined' || str == '';
		}

		/**
		 * 공백이 아닌지 확인합니다.
		 * @param str
		 */
		,isNotEmpty : function(str) {
			return !this.isEmpty(str);
		}

		/**
		 * 사이즈만큼 좌측 공백을 채워넣습니다.
		 * @param str
		 * @param size
		 * @param def
		 */
		,leftPad : function(str, size, def) {
			var res = '' + str;
			var interval = size - res.length;
			
			for (var i = 0; i < interval; i++) {
				res = def + res;
			}
			
			return res;
		}

		/**
		 * 사이즈만큼 우측 공백을 채워넣습니다.
		 * @param str
		 * @param size
		 * @param def
		 */
		,rightPad : function(str, size, def) {
			var res = '' + str;
			var interval = size - res.length;
			
			for (var i = 0; i < interval; i++) {
				res = res + def;
			}
			
			return res;
		}

		/**
		 * null을 대체 합니다.
		 * @param str
		 * @param def
		 */
		,defaultString : function(str, def) {
			return !$.isEmptyObject(str) ? str : def;
		}

		/**
		 * null을 대체 합니다.
		 * @param str
		 * @param def
		 */
		,defaultNumber : function(num, def) {
			return !$.isEmptyObject(num) ? num : def;
		}

		/**
		 * null을 대체 합니다.
		 * @param str
		 * @param def
		 */
		,defaultObject : function(obj, def) {
			return !$.isEmptyObject(obj) ? obj : def;
		}

		/**
		 * 텍스트를 변환합니다.
		 * @param str
		 * @param searchStr
		 * @param replaceStr
		 */
		,replaceAll : function(str, searchStr, replaceStr) {

			if (this.isEmpty(str)) return '';
			
			var resStr = '';
			var strArr = str.split(searchStr);
			
			for (var i = 0; i < strArr.length; i++) {
				resStr += strArr[i];
				
				if (i < strArr.length - 1) {
					resStr += replaceStr;
				}
			}
			
			return resStr;
		}

		/**
		 * 영문인지 확인한다.
		 * @param value
		 */
		,isAlpha : function(value) {
			return /^[a-zA-Z]+$/.test(value);
		}

		/**
		 * 영문/숫자인지 확인한다.
		 * @param value
		 */
		,isAlphaNumeric : function(value) {
			return /^\w+$/i.test(value);
		}

		/**
		 * 영문/숫자/공백인지 확인한다.
		 * @param value
		 */
		,isAlphaNumericSpace : function(value) {
			
		}

		/**
		 * 영문/한글인지 확인한다.
		 * @param value
		 */
		,isAlphaHangul : function(value) {
			return /^[가-힣a-zA-Z]+$/.test(value);
			
		}

		/**
		 * 영문/한글/공백인지 확인한다.
		 * @param value
		 */
		,isAlphaHangulSpace : function(value) {
			return /^[a-zA-Z가-힣 ]+$/.test(value);
		}

		/**
		 * 영문/숫자/한글인지 확인한다.
		 * @param value
		 */
		,isAlphaNumericHangul : function(value) {
			return /^[a-zA-Z0-9가-힣]+$/.test(value);
		}

		/**
		 * 영문/숫자/한글/공백인지 확인한다.
		 * @param value
		 */
		,isAlphaNumericHangulSpace : function(value) {
			return /^[a-zA-Z0-9가-힣 ]+$/.test(value);
		}

		/**
		 * 영문/공백인지 확인한다.
		 * @param value
		 */
		,isAlphaSpace : function(value) {
			return /^[a-zA-Z ]+$/.test(value);
		}

		/**
		 * 숫자인지 확인한다.
		 * @param value
		 */
		,isNumeric : function(value) {
			return /^[0-9]+$/.test(value);
		}

		/**
		 * 숫자/공백인지 확인한다.
		 * @param value
		 */
		,isNumericSpace : function(value) {
			return /^[0-9 ]+$/.test(value);
		}

		/**
		 * 숫자/한글인지 확인한다.
		 * @param value
		 */
		,isNumericHangul : function(value) {
			return /^[0-9가-힣]+$/.test(value);
		}

		/**
		 * 숫자/한글/공백인지 확인한다.
		 * @param value
		 */
		,isNumericHangulSpace : function(value) {
			return /^[0-9가-힣 ]+$/.test(value);
		}

		/**
		 * 한글인지 확인한다.
		 * @param value
		 */
		,isHangul : function(value) {
			return /^[가-힣]+$/.test(value);
		}

		/**
		 * 한글/공백인지 확인한다.
		 * @param value
		 */
		,isHangulSpace : function(value) {
			return /^[가-힣 ]+$/.test(value);
		}

		/**
		 * 사업자번호를 확인한다.
		 * @param value
		 */
		,isSSN : function(value) {

			value = value.replace("-", "");
			
			if (/[^0-9-]+/.test(value))
				return false;

			var ssnCheck = 0;
			for (var i = 0; i < 12; i++) {
				ssnCheck += (i % 8 + 2) * value.charAt(i);
			}
			ssnCheck = (11 - ssnCheck % 11) % 10;

			if(ssnCheck != value.charAt(12)) {				
				return false;
			}

			return true;
			
		}

		/**
		 * 사업자번호를 확인한다.
		 * @param value
		 */
		,isBSSN : function(value) {

			value = value.replace("-", "");
			value = value.replace("-", "");
			
			var sum = 0;
			var getlist =new Array(10);
			var chkvalue =new Array("1","3","7","1","3","7","1","3","5");
			for(var i=0; i<10; i++) { getlist[i] = value.substring(i, i+1); }
			for(var i=0; i<9; i++) { sum += getlist[i]*chkvalue[i]; }
			sum = sum + parseInt((getlist[8]*5)/10);
			sidliy = sum % 10;
			sidchk = 0;
			
			if (sidliy != 0) {
				sidchk = 10 - sidliy;
			} else {
				sidchk = 0;
			}
			
			if(sidchk != getlist[9]) {
				return false;
			}
			
			return true;
		}

		/**
		 * input value를 병합 한다.
		 * 
		 * ex) ASM.util.joinInput('-', '#phone1', '#phone2', '#phone3')
		 * 
		 * @param delim
		 * @param selector..
		 */
		,joinInput : function() {
			
			var delim = arguments[0];
			var value = '';
			
			for (var i = 1; i < arguments.length; i++) {
				
				if (i > 1) {
					value += delim;
				}
				
				value += $(arguments[i]).val();
			}
			
			return value;
		}

		/**
		 * input value를 병합 한다.
		 * 
		 * ex) ASM.util.joinInput('#phone', '-', '#phone1', '#phone2', '#phone3')
		 * 
		 * @param target
		 * @param delim
		 * @param selector..
		 */
		,joinInputTo : function() {
			
			var $target = $(arguments[0]);
			var delim = arguments[1];
			var value = '';
			
			for (var i = 2; i < arguments.length; i++) {
				
				if (i > 2) {
					value += delim;
				}
				
				value += $(arguments[i]).val();
			}
			
			$target.val(value);
			
			return value;
		}

		/**
		 * 데이트 타입으로 변환합니다.
		 * @param str
		 * @param def
		 */
		,toDate : function(datetime) {
			var dateStr = '';
			
			if (datetime.length == 14) {
				dateStr = datetime.substring(4, 6)
							+ '/' + datetime.substring(6, 8)
							+ '/' + datetime.substring(0, 4)
							+ ' ' + datetime.substring(8, 10)
							+ ':' + datetime.substring(10, 12)
							+ ':' + datetime.substring(12);
			} else if (datetime.length == 8) {
				dateStr = datetime.substring(4, 6)
							+ '/' + datetime.substring(6, 8)
							+ '/' + datetime.substring(0, 4)
							+ ' ' + datetime.substring(8);;
							
			} else {
				return null;
			}
			
			return new Date(dateStr);
		}
		
		/**
		 * 날짜를 특정 포멧에 맞게 변경 합니다. (Date 객체에 format 메서드가 확장되어 있어야함)
		 * 
		 * @param sec
		 * @param format
		 */
		,formatByDate : function(date, format) {
			try {
				if (typeof(date) == 'string') {
					return this.toDate(date).format(format);
				} else {
					return date.format(format);
				}
			} catch (e) {
//				console.error(e);
				return date;
			}
		}
		
		/**
		 * 금액표시
		 */
		,set_comma : function(n) {
		    var reg = /(^[+-]?\d+)(\d{3})/;
		    n += '';
		    while (reg.test(n))
		     n = n.replace(reg, '$1' + ',' + '$2');

		    return n;
		}
	}
	
})(ASM);