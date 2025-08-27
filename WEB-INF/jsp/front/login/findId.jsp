<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ include file="/WEB-INF/jsp/common/layout/includeCommon.jsp" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head>
	<jsp:include page="/WEB-INF/jsp/common/layout/includeFrontHead.jsp" />
</head>
<body>

<div id="index" class="Layout01">
	<div id="wrap">

	<!--[Top]-->
	<jsp:include page="/WEB-INF/jsp/common/layout/includeFrontTopNew.jsp" />
	<!--[Top End]-->

	<!--[Content]-->
	<div id="content" class="Middle">
	
		<div class="navi">
        	<div class="navi_box">
            	<p>Home&nbsp;&nbsp;>&nbsp;&nbsp;아이디/비밀번호 찾기</p>
            </div>

		</div> <!-- //navi -->

		<%-- <div class="Sub_body01"></div>
		<div class="Sub_body03">

			<!--[Left]-->
			<jsp:include page="/WEB-INF/jsp/common/layout/includeFrontLnb.jsp" />
			<!--[Left end]--> --%>


			<div class="content_box add_cont">
			<!--[Body]-->
			<div class="fl Sub_body_cont" style="width:100%">


				<%-- <div class="Sub_body015 fr">회원센터 &gt; 아이디/비밀번호찾기</div>
				<div class="clear"></div>

				<div class="Sub_body016">
					<img src="${resourcePrefix }/images/member/mr_title_member04.gif" alt="아이디/비밀번호찾기" />
				</div>
 --%>
				<!--[Content]-->
				<div class="txt_pad4" style="margin-left:15%">

					<div class="member_div05">
						<div class="mem001">
							<input name="" type="radio" value="" checked> 기업회원
						</div>

						<div class="fl div_margin8">
							<div class="mem002">
								<input name="" type="text" style="width:49px;">
								-
								<input name="" type="text" style="width:49px;">
								-
								<input name="" type="text" style="width:49px;">
							</div>
							<div class="mem003">
								<input name="" type="text" style="width:187px;">
							</div>
						</div>

						<div class="txt_pad5 fl">
							<a href="#"><img src="${resourcePrefix }/images/common/mr_btn_search4.gif" alt="찾기" /></a>
						</div>

						<div class="clear mem004">
							<input name="" type="radio" value=""> 기업회원
						</div>

						<div class="fl div_margin8">
							<div class="mem002">
								<input name="" type="text" style="width:49px;">
								-
								<input name="" type="text" style="width:49px;">
								-
								<input name="" type="text" style="width:49px;">
							</div>
							<div class="mem003">
								<input name="" type="text" style="width:187px;">
							</div>
						</div>

						<div class="txt_pad5 fl">
							<a href="#"><img src="${resourcePrefix }/images/common/mr_btn_search4.gif" alt="찾기" /></a>
						</div>
						<div class="clear"></div>
					</div>

				</div>
				<!--[Content end]-->

			</div>
			<!--[Body end]-->
			<div class="clear"></div>

		</div>
		<!-- <div class="Sub_body02"></div> -->
	</div>
	<!--[Content End]-->

	<!--[Copyright]-->
	<jsp:include page="/WEB-INF/jsp/common/layout/includeFrontFooterNew.jsp" />
	<!--[Copyright end]-->
	
	</div>

</div>

<!-- Script Defined -->
<jsp:include page="/WEB-INF/jsp/common/layout/includeScript.jsp" />

<script type="text/javascript">
$(document).ready(function() {
	
	$('.btn_login').bind('click', function() {
		$('#loginForm').submit();
	});
	
});
</script>
</body>
</html>