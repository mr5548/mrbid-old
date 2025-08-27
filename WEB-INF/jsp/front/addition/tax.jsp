<%
 /**
  * @File Name : tax.jsp
  * @Description : 부가서비스_지자체계약시인지세목록표
  * @Modification Information
  * 
  * @author snup
  * @since 2014.07.09
  * @version 1.0
  * @see
  *  
  * Copyright (C) All right reserved.
  */
%>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ include file="/WEB-INF/jsp/common/layout/includeCommon.jsp" %>
<% request.setCharacterEncoding("UTF-8"); %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head>
	<jsp:include page="/WEB-INF/jsp/common/layout/includeFrontHead.jsp" />
</head>

<body>


<div id="index" class="Layout01">

	<div id="wrap">

	<!--[Top]-->
	<jsp:include page="/WEB-INF/jsp/common/layout/includeFrontTopNew.jsp" >
		<jsp:param name="menuid" value="${menuid}"/>
	</jsp:include>			
	<!--[Top End]-->

	<!--[Content]-->
	<div id="content" class="Middle">
	
		<div class="sub_visual">
        	<div>
                <p class="tit">부가서비스</p>
        	</div>
            <p class="left_bg"></p>
        	<p class="right_bg"></p>
        </div> <!-- //sub_visual -->

		<div class="navi">
        	<div class="navi_box">
            	<p>Home&nbsp;&nbsp;>&nbsp;&nbsp;부가서비스&nbsp;&nbsp;>&nbsp;&nbsp;인지세목록표</p>
            </div>

		</div> <!-- //navi -->

		<!-- <div class="Sub_body01"></div> -->
		<!-- <div class="Sub_body03"> -->

			<%-- <!--[Left]--> 
				<jsp:include page="/WEB-INF/jsp/common/layout/includeFrontLnb.jsp" >
					<jsp:param name="menuid" value="${menuid}"/>
				</jsp:include>			
			<!--[Left end]--> --%>

			<!--[Body]-->
			<!-- <div class="fl Sub_body_cont"> -->

			<!-- <div class="Sub_body015 fr">부가서비스 &gt; 지자체계약시인지세목록표</div>
				<div class="clear"></div> -->
			
			<%-- <!--[menu navi]-->
				<jsp:include url="/WEB-INF/jsp/include/frontNavi.jsp">
					<jsp:param name="menuid" value="${menuid}"/>
				</jsp:include>			
			<!--[menu navi end]--> --%>

				<!--[Content]-->
				<!-- <div class="txt_pad4"> -->
				<div class="content_box add_cont">

					<!-- <div class="content_ico_div5">인지세법에 대한 서면계약서 과세</div>

					<div class="div_margin13 contentbox_div05_02">인지세법에 대한 서면계약서 과세</div>
					<div class="txt_pad4 div_margin13 div_margin11" style="line-height:18px;">
						① 국내에서 재산에 관한 권리 등의 창설 이전 또는 변경에 관한 계약서 기타 이를 증명하는 문서를 작성하는 자는 당해 문서를
						&nbsp;&nbsp;&nbsp;&nbsp;작성할 때에 이 법에 의하여 당해 문서에 대한 인지세를 납부할 의무가 있다.<br />
						② 2인 이상이 공동으로 문서를 작성한 경우에 그 작성자는 당해 문서에 대한 인지세를 연대하여 납부할 의무가 있다.
					</div>

					<div class="div_margin13 contentbox_div05_02">인지세법 제 3조 (과세문서 및 세액)</div>
					<div class="txt_pad4 div_margin13" style="line-height:18px;">
						◎ 과세문서<br />
						③ 도급 또는 위임에 관한 증서 중 법률에 의하여 작성하는 문서로서 대통령령이 정하는 것.<br /><br />
						◎ 인지세액<br />
						④ 계약서 기재금액 별
					</div>

					<div class="txt_pad4 div_margin13 div_margin11">
						<table width="100%" class="table08">

							<colgroup>
								<col style="width:auto;"/>
								<col style="width:auto;"/>
							</colgroup>

							<thead>
								<tr>
									<th scope="col">계약서 기재금액 별</th>
									<th scope="col">인지세액</th>
								</tr>
							</thead>

							<tbody>
								<tr>
									<td class="txt_l">1천만원 초과 3천만원 이하</td>
									<td>2만원</td>
								</tr>
								<tr>
									<td class="txt_l">3천만원 초과 5천만원 이하</td>
									<td>4만원</td>
								</tr>
								<tr>
									<td class="txt_l">5천만원 초과 1억원 이하</td>
									<td>7만원</td>
								</tr>
								<tr>
									<td class="txt_l">1억원 초과 10억원 이하</td>
									<td>15만원</td>
								</tr>
								<tr>
									<td class="txt_l">10억원 초과</td>
									<td>35만원</td>
								</tr>
							</tbody>

						</table>
					</div> -->
					<div class="add_box">
		               	<div class="add_area area_2">
		                    <p class="s_tit">인지세법에 대한 서면계약서 과세</p>
		                    <p>인지세법에 대한 서면계약서 과세</p>
		                    <span>① 국내에서 재산에 관한 권리 등의 창설 이전 또는 변경에 관한 계약서 기타 이를 증명하는 문서를 작성하는 자는 당해 문서를 작성할 때에 이 법에 의하여 당해 문서에 대한 인지세를 납부할 의무가 있다.<br />② 2인 이상이 공동으로 문서를 작성한 경우에 그 작성자는 당해 문서에 대한 인지세를 연대하여 납부할 의무가 있다.</span>
		                    
		                    <p>인지세법 제 3조 (과세문서 및 세액)</p>
		                    <b>◎ 과세문서</b>
		                    <span>③ 도급 또는 위임에 관한 증서 중 법률에 의하여 작성하는 문서로서 대통령령이 정하는 것.</span><br />
		                    <b>◎ 인지세액</b>
		                    <span>④ 계약서 기재금액 별</span>
		                    <table width="100%" class="table08 tb_08">
		                        <colgroup>
		                            <col width="" />
		                            <col width="" />
		                        </colgroup>
		                        <thead>
		                            <tr>
		                                <th>계약서 기재금액 별</th>
		                                <th>인지세액</th>
		                            </tr>
		                        </thead>
		                        <tbody>
		                            <tr>
		                                <td>1천만원 초과 3천만원 이하</td>
		                                <td>2만원</td>
		                            </tr>
		                            <tr>
		                                <td>3천만원 초과 5천만원 이하</td>
		                                <td>4만원</td>
		                            </tr>
		                            <tr>
		                                <td>5천만원 초과 1억원 이하</td>
		                                <td>7만원</td>
		                            </tr>
		                            <tr>
		                                <td>1억원 초과 10억원 이하</td>
		                                <td>15만원</td>
		                            </tr>
		                            <tr>
		                                <td>10억원 초과</td>
		                                <td>35만원</td>
		                            </tr>
		                        </tbody>
		                    </table>
		                    
		            </div>

					<%-- <div class="contentbox_div06 div_margin5">
						<div class="file fb fl" style="margin-top:3px;">인지세법</div>
						<div class="fr">
							<a href="/common/download.do?filePath=/upload/addition/인지세법.HWP&fileName=인지세법.HWP"><img src="${resourcePrefix}/images/common/mr_btn_download.gif" align="absmiddle" alt="인지세법" /></a>
						</div>
						<div class="clear"></div>
					</div>

					<div class="contentbox_div06 div_margin5">
						<div class="file fb fl" style="margin-top:3px;">인지세법시행규칙</div>
						<div class="fr">
							<a href="/common/download.do?filePath=/upload/addition/인지세법시행규칙.HWP&fileName=인지세법시행규칙.HWP"><img src="${resourcePrefix}/images/common/mr_btn_download.gif" align="absmiddle" alt="인지세법시행규칙" /></a>
						</div>
						<div class="clear"></div>
					</div>

					<div class="contentbox_div06 div_margin5">
						<div class="file fb fl" style="margin-top:3px;">인지세법시행령</div>
						<div class="fr">
							<a href="/common/download.do?filePath=/upload/addition/인지세법시행령.HWP&fileName=인지세법시행령.HWP"><img src="${resourcePrefix}/images/common/mr_btn_download.gif" align="absmiddle" alt="인지세법시행령" /></a>
						</div>
						<div class="clear"></div>
					</div> --%>
					 <div class="down_box">
		            	<p>인지세법</p> <a href="/common/download.do?filePath=/upload/addition/tax15331.hwp&fileName=인지세법.HWP"><span>다운받기</span></a>
		            </div>
		            
		            <div class="down_box">
		            	<p>인지세법시행규칙</p> <a href="/common/download.do?filePath=/upload/addition/인지세법시행규칙.HWP&fileName=인지세법시행규칙.HWP"><span>다운받기</span></a>
		            </div>
		            
		            <div class="down_box">
		            	<p>인지세법시행령</p> <a href="/common/download.do?filePath=/upload/addition/인지세법시행령.HWP&fileName=인지세법시행령.HWP"><span>다운받기</span></a>
		            </div>

				</div>
				<!--[Content end]-->

			<!-- </div> -->
			<!--[Body end]-->
			<div class="clear"></div>

		<!-- </div> -->
		<!-- <div class="Sub_body02"></div> -->
	</div>
	<!--[Content End]-->


	<!--[Copyright]-->
	<jsp:include page="/WEB-INF/jsp/common/layout/includeFrontFooterNew.jsp" />
	<!--[Copyright end]-->
	
	</div> <!-- //warp -->

</div>


</body>
</html>