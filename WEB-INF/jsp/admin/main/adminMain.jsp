<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ include file="/WEB-INF/jsp/common/layout/includeCommon.jsp" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head>
	<jsp:include page="/WEB-INF/jsp/common/layout/includeAdminHead.jsp" />
	<script src="//code.jquery.com/ui/1.11.4/jquery-ui.js"></script>
    <link rel="stylesheet" type="text/css" href="/resources/js/lib/tooltipster-master/css/tooltipster.css" />
</head>

<body>
<table class="layout">

	<tr>
		<td class="lay_td01" valign="top" colspan="2">	
			<%--
			<div class="toggler">
			  <div id="effect" class="ui-widget-content ui-corner-all">
			    <h3 class="ui-widget-header ui-corner-all">Effect</h3>
			    <p>
			      Etiam libero neque, luctus a, eleifend nec, semper at, lorem. Sed pede. Nulla lorem metus, adipiscing ut, luctus sed, hendrerit vitae, mi.
			    </p>
				<p><button id="button" class="ui-state-default ui-corner-all" onclick="runEffect();">Run Effect</button></p>
			  </div>
			</div>
			 --%>
			<!--[Top]-->
			<jsp:include page="/WEB-INF/jsp/common/layout/includeAdminTop.jsp" />
			<!--[Top End]-->
		</td>
	</tr>

	<tr>
		<td class="lay_td02" valign="top">
			<!--[Left]-->
			<jsp:include page="/WEB-INF/jsp/common/layout/includeAdminLnb.jsp" />
			<!--[Left End]-->
		</td>


		<td class="lay_td03" valign="top">

			<!--[body]-->
			<div class="body">
			
					미래입찰 관리자 모드입니다.
					
					사내직원만 사용가능한 업무시스템입니다.

			</div>
			<!--[body End]-->

		</td>
	</tr>


	<tr>
		<td class="lay_td04" valign="top" colspan="2">
			<!--[Footer]-->
			<jsp:include page="/WEB-INF/jsp/common/layout/includeAdminFooter.jsp" />
			<!--[Footer End]-->
		</td>
	</tr>

</table>
<!-- Script Defined -->
<jsp:include page="/WEB-INF/jsp/common/layout/includeScript.jsp" />

<script type="text/javascript">
$(document).ready(function() {
	<c:if test="${resultInt>0}">
	if(ASM.getCookie("callMemoPop")!='Y'){
		//영업부 통화관리 팝업
		ASM.open('/admin/member/callMemoListPopup.do', {
			width : 833,
			height : 482
		});
	}
	</c:if>
	
	/*********************************************************************
	* popup호출
	*********************************************************************/
	<c:forEach items="${popupList}" var="result" varStatus="status">
	if(ASM.getCookie("mrpopup${result.no}")!='Y'){
	ASM.open('/board/popup/preview.do?no=${result.no}', {
		width : '${result.width}',
		height : '${result.height}',
		scrollbars : 'yes',
		target : 'popup${status.count}',
		left:'${status.count*100}',
		top:'${status.count*100}'
	});
	}
	</c:forEach>
});

function runEffect() {

    // get effect type from

    var selectedEffect = "blind";



    // most effect types need no options passed by default

    var options = {};

    // some effects have required parameters

    if ( selectedEffect === "scale" ) {

      options = { percent: 0 };

    } else if ( selectedEffect === "transfer" ) {

      options = { to: "#button", className: "ui-effects-transfer" };

    } else if ( selectedEffect === "size" ) {

      options = { to: { width: 200, height: 60 } };

    }



    // run the effect

    $( "#effect" ).effect( selectedEffect, options, 500, callback );

  };
  
  function callback() {
      setTimeout(function() {
        $( "#effect" ).removeAttr( "style" ).hide().fadeIn();
      }, 1000 );
    };




</script>

</body>
</html>