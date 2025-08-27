<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ include file="/WEB-INF/jsp/common/layout/includeCommon.jsp" %>
<%--
/**
 * 사용자 포인트조회
 * @since 2015.11.09
 * @version 1.0
 * @see
 * <pre>
 *  == 개정이력(Modification Information) ==
 *   수정일      		수정자           수정내용
 *  -------    		--------    ---------------------------
 * </pre>
 */
--%>
<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head>
	<jsp:include page="/WEB-INF/jsp/common/layout/includeFrontHead.jsp" />
</head>
<body>

<div class="">

	<!--[Top]-->
	<jsp:include page="/WEB-INF/jsp/common/layout/includeFrontTopNew.jsp" />
	<!--[Top End]-->

	<!--[Content]-->
	<%-- <div class="Middle print_target">
		<!-- 적립 -->
		<div class="div_margin14">
			<div class="content_ico_div3 div_margin10" style="float:left;margin-left:15px;">
				<span class="fb">누적포인트: <fmt:formatNumber value="${pointInfo.tmi_tpoint}" pattern="#,###" /></span>
				<span class="fb" style="margin-left:20px">총포인트:</span> <span class="red"><fmt:formatNumber value="${pointInfo.tmi_point}" pattern="#,###" /></span>
				<span class="fb" style="margin-left:20px">사용포인트: <fmt:formatNumber value="${pointInfo.tmi_spoint}" pattern="#,###" /></span>
			</div> 
			<div class="div_margin10" style="float:right;margin-right:15px;">
			</div>
		</div>
		<div id="listDiv1">
			<form name="searchForm" id="searchForm">
			<input type="hidden" name="searchTplType" value="${search.searchTplType}"/>
			</form>
		</div>
		<!--// 적립 -->
		
	</div> --%>
	<!--[Content End]-->
	
	<!--[Content 2021.09.17]-->
	<div id="content" class="Middle print_target">
    
    	<div class="sub_visual">
        	<div>
                <p class="tit">포인트조회</p>
        	</div>
            <p class="left_bg"></p>
        	<p class="right_bg"></p>
        </div> <!-- //sub_visual -->

		<div class="navi">
        	<div class="navi_box">
            	<p>Home&nbsp;&nbsp;>&nbsp;&nbsp;포인트&nbsp;&nbsp;>&nbsp;&nbsp;포인트조회</p>
            </div>
		</div> <!-- //navi -->

		<div class="content_box_2">
		    <!-- left_menu -->
		    <jsp:include page="/WEB-INF/jsp/common/layout/includePointLnb.jsp">
		    <jsp:param name="tabType" value="pointMng" />
		    </jsp:include>
        	<!-- //left_menu -->
            
            <div class="cont_point_01">
                <div class="check_box_2">
                    <p>${frontUser.mpCName}(${frontUser.mpId})</p>
                    <div class="check_cont"><span><strong><fmt:formatNumber value="${userPointInfo.tmi_point > 0 ? userPointInfo.tmi_point : '0'}" pattern="#,###" />P</strong> 사용가능합니다.</span></div>
                </div> <!-- //check_box -->
                
                <div id="listDiv1">
					<form name="searchForm" id="searchForm">
					<input type="hidden" name="searchTplType" value="${search.searchTplType}"/>
					</form>
				</div>
            </div> <!-- //cont_point_01 -->

		</div>
		</div>
		<!--[Content End]-->

	<!--[Copyright]-->
	<jsp:include page="/WEB-INF/jsp/common/layout/includeFrontFooterNew.jsp" />
	<!--[Copyright end]-->

</div>

<!-- Script Defined -->
<jsp:include page="/WEB-INF/jsp/common/layout/includeScript.jsp" />

<script type="text/javascript">
$(document).ready(function() {
	goListDiv1();
	//goListDiv2();	
});

/* function goBiddingList(pageIndex, searchTplType) {
	$('#pageIndex'+searchTplType).val(pageIndex);
	$('#excelYn'+searchTplType).val('N');
	
	if(searchTplType=="1"){
		goListDiv1();
	}else{
		goListDiv2();
	}
} */

/* function goBiddingList(pageIndex, searchTplType) {
	$('#pageIndex'+searchTplType).val(pageIndex);
	$('#excelYn'+searchTplType).val('N');
	
	if(searchTplType=="1"){
		goListDiv1();
	}else{
		goListDiv2();
	}
} */

//적립 페이지 처리
function goBiddingList1(pageIndex) {
	$('#pageIndex').val(pageIndex);
	$('#excelYn').val('N');
	goListDiv1();
}

//사용 페이지 처리
function goBiddingList2(pageIndex) {
	$('#pageIndex2').val(pageIndex);
	$('#excelYn2').val('N');
	goListDiv2();
}

//이행율현황
function goMybox(tplCategory){
	var gonmonth = tplCategory.split(' ')[1];
	
	var year1 = gonmonth.substring(0,4);
	var month1 = gonmonth.substring(4);
	
	lastDate = new Date(year1,month1,0);
	var lastDays = lastDate.getDate();
	var day1 = year1+"-"+month1+"-01";  
	var day2 = year1+"-"+month1+"-"+lastDays; 
	
	location.href = "/myboxManage.do?startTimeInfo="+day1+"&endTimeInfo="+day2;
}

//적립목록=>
function goListDiv1() {
	ASM.ajax.post('/myPointList.do', {
		data : $("#searchForm").serialize(),
		success : function(data) {   		
			$("#listDiv1").html(data);
			return;
		}
	});
}

//사용목록
/* function goListDiv2() {
	ASM.ajax.post('/myPointList.do', {
		data : $("#searchForm2").serialize(),
		success : function(data) {   		
			$("#listDiv2").html(data);
			return;
		}
	});
} */

</script>

</body>
</html>