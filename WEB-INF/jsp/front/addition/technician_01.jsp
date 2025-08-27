<%
 /**
  * @File Name : technician_01.jsp
  * @Description : 부가서비스_건설업관리지침 별지5 명칭변경 및 통폐합 직종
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

<c:set var="menuid" value="007003" />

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
            	<p>Home&nbsp;&nbsp;>&nbsp;&nbsp;부가서비스&nbsp;&nbsp;>&nbsp;&nbsp;인정범위확인표</p>
            </div>

		</div> <!-- //navi -->

		<!-- <div class="Sub_body01"></div> -->
		<!-- <div class="Sub_body03"> -->
		<div class="content_box add_cont">

			<%-- <!--[Left]--> 
				<jsp:include page="/WEB-INF/jsp/common/layout/includeFrontLnb.jsp" >
					<jsp:param name="menuid" value="${menuid}"/>
				</jsp:include>			
			<!--[Left end]--> --%>

			<!--[Body]-->
			<!-- <div class="fl Sub_body_cont"> -->

			<!-- <div class="Sub_body015 fr">부가서비스 &gt; 기술자인정범위확인표 &gt; 건설업관리지침 별지5 명칭변경 및 통폐합 직종</div>
				<div class="clear"></div> -->
			
			<%-- <!--[menu navi]-->
				<jsp:include url="/WEB-INF/jsp/include/frontNavi.jsp">
					<jsp:param name="menuid" value="${menuid}"/>
				</jsp:include>			
			<!--[menu navi end]--> --%>

				<!--[Content]-->
				<!-- <div class="txt_pad4"> -->

					<!--[Tab]-->
					<!-- <div class="tabs03"> -->
					<div class="tabs03 new_tab tab_05 div_margin11">
						<ul>
							<li class="current"><a href="/front/addition/technician_01.do"><span>건설업관리지침 별지5 명칭변경 및 통폐합 직종</span></a></li>
							<li><a class="m_left" href="/front/addition/technician_02.do"><span>건설업관리지침 주요개정내용</span></a></li>
						</ul>
					</div>
					<div class="clear"></div>
					<!--[Tab end]-->

					<!--[Txt]-->
					<!-- <div class="div_margin9"> -->
					<div class="add_box">

						<!-- <div class="content_ico_div5">
							건설업관리지침 별지5 명칭변경 및 통폐합 직종
						</div> -->
						<p class="s_tit">건설업관리지침 별지5 명칭변경 및 통폐합 직종</p>

						<!-- <div class="txt_pad4 div_margin13 div_margin11"> -->
						<div class="txt_pad4 div_margin11">
							<table width="100%" class="table08 tb_08">
								<colgroup>
									<col style="width:auto;"/>
									<col style="width:auto;"/>
									<col style="width:auto;"/>
									<col style="width:auto;"/>
								</colgroup>

								<thead>
									<tr>
										<th rowspan="2" scope="col">업종</th>
										<th colspan="2" scope="col">국가기술자격법 개정에 따른 명칭변경 내용</th>
										<th rowspan="2" scope="col">비고</th>
									</tr>
									<tr>
									  <th scope="col">변경전</th>
									  <th scope="col">변경후</th>
							      </tr>
								</thead>

								<tbody>
									<tr>
										<td class="txt_l" rowspan="2">1. 실내건축공사업</td>
										<td class="txt_l">
											⊙ 건축제도기능사
											<br />
											⊙ 전산응용건축제도기능사
										</td>
										<td class="txt_l">
											⊙ 전산응용건축제도기능사
										</td>
										<td>통합</td>
									</tr>
									<tr>
										<td class="txt_l">
											⊙ 가구도장기능사
											<br />
											⊙ 건축도장기능사
										</td>
										<td class="txt_l">
											⊙ 건축도장기능사
										</td>
										<td>통합</td>
									<tr>
										<td class="txt_l" rowspan="2">2. 토공사업</td>
										<td class="txt_l">
											⊙ 토목제도기능사
											<br /> 
											⊙ 전산응용토목제도기능사
										</td>
										<td class="txt_l">
											⊙ 전산응용토목제도기능사 
										</td>
										<td>통합</td>
									<tr>
										<td class="txt_l">
											⊙ 위험물관리(기능장, 산업기사, 기능사)
										</td>
										<td class="txt_l">
											⊙ 위험물(기능장, 산업기사, 기능사)</td>
										<td>명칭변경</td>
									<tr>
										<td class="txt_l" rowspan="2">3. 미장방수조적공사업</td>
										<td class="txt_l">
											⊙ 토목제도기능사
											<br />
											⊙ 전산응용토목제도기능사 
										</td>
										<td class="txt_l">
											⊙ 전산응용토목제도기능사
										</td>
										<td>통합</td>
									<tr>
										<td class="txt_l">
											⊙ 건축제도기능사
											<br /> 
											⊙ 전산응용건축제도기능사
										</td>
										<td class="txt_l">
											⊙ 전산응용건축제도기능사
										</td>
										<td>통합</td>
									<tr>
										<td class="txt_l" rowspan="2">4. 석공사업</td>
										<td class="txt_l">
											⊙ 토목제도기능사
											<br /> 
											⊙ 전산응용토목제도기능사
										</td>
										<td class="txt_l">
											⊙ 전산응용토목제도기능사
										</td>
										<td>통합</td>
									<tr>
										<td class="txt_l">
											⊙ 건축제도기능사
											<br /> 
											⊙ 전산응용건축제도기능사
										</td>
										<td class="txt_l">
											⊙ 전산응용건축제도기능사
										</td>
										<td>통합</td>
									<tr>
										<td class="txt_l" rowspan="2">5. 도장공사업</td>
										<td class="txt_l">
											⊙ 건축제도기능사
											<br /> 
											⊙ 전산응용건축제도기능사
										</td>
										<td class="txt_l">
											⊙ 전산응용건축제도기능사
										</td>
										<td>통합</td>
									<tr>
										<td class="txt_l">
											⊙ 가구도장기능사
											<br /> 
											⊙ 건축도장기능사
										</td>
										<td class="txt_l">
											⊙ 건축도장기능사
										</td>
										<td>통합</td>
									<tr>
										<td class="txt_l" rowspan="2">7. 비계ㆍ구조물 해체 공사업</td>
										<td class="txt_l">
											⊙ 건축제도기능사
											<br /> 
											⊙ 전산응용건축제도기능사
										</td>
										<td class="txt_l">
											⊙ 전산응용건축제도기능사
										</td>
										<td class="txt_l">통합</td>
									<tr>
										<td class="txt_l">
											⊙ 위험물관리(기능장, 산업기사, 기능사)
										</td>
										<td class="txt_l">
											⊙위험물(기능장, 산업기사, 기능사)
										</td>
										<td class="txt_l">명칭변경</td>
									<tr>
										<td class="txt_l" rowspan="8">8. 금속구조물ㆍ창호공사업</td>
										<td class="txt_l">
											⊙ 생산기계산업기사
											<br /> 
											⊙ 전산응용가공산업기사
										</td>
										<td class="txt_l">
											⊙ 컴퓨터응용가공산업기사
										</td>
										<td>통합</td>
									<tr>
										<td class="txt_l">
											⊙ 판금산업기사
											<br /> 
											⊙ 제관산업기사
										</td>
										<td class="txt_l">
											⊙ 판금제관산업기사
										</td>
										<td>통합</td>
									<tr>
										<td class="txt_l">
											⊙ 일반판금기능사
											<br /> 
											⊙ 타출판금기능사
										</td>
										<td class="txt_l">
											⊙ 판금기능사
										</td>
										<td>통합</td>
									<tr>
										<td class="txt_l">
											⊙ 제관기능사
											<br /> 
											⊙ 철골구조물기능사
										</td>
										<td class="txt_l">
											⊙ 제관기능사
										</td>
										<td>통합</td>
									<tr>
										<td class="txt_l">
											⊙ 기계제도기능사
											<br /> 
											⊙ 전산응용기계제도기능사
										</td>
										<td class="txt_l">
											⊙ 전산응용기계제도기능사
										</td>
										<td>통합</td>
									<tr>
										<td class="txt_l">
											⊙ 전기공사(기능장, 기능사)
											<br /> 
											⊙ 전기기기(기능장, 기능사)
										</td>
										<td class="txt_l">
											⊙ 전기(기능장, 기능사)
										</td>
										<td>통합</td>
									<tr>
										<td class="txt_l">
											⊙ 토목제도기능사
											<br /> 
											⊙ 전산응용토목제도기능사
										</td>
										<td class="txt_l">
											⊙ 전산응용토목제도기능사
										</td>
										<td>통합</td>
									<tr>
										<td class="txt_l">
											⊙ 건축제도기능사
											<br /> 
											⊙ 전산응용건축제도기능사
										</td>
										<td class="txt_l">
											⊙ 전산응용건축제도기능사
										</td>
										<td>통합</td>
									<tr>
										<td class="txt_l" rowspan="5">9. 지붕판금ㆍ건축물조립 공사업</td>
										<td class="txt_l">
											⊙ 생산기계산업기사
											<br /> 
											⊙ 전산응용가공산업기사
										</td>
										<td class="txt_l">
											⊙ 컴퓨터응용가공산업기사
										</td>
										<td>통합</td>
									<tr>
										<td class="txt_l">
											⊙ 판금산업기사
											<br /> 
											⊙ 제관산업기사
										</td>
										<td class="txt_l">
											⊙ 판금제관산업기사
										</td>
										<td>통합</td>
									<tr>
										<td class="txt_l">
											⊙ 일반판금기능사
											<br /> 
											⊙ 타출판금기능사
										</td>
										<td class="txt_l">
											⊙ 판금기능사
										</td>
										<td>통합</td>
									<tr>
										<td class="txt_l">
											⊙ 제관기능사
											<br /> 
											⊙ 철골구조물기능사
										</td>
										<td class="txt_l">
											⊙ 제관기능사
										</td>
										<td>통합</td>
									<tr>
										<td class="txt_l">
											⊙ 건축제도기능사
											<br /> 
											⊙ 전산응용건축제도기능사
										</td>
										<td class="txt_l">
											⊙ 전산응용건축제도기능사
										</td>
										<td>통합</td>
									<tr>
										<td class="txt_l" rowspan="2">10. 철근ㆍ콘크리트 공사업</td>
										<td class="txt_l">
											⊙ 토목제도기능사
											<br /> 
											⊙ 전산응용토목제도기능사
										</td>
										<td class="txt_l">
											⊙ 전산응용토목제도기능사
										</td>
										<td>통합</td>
									<tr>
										<td class="txt_l">
											⊙ 건축제도기능사
											<br /> 
											⊙ 전산응용건축제도기능사
										</td>
										<td class="txt_l">
											⊙ 전산응용건축제도기능사
										</td>
										<td>통합</td>
									<tr>
										<td class="txt_l" rowspan="7">12. 기계설비 공사업</td>
										<td class="txt_l">
											⊙ 기계제도기능사
											<br /> 
											⊙ 전산응용기계제도기능사
										</td>
										<td class="txt_l">
											⊙ 전산응용기계제도기능사
										</td>
										<td>통합</td>
									<tr>
										<td class="txt_l">
											⊙ 판금산업기사
											<br /> 
											⊙ 제관산업기사
										</td>
										<td class="txt_l">
											⊙ 판금제관산업기사
										</td>
										<td>통합</td>
									<tr>
										<td class="txt_l">
											⊙ 일반판금기능사
											<br /> 
											⊙ 타출판금기능사
										</td>
										<td class="txt_l">
											⊙ 판금기능사
										</td>
										<td>통합</td>
									<tr>
										<td class="txt_l">
											⊙ 플랜트배관기능사
											<br /> 
											⊙ 건축배관기능사
										</td>
										<td class="txt_l">
											⊙ 배관기능사
										</td>
										<td>통합</td>
									<tr>
										<td class="txt_l">
											⊙ 전기공사(기능장, 기능사)
											<br /> 
											⊙ 전기기기(기능장, 기능사)
										</td>
										<td class="txt_l">
											⊙ 전기(기능장, 기능사)
										</td>
										<td>통합</td>
									<tr>
										<td class="txt_l">
											⊙ 건축제도기능사
											<br /> 
											⊙ 전산응용건축제도기능사
										</td>
										<td class="txt_l">
											⊙ 전기(기능장, 기능사)
										</td>
										<td>통합</td>
									<tr>
										<td class="txt_l">
											⊙ 위험물관리(기능장, 산업기사, 기능사)
										</td>
										<td class="txt_l">
											⊙ 위험물(기능장, 산업기사, 기능사)
										</td>
										<td>명칭변경</td>
									<tr>
										<td class="txt_l" rowspan="3">13. 상하수도 공사업</td>
										<td class="txt_l">
											⊙ 플랜트배관기능사
											<br /> 
											⊙ 건축배관기능사
										</td>
										<td class="txt_l">
											⊙ 배관기능사
										</td>
										<td>통합</td>
									<tr>
										<td class="txt_l">
											⊙ 판금산업기사
											<br /> 
											⊙ 제관산업기사
										</td>
										<td class="txt_l">
											⊙ 판금제관산업기사
										</td>
										<td>통합</td>
									<tr>
										<td class="txt_l">
											⊙ 토목제도기능사
											<br /> 
											⊙ 전산응용토목제도기능사
										</td>
										<td class="txt_l">
											⊙ 전산응용토목제도기능사
										</td>
										<td>통합</td>
									<tr>
										<td class="txt_l">14. 보링ㆍ그라우팅 공사업</td>
										<td class="txt_l">
											⊙ 토목제도기능사
											<br /> 
											⊙ 전산응용토목제도기능사
										</td>
										<td class="txt_l">
											⊙ 전산응용토목제도기능사
										</td>
										<td>통합</td>
									<tr>
										<td class="txt_l">15. 철도ㆍ궤도 공사업</td>
										<td class="txt_l">
											⊙ 철골구조물기능사
											<br /> 
											⊙ 제관기능사
										</td>
										<td class="txt_l">
											⊙ 제관기능사
										</td>
										<td>통합</td>
									<tr>
										<td class="txt_l" rowspan="2">16. 포장공사업</td>
										<td class="txt_l">
											⊙ 토목제도기능사
											<br /> 
											⊙ 전산응용토목제도기능사
										</td>
										<td class="txt_l">
											⊙ 전산응용토목제도기능사
										</td>
										<td>통합</td>
									<tr>
										<td class="txt_l">
											⊙ 아스팔트믹싱플랜트운전기능사
										</td>
										<td class="txt_l">
											⊙ 쇄석기운전기능사
										</td>
										<td>명칭변경</td>
									<tr>
										<td class="txt_l">17. 수중공사업</td>
										<td class="txt_l">
											⊙ 위험물관리(기능장, 산업기사, 기능사)
										</td>
										<td class="txt_l">
											⊙ 위험물(기능장, 산업기사, 기능사)
										</td>
										<td>명칭변경</td>
									<tr>
										<td class="txt_l" rowspan="4">18. 조경식재 공사업</td>
										<td class="txt_l">
											⊙ 시설원예기능사
											<br /> 
											⊙ 채소재배기능사
											<br /> 
											⊙ 과수재배기능사
											<br /> 
											⊙ 화훼재배기능사
										</td>
										<td class="txt_l">
											⊙ 원예기능사
										</td>
										<td>통합</td>
									<tr>
										<td class="txt_l">
											⊙ 임산가공기술사
											<br /> 
											⊙ 산림기술사
										</td>
										<td class="txt_l">
											⊙ 산림기술사
										</td>
										<td>통합</td>
									<tr>
										<td class="txt_l">
											⊙ 산림공학기사
											<br /> 
											⊙ 산림경영기사
										</td>
										<td class="txt_l">
											⊙ 산림기사
										</td>
										<td>통합</td>
									<tr>
										<td class="txt_l">
											⊙ 산림산업기사
											<br /> 
											⊙ 산림경영산업기사
											<br /> 
											⊙ 산림공학산업기사
										</td>
										<td class="txt_l">
											⊙ 산림산업기사
										</td>
										<td>통합</td>
									<tr>
										<td class="txt_l">19. 조경시설물 공사업</td>
										<td class="txt_l">
											⊙ 토목제도기능사
											<br /> 
											⊙ 전산응용토목제도기능사
										</td>
										<td class="txt_l">
											⊙ 전산응용토목제도기능사
										</td>
										<td>통합</td>
									<tr>
										<td class="txt_l" rowspan="7">21. 강구조물 공사업</td>
										<td class="txt_l">
											⊙ 생산기계산업기사
											<br /> 
											⊙ 전산응용가공산업기사
										</td>
										<td class="txt_l">
											⊙ 컴퓨터응용가공산업기사
										</td>
										<td>통합</td>
									<tr>
										<td class="txt_l">
											⊙ 판금산업기사
											<br /> 
											⊙ 제관산업기사
										</td>
										<td class="txt_l">
											⊙ 판금제관산업기사
										</td>
										<td>통합</td>
									<tr>
										<td class="txt_l">
											⊙ 일반판금기능사
											<br /> 
											⊙ 타출판금기능사
										</td>
										<td class="txt_l">
											⊙ 판금기능사
										</td>
										<td>통합</td>
									<tr>
										<td class="txt_l">
											⊙ 제관기능사
											<br /> 
											⊙ 철골구조물기능사
										</td>
										<td class="txt_l">
											⊙ 제관기능사
										</td>
										<td>통합</td>
									<tr>
										<td class="txt_l">
											⊙ 기계제도기능사
											<br /> 
											⊙ 전산응용기계제도기능사
										</td>
										<td class="txt_l">
											⊙ 전산응용기계제도기능사
										</td>
										<td>통합</td>
									<tr>
										<td class="txt_l">
											⊙ 토목제도기능사
											<br /> 
											⊙ 전산응용토목제도기능사
										</td>
										<td class="txt_l">
											⊙ 전산응용토목제도기능사
										</td>
										<td>통합</td>
									<tr>
										<td class="txt_l">
											⊙ 건축제도기능사
											<br /> 
											⊙ 전산응용건축제도기능사
										</td>
										<td class="txt_l">
											⊙ 전산응용건축제도기능사
										</td>
										<td>통합</td>
									<tr>
										<td class="txt_l">24. 삭도설치 공사업</td>
										<td class="txt_l">
											⊙ 제관기능사
											<br /> 
											⊙ 철골구조물기능사
										</td>
										<td class="txt_l">
											⊙ 제관기능사
										</td>
										<td>통합</td>
									<tr>
									  <td class="txt_l" rowspan="9">26. 승강기 공사업</td>
										<td class="txt_l">
											⊙ 생산기계산업기사
											<br /> 
											⊙ 전산응용가공산업기사
										</td>
										<td class="txt_l">
											⊙ 컴퓨터응용가공산업기사
										</td>
									  <td>통합</td>
					              <tr>
										<td class="txt_l">
											⊙ 기계제도기능사
											<br /> 
											⊙ 전산응용기계제도기능사
										</td>
										<td class="txt_l">
											⊙ 전산응용기계제도기능사
										</td>
									  <td>통합</td>
									<tr>
										<td class="txt_l">
											⊙ 산업기계기술사
											<br /> 
											⊙ 유체기계기술사
										</td>
										<td class="txt_l">
											⊙ 산업기계설비기술사
										</td>
										<td>통합</td>
									<tr>
										<td class="txt_l">
											⊙ 판금산업기사
											<br /> 
											⊙ 제관산업기사
										</td>
										<td class="txt_l">
											⊙ 판금제관산업기사
										</td>
										<td>통합</td>
									<tr>
										<td class="txt_l">
											⊙ 일반판금기능사
											<br /> 
											⊙ 타출판금기능사
										</td>
										<td class="txt_l">
											⊙ 판금기능사
										</td>
										<td>통합</td>
									<tr>
										<td class="txt_l">
											⊙ 제관기능사
											<br /> 
											⊙ 철골구조물기능사
										</td>
										<td class="txt_l">
											⊙ 제관기능사
										</td>
										<td>통합</td>
									<tr>
										<td class="txt_l">
											⊙ 전기공사(기능장, 기능사)
											<br /> 
											⊙ 전기기기(기능장, 기능사)
										</td>
										<td class="txt_l">
											⊙ 전기(기능장, 기능사)
										</td>
										<td>통합</td>
									<tr>
										<td class="txt_l">
											⊙ 건축제도기능사
											<br /> 
											⊙ 전산응용건축제도기능사
										</td>
										<td class="txt_l">
											⊙ 전산응용건축제도기능사
										</td>
										<td>통합</td>
									<tr>
										<td class="txt_l">
											⊙ 공업계측제어기술사
										</td>
										<td class="txt_l">
											⊙ 산업계측제어기술사
										</td>
										<td>명칭변경</td>
									<tr>
										<td class="txt_l" rowspan="2">28. 난방공사업</td>
										<td class="txt_l">
											⊙ 플랜트배관기능사
											<br /> 
											⊙ 건축배관기능사
										</td>
										<td class="txt_l">
											⊙ 배관기능사
										</td>
										<td>통합</td>
									<tr>
										<td class="txt_l">
											⊙ 전기공사(기능장, 기능사)
											<br /> 
											⊙ 전기기기(기능장, 기능사)
										</td>
										<td class="txt_l">
											⊙ 전기(기능장, 기능사)
										</td>
										<td>통합</td>
								</tbody>

							</table>
						</div>

					</div>
					<!--[Txt end]-->

				<!-- </div> -->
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