<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ include file="/WEB-INF/jsp/common/layout/includeCommon.jsp" %>

<script type='text/javascript'>

var CKEditorFuncNum = '${CKEditorFuncNum}';
var imageUrl = '${imageUrl}';
var message = '${message}';

window.parent.CKEDITOR.tools.callFunction(CKEditorFuncNum, imageUrl, message)
</script>