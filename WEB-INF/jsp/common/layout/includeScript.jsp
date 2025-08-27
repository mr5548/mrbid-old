<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<script src="/resources/js/common.js?ver=4"></script>

<!-- JS Library -->
<script type="text/javascript" src="/resources/js/lib/ckeditor/ckeditor.js"></script>
<script src="/resources/js/lib//ckeditor/adapters/jquery.js"></script>

<!-- Jquery PlugIn -->
<script type="text/javascript" src="/resources/js/lib/validate/jquery.validate.js"></script>
<script type="text/javascript" src="/resources/js/lib/validate/additional-methods.js?ver=1"></script>
<script type="text/javascript" src="/resources/js/lib/validate/additional-messages.js"></script>
<script type="text/javascript" src="/resources/js/lib/blockui-master/jquery.blockUI.js"></script>
<script type="text/javascript" src="/resources/js/lib/tooltipster-master/js/jquery.tooltipster.js"></script>
<script type="text/javascript" src="/resources/js/lib/form-master/jquery.form.js"></script>

<script type="text/javascript" src="/resources/js/lib/jstree/jstree.js"></script>
<script type="text/javascript" src="/resources/js/lib/jstree/jstree.checkbox.js"></script>
<script type="text/javascript" src="/resources/js/lib/jstree/jstree.wholerow.js"></script>

<!-- <script type="text/javascript" src="/resources/js/lib/bpopup/jquery.bpopup.min.js"></script> -->
<script type="text/javascript" src="/resources/js/lib/bpopup/jquery.bpopup.js"></script>

<script type="text/javascript" src="/resources/js/lib/anselm/jquery.plugin/jquery.formatter-1.0.0.js"></script>

<script type="text/javascript" src="/resources/js/common.js?ver=4"></script>
<c:choose>
	<c:when test="${accessPageType eq 'admin' }" >
		<!-- 어드민인 경우 admin.js 추가 -->
		<script type="text/javascript" src="/resources/js/admin.js"></script>
	</c:when>
	<c:otherwise>
		<!-- 사용자인 경우 admin.js 추가 -->
		<script type="text/javascript" src="/resources/js/front.js"></script>
	</c:otherwise>
</c:choose>

<!--[Top Navi JS]-->
<script type="text/javascript" src="/resources/js/navi.js"></script>
<!--[//Top Navi JS]-->