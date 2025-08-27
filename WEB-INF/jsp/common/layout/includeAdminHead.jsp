<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ include file="/WEB-INF/jsp/common/layout/includeCommon.jsp" %>

<meta http-equiv="Content-Type" content="text/html; charset=utf-8" />
<meta http-equiv="X-UA-Compatible" content="IE=edge,chrome=1">
<title>미래입찰연구소 관리자모드</title>

<link rel="stylesheet" href="/resources/admin/css/Import_ad.css" type="text/css" />
<link rel="stylesheet" href="/resources/admin/css/Add_ad.css" type="text/css" />
<link rel="stylesheet" href="/resources/js/lib/jstree/themes/default/style.css" />

<!-- JQuery -->
<script src="/resources/js/lib/jquery/jquery-1.11.2.min.js"></script>

<link rel="stylesheet" href="/resources/js/lib/jquery-ui-1.11.2.custom/jquery-ui.css" type="text/css" media="all" />
<script src="/resources/js/lib/jquery-ui-1.11.2.custom/jquery-ui.js" type="text/javascript"></script>

<!-- Script 초기화 -->
<script src="/resources/js/lib/anselm/anselm.init.js"></script>
<script src="/resources/js/lib/anselm/anselm.core.js"></script>
<script src="/resources/js/lib/anselm/anselm.util.js"></script>
<script src="/resources/js/lib/anselm/anselm.ajax.js"></script>
<script src="/resources/js/lib/anselm/anselm.comp.js"></script>

<style>
/* 툴팁 호출시 위치를 정확히 잡지 못해 강제로 position을 설정함. */
.tooltipster-base {position:absolute;}
/* 달력 공휴일 색상 control*/
.ui-datepicker-calendar > tbody td:first-child a { 
    COLOR: #f00; 
}

.ui-datepicker-calendar > tbody td:last-child a { 
    COLOR: blue; 
}

</style>