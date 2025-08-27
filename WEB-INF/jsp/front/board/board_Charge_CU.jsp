<%
 /**
  * @File Name : board_Charge_CU.jsp
  * @Description : 사용자_게시판_이용요금안내
  * @Modification Information
  * 
  * @author snup
  * @since 2014.03.14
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


<div id="index" class="Layout01">

	<div id="wrap">

	<!--[Top]-->
	<jsp:include page="/WEB-INF/jsp/common/layout/includeFrontTopNew.jsp" >
		<jsp:param value="${menuid}" name="menuid"/>
	</jsp:include>
	<!--[Top End]-->

	<!--[Content]-->
	<div id="content" class="Middle">
	
		<div class="sub_visual">
        	<div>
                <p class="tit">고객센터</p>
        	</div>
            <p class="left_bg"></p>
        	<p class="right_bg"></p>
        </div> <!-- //sub_visual -->

		<div class="navi">
        	<div class="navi_box">
            	<p>Home&nbsp;&nbsp;>&nbsp;&nbsp;고객센터&nbsp;&nbsp;>&nbsp;&nbsp;이용요금</p>
            </div>
		</div> <!-- //navi -->

		<!-- <div class="Sub_body01"></div> -->
		<!-- <div class="Sub_body03"> -->
		<div class="content_box">

			<%-- <!--[Left]-->
			<jsp:include page="/WEB-INF/jsp/common/layout/includeFrontLnb.jsp" >
				<jsp:param value="${menuid}" name="menuid"/>
			</jsp:include>
			<!--[Left end]--> --%>

			<!--[Body]-->
			<!-- <div class="fl Sub_body_cont"> -->

				<%-- <div class="Sub_body015 fr">
					고객센터 > 이용요금
				</div>
				<div class="clear"></div>

				<div class="Sub_body016">
					<img src="${resourcePrefix}/images/06customer/mr_title_customer04.gif" alt="이용요금" />
				</div> --%>

				<!--[Content]-->
				<div class="txt_pad4">

					<div class="content_ico_div2 search_bullet">입찰 컨설팅 이용 요금표 (1:1 맞춤 분석)</div>

					<!-- <div class="fr">
						(VAT 별도)
					</div> -->
					<div class="tb_txt">(VAT 별도)</div>

					<div class="clear div_margin7">
						<table width="100%" class="table06 tb_06">
							<caption>입찰 컨설팅 이용 요금표</caption>

							<!-- <colgroup>
								<col style="width:10%;"/>
								<col style="width:auto;"/>
								<col style="width:12%;"/>
								<col style="width:8%;"/>
								<col style="width:59%;"/>
							</colgroup> -->
							<colgroup>
	                            <col width="10%;"/>
	                            <col width="auto;"/>
	                            <col width="10%;"/>
	                            <col width="10%;"/>
	                            <col width="60%;"/>
	                        </colgroup>

							<thead>
								<tr>
									<th class="bod_l" scope="col">상품명</th>
									<th scope="col">컨설팅비용<br />(이용요금)</th>
									<th scope="col">성공보수율</th>
									<th scope="col">기간</th>
									<th class="bod_r" scope="col">서비스내용</th>
								</tr>
							</thead>

							<tfoot>
								<tr>
									<td colspan="5" class="bod_l bod_r">세금계산서 발급</td>
								</tr>
							</tfoot>

							<tbody>
								<tr>
									<td class="bod_l">VIP</td>
									<td>700,000원</td>
									<td>2%</td>
									<td rowspan="3">1년</td>
									<td rowspan="3" class="bod_r txt_l">
										각 발주 공고건에 따른 분석을 통한 지점 투찰가격제시<br />
										회원사 및 의뢰업체등 체계적이고 전문적인 분석서비스 자료분석결과 제공<br />
										모든 발주처 입찰정보 및 전국 공동도급 지원
									</td>
								</tr>
								<tr>
									<td class="bod_l">프리미엄</td>
									<td>300,000원</td>
									<td>2%</td>
								</tr>
								<tr>
									<td class="bod_l">골드</td>
									<td>없음</td>
									<td>4%</td>
								</tr>
							</tbody>

						</table>
					</div>

					<div class="content_ico_div2 search_bullet">정보이용(유료회원,무료회원) 안내</div>

					<div class="clear div_margin7">
						<table width="100%" class="table06 tb_06">
							<caption>정보이용(유료회원,무료회원) 안내</caption>

							<colgroup>
								<col style="width:auto;"/>
								<col style="width:auto;"/>
								<col style="width:auto;"/>
								<col style="width:75%;"/>
							</colgroup>

							<thead>
								<tr>
									<th class="bod_l" scope="col">구분</th>
									<th colspan="2" scope="col">요금</th>
									<th class="bod_r" scope="col">내용</th>
								</tr>
							</thead>

							<tbody>
								<tr>
									<td class="bod_l tdbg">무료회원</td>
									<td class="tdbg" colspan="2">없음</td>
									<td class="bod_r txt_l">
										무료로 회원가입할 수 있습니다.<br />
										무료회원에 가입하시면 (주)미래입찰연구소 서비스 중 제한된 정보만을 이용할 수 있습니다.
									</td>
								</tr>
								<tr>
									<td class="bod_l tdbg" rowspan="4">유료회원</td>
									<td class="tdbg">1개월</td>
									<td class="tdbg">22,000원</td>
									<td rowspan="4" class="bod_r txt_l">
										(주)미래입찰연구소의 모든 서비스이용이 가능하며, 국가전자조달 시설공사 및 모든 발주처의
										시설공사의 정보 실시간 제공 및 건설행정 실무 경험자의 상담서비스 가능<br />
										단,투찰가격 지정안내 서비스는 제외됩니다.<br />
										무통장입금: 입금후 전화를 주시면 빠른이용이 가능하십니다.<br />
										(세금계산서발급가능)
									</td>
								</tr>
								<tr>
									<td class="tdbg">3개월</td>
									<td class="tdbg">55,000원</td>
								</tr>
								<tr>
									<td class="tdbg">7개월</td>
									<td class="tdbg">110,000원</td>
								</tr>
								<tr>
									<td class="tdbg">12개월</td>
									<td class="tdbg">154,000원</td>
								</tr>
							</tbody>

						</table>
					</div>

					<!-- <div class="content_ico_div3">
						유료회원 전환
					</div>

					<div class="content_ico_div4">
						무료회원으로 가입을 하신 회원님께서 (주)미래입찰연구소의 모든서비스의 사용을 원하실 경우 유료회원으로 전환요청을<br />
						031)484-8878,8848 로 안내 받으시길 바랍니다.
					</div> -->
					
					<div class="center_box">
	                    <div class="bullet_02">유료회원 전환</div>
	                    <div class="center_cont">무료회원으로 가입을 하신 회원님께서 (주)미래입찰연구소의 모든서비스의 사용을 원하실 경우 유료회원으로 전환요청을 031)484-8878,8848 로 안내 받으시길 바랍니다.</div>
					</div>

					<!-- <div class="content_ico_div3">
						유료서비스 이용 계좌
					</div>

					<div class="content_ico_div4">
						농협 301-0055-0172-51 예금주 : 주식회사 미래입찰연구소
					</div>
					<div class="content_ico_div4">
						국민은행 226401-04-227772 예금주 : 주식회사 미래입찰연구소
					</div>
					<div class="content_ico_div4">
						기업은행 457-038158-04-019 예금주 : 주식회사 미래입찰연구소
					</div> -->
					<div class="center_box">
	                    <div class="bullet_02">유료서비스 이용 계좌</div>
	                    <div class="center_cont">농협 301-0055-0172-51 예금주 : 주식회사 미래입찰연구소</div>
	                    <div class="center_cont">국민은행 226401-04-227772 예금주 : 주식회사 미래입찰연구소</div>
	                    <div class="center_cont">기업은행 457-038158-04-019 예금주 : 주식회사 미래입찰연구소</div>
					</div>

				</div>
				<!--[Content end]-->

			<!-- </div> -->
			<!--[Body end]-->
			<div class="clear"></div>

		<!-- </div>
		<div class="Sub_body02"></div> -->
	</div>
	<!--[Content End]-->


	<!--[Copyright]-->
	<jsp:include page="/WEB-INF/jsp/common/layout/includeFrontFooterNew.jsp" />
	<!--[Copyright end]-->
	
	</div> <!-- //warp -->

</div>


</body>
</html>