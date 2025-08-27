<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ include file="/WEB-INF/jsp/common/layout/includeCommon.jsp" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head>

	<meta http-equiv="Content-Type" content="text/html; charset=utf-8" />

	<link rel="stylesheet" href="/js/lib/jstree/themes/default/style.css" />
	
	<!-- JQuery -->
	<script src="/resources/js/lib/jquery/jquery-1.11.2.min.js"></script>
	
	<!-- Anselm Lib 초기화 -->
	<script src="/resources/js/lib/anselm/anselm.init.js"></script>
	<script src="/resources/js/lib/anselm/anselm.core.js"></script>
	<script src="/resources/js/lib/anselm/anselm.util.js"></script>
	<script src="/resources/js/lib/anselm/anselm.ajax.js"></script>
	<script src="/resources/js/lib/anselm/anselm.comp.js"></script>
</head>
<body>

<form name="sqlForm" method="post" action="/mysql/explain.do">
<label for="mySqlExplan">mySqlExplan : </label>
<input text="text" name="mySqlExplan" id="mySqlExplan" value="Y" />
<label for="sqlId">SQL ID : </label>
<input text="text" name="sqlId" id="sqlId" style="width:600px;" />

<div id="paramContainer">
</div>

<input type="submit" value="전송" />
<Input type="text" id="paramName" />
<input type="button" id="btn_add_parameter" value="파라미터 추가" />
</form>

<form name="paramForm" method="post" action="/mysql/explain.do">
<Input type="text" id="param" style="width:600px;" />
<input type="button" id="btn_param_convert" value="변환" />
</form>

<!-- Script Defined -->
<jsp:include page="/WEB-INF/jsp/common/layout/includeScript.jsp" />

<script type="text/javascript">
$(document).ready(function() {
	
	$('#btn_add_parameter').bind('click', function(e) {
		e.preventDefault();
		
		var paramName = $('#paramName').val();
		
		$('#paramName').val('');
		
		$('#paramContainer').append(makeParameter(paramName));
	});
	
	$('#btn_param_convert').bind('click', function(e) {
		
		var paramArr = $('#param').val().split('&');
		
		for (var i = 0; i < paramArr.length; i++) {
			var arr = paramArr[i].split('=');

			if (!$.isEmptyObject(arr[0])) {
				$('#paramContainer').append(makeParameter(arr[0], arr[1]));
			}
			
		}
	});
	
	function makeParameter(name, value) {
		var $div = $('<div/>');
		var $label = $('<label />').text(name);
		var $param = $('<input />').attr({
			type : 'text',
			name : name
		}).val(value);
		var $del = $('<input />').attr({
			type : 'button'
		}).val('삭제').bind('click', function() {
			$(this).parent().remove();
		});
		
		$div.append($label);
		$div.append($param);
		$div.append($del);

		return $div;
	}
});
</script>
</body>
</html>