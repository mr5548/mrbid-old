<%
 /**
  * @Description : 채용안내
  * @Modification Information
  * 
  * @author phj	
  * @since 2016.04.28
  * @version 1.0
  * @see
  *  
  * Copyright (C) All right reserved.
  */
%>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ include file="/WEB-INF/jsp/common/layout/includeCommon.jsp" %>

<c:set var="menuid" value="006003" />

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head>
	<jsp:include page="/WEB-INF/jsp/common/layout/includeFrontHead.jsp" />
</head>
<body>


<div class="Layout01">

	<!--[Top]-->
	<jsp:include page="/WEB-INF/jsp/common/layout/includeFrontTop.jsp" >
		<jsp:param value="${menuid}" name="menuid"/>
	</jsp:include>
	<!--[Top End]-->

	<!--[Content]-->
	<div class="Middle">

		<div class="Sub_body01"></div>
		<div class="Sub_body03">

			<!--[Left]-->
			<jsp:include page="/WEB-INF/jsp/common/layout/includeFrontLnb.jsp" >
				<jsp:param value="${menuid}" name="menuid"/>
			</jsp:include>
			<!--[Left end]-->

			<!--[Body]-->
			<div class="fl Sub_body_cont">

				<div class="Sub_body015 fr">
					고객센터 > 인재채용 > 채용안내
				</div>
				<div class="clear"></div>

				<div class="content_ico_title">
					<span>채용안내</span>
				</div>

				<!--[Content]-->
				<div class="txt_pad4" style="margin-top:15px">
					<img src="${resourcePrefix}/images/info/info_bg.png" width="100%"/>
					
					<p style="font-size:16px"><b>1) 채용유형</b></p>
					<p><img src="${resourcePrefix}/images/info/info2_bg.png" width="100%"/></p>
					<p style="margin-top:30px"></p>
					<p style="font-size:16px"><b>2) 지원서류&지원방법</b></p>
					<p>
					<img src="${resourcePrefix}/images/info/info2_bg2.jpg" USEMAP="#map1" BORDER="0">
					<MAP NAME="map1">
						<AREA SHAPE="RECT" COORDS="35,44,230,66" HREF="../../upload/downfile1.doc" TITLE="" onfocus="this.blur()">
						<AREA SHAPE="RECT" COORDS="249,46,442,68" HREF="../../upload/downfile2.hwp" TITLE="" onfocus="this.blur()">
					</MAP>
					</p>
					<p style="margin-top:30px"></p>
					<p style="font-size:16px"><b>3) 채용절차</b></p>
					<p><img src="${resourcePrefix}/images/info/info2_bg3.png" width="100%"/></p>
				</div>
				<!--[Content end]-->

			</div>
			<!--[Body end]-->
			<div class="clear"></div>

		</div>
		<div class="Sub_body02"></div>
	</div>
	<!--[Content End]-->


	<!--[Copyright]-->
	<jsp:include page="/WEB-INF/jsp/common/layout/includeFrontFooter.jsp" />
	<!--[Copyright end]-->

</div>

</body>
</html>