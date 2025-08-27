<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ include file="/WEB-INF/jsp/common/layout/includeCommon.jsp" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head>
	<jsp:include page="/WEB-INF/jsp/common/layout/includeAdminHead.jsp" />
</head>

<body>
<table class="layout">

	<tr>
		<td class="lay_td01" valign="top" colspan="2">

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
				
				<!--[Left]-->
				<jsp:include page="/WEB-INF/jsp/common/layout/includeAdminNavi.jsp" />
				<!--[Left End]-->

				<!--[Content area]-->
				<div class="cont_box">

					<div class="error_div01">
						<div class="error_div02">
			
							<div class="error_div03">
								<span class="error_div04">Not Permission (Code : 701)</span>
							</div>
			
							<div class="error_div05"></div>
			
							<div class="error_div06">
			
								<!--[Comment]-->
								<div class="error_div07">
									<div class="error_div08">
										해당 메뉴에 대한 접근 권한이 없습니다.
<!-- 										<div class="error_div09">
											가 잘못되었습니다. 다시 한번 확인해 보십시오.
										</div>
 -->									</div>
								</div>
								<!--[Comment end]-->
			
								<!--[Button]-->
<!-- 								<div style="margin:auto; width:100px; text-align:center;">
								<a href="#" class="btn27 btnBase27"><span>이전화면</span></a>
								</div>
 -->								<!--[Button end]-->
			
							</div>
			
							<div class="error_div010"></div>
			
						</div>
					</div>


				</div>
				<!--[Content area end]-->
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

</body>
</html>