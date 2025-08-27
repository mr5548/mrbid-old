;(function(ASM) {
	
	if (!ASM.comp) {
		ASM.comp = {};
	};
	
	ASM.comp = {
		editor : function(selector, options) {
			
			if (!CKEDITOR) {
				throw('CKEDITOR가 로딩되지 않았습니다..');
			}

			// 에디터 옵션
			var defaultOptoins = {
					filebrowserUploadUrl : '/webcmm/ckeditor/imageUpload.do'
			};
			
			$(selector).ckeditor($.extend(defaultOptoins, options || {}));
		},
		calendar : function(selector, options) {
			
			var defaultOption = {
			        inline: true,
			        dateFormat: "yy-mm-dd",    /* 날짜 포맷 */
			        prevText: 'prev',
			        nextText: 'next',
			        showButtonPanel: true,    /* 버튼 패널 사용 */
			        changeMonth: true,        /* 월 선택박스 사용 */
			        changeYear: true,        /* 년 선택박스 사용 */
			        showOtherMonths: true,    /* 이전/다음 달 일수 보이기 */
			        selectOtherMonths: true,    /* 이전/다음 달 일 선택하기 */
			        showOn: "button",
			        buttonImage: "/resources/admin/images/common/an_btn_cal.gif",
			        buttonImageOnly: true,
			        minDate: '-30y',
			        closeText: '닫기',
			        currentText: '오늘',
			        showMonthAfterYear: true,        /* 년과 달의 위치 바꾸기 */
			        /* 한글화 */
			        monthNames : ['1월', '2월', '3월', '4월', '5월', '6월', '7월', '8월', '9월', '10월', '11월', '12월'],
			        monthNamesShort : ['1월', '2월', '3월', '4월', '5월', '6월', '7월', '8월', '9월', '10월', '11월', '12월'],
			        dayNames : ['일', '월', '화', '수', '목', '금', '토'],
			        dayNamesShort : ['일', '월', '화', '수', '목', '금', '토'],
			        dayNamesMin : ['일', '월', '화', '수', '목', '금', '토'],
			        showAnim: 'slideDown',
			        /* 날짜 유효성 체크 */
			        onClose: function( selectedDate ) {
			        //$('#fromDate').datepicker("option","minDate", selectedDate);
			        }
			}
			
		    $(selector).datepicker($.extend(defaultOption, options || {}));
		},
		addressPopup : function(options) {
			
			if (typeof(daum) == 'undefined') {
				alert('daum postcode.js가 설치 되지 않았습니다.');
				return false;
			}

	        new daum.Postcode(options).open();
		}
	}
	
})(ASM);
