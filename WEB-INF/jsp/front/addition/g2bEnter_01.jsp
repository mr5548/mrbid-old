<%
 /**
  * @File Name : g2bEnter_01.jsp
  * @Description : 부가서비스_조달청업체정보등록방법_공사용역업체안내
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

<c:set var="menuid" value="007012" />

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
            	<p>Home&nbsp;&nbsp;>&nbsp;&nbsp;부가서비스&nbsp;&nbsp;>&nbsp;&nbsp;조달청업체정보등록방법</p>
            </div>

		</div> <!-- //navi -->

		<!-- <div class="Sub_body01"></div>
		<div class="Sub_body03"> -->

			<%-- <!--[Left]--> 
				<jsp:include page="/WEB-INF/jsp/common/layout/includeFrontLnb.jsp" >
					<jsp:param name="menuid" value="${menuid}"/>
				</jsp:include>			
			<!--[Left end]--> --%>

			<!--[Body]-->
			<!-- <div class="fl Sub_body_cont">

			<div class="Sub_body015 fr">부가서비스 &gt; 조달청업체정보등록방법 &gt; 공사용역업체안내</div>
				<div class="clear"></div> -->
			
			<%-- <!--[menu navi]-->
				<jsp:include url="/WEB-INF/jsp/include/frontNavi.jsp">
					<jsp:param name="menuid" value="${menuid}"/>
				</jsp:include>			
			<!--[menu navi end]--> --%>

				<!--[Content]-->
				<!-- <div class="txt_pad4"> -->
				<div class="content_box add_cont">

					<!--[Tab]-->
					<div class="tabs03 new_tab tab_07 div_margin11">
						<ul>
							<li class="current"><a href="/front/addition/g2bEnter_01.do"><span>공사용역업체안내</span></a></li>
							<li><a class="center" href="/front/addition/g2bEnter_02.do"><span>물품업체등록안내</span></a></li>
							<li><a class="m_left" href="/front/addition/g2bEnter_03.do"><span>신규등록 절차 안내자료</span></a></li>
							<li><a class="center" href="/front/addition/g2bEnter_04.do"><span>신청서 작성요령</span></a></li>
							<li><a class="m_left" href="/front/addition/g2bEnter_05.do"><span>전자입찰참가안내</span></a></li>
						</ul>
					</div>
					<div class="clear"></div>
					<!--[Tab end]-->

					<!--[Txt]-->
					<!-- <div class="div_margin9"> -->
					 <div class="add_box">

						<!-- <p class="hed_tit div_margin11"> --><p class="tit">업체등록 주요사항 안내(공사ㆍ용역)</p>

						<!-- <div class="div_margin11">국가종합전자조달(G2B)시스템을 통한 조달업체 등록관련 주요 내용을 다음과 같이 안내 드리오니 등록업무에 참고하시기 바랍니다.</div> -->
						<span>국가종합전자조달(G2B)시스템을 통한 조달업체 등록관련 주요 내용을 다음과 같이 안내 드리오니 등록업무에 참고하시기 바랍니다.</span>

						<div class="add_area area_2">
						<!-- <div class="content_ico_div5">등록관련 주요 내용</div> -->
						<p class="s_tit">등록관련 주요 내용</p>
						<!-- <div class="txt_pad4 div_margin13 div_margin11"> -->
							<table width="100%" class="table08 tb_08">

								<colgroup>
									<col style="width:20%;"/>
									<col style="width:auto;"/>
								</colgroup>

								<thead>
									<tr>
										<th scope="col">구분</th>
										<th scope="col">변경 후</th>
									</tr>
								</thead>

								<tbody>
									<tr>
										<td>면허/업 등록증</td>
										<td class="txt_l">
											ㅇ공사ㆍ용역 업종으로 모두 세분화
											<br />
											ㅇ기존 내자 일반용역(9999) ⇒ 용역업종으로 전환
											<br />
											&nbsp;&nbsp;&nbsp;※ 공사용역업종 반드시 참고(엑셀자료)
										</td>
									</tr>
									<tr>
										<td>변경 절차</td>
										<td class="txt_l">
											ㅇ업체(자기정보)관리사항 (조달청에 서류 제출 없음)
											<br />
											&nbsp;&nbsp;&nbsp;- 업체가 G2B시스템에 접속하여 자기정보를 직접 변경   하고 관리함
											<br /><br />
											ㅇ변경신청 사항(조달청에 증빙서류 제출)
											<br />
											&nbsp;&nbsp;&nbsp;- 업체가 G2B시스템에 접속하여 변경 내용을 입력하고   전송 후 시행문과 증빙 서류를  조달청에 
											&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;방문 또는 우편 송부하여 변경 승인 받음
										</td>
									</tr>
									<tr>
										<td>사용인감</td>
										<td class="txt_l">
											ㅇ G2B홈페이지 ⇒ 로그인(좌측) ⇒ 나의 나라장터(좌측)
											<br />
											→ 사용인감 등록 및 변경관리
											<br />
											&nbsp;&nbsp;&nbsp;* 사용인감등록신청서 양식(e-고객센터⇒자료실⇒나라 장터자료실⇒64번)
										</td>
									</tr>
								</tbody>

							</table>
						</div>

						<!-- <div class="content_ico_div5">주요 내용 설명</div>
						<div class="div_margin13 contentbox_div05_02 fb">
							공사ㆍ용역업종
						</div>
						<div class="txt_pad4 div_margin13 fb">
							▲ 공사업종
						</div>
						<div class="txt_pad4 div_margin13 div_margin11" style="line-height:18px;">
							- 등록대상 : 건설산업기본법 등에 의한 등록수첩을 소지하고 있는 업체에 해당
							<br /><br />
							☞ 공사업종 등록 절차
							<br />
							⊙ 면허종류  :  면허명을 입력 → 찾기선택 → 확인 → 송신 → 시행문출력→ 접수 등록기관에 시행문과 증빙서류를 방문 또는
							<br />
							&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;우편 송부 → 조달청에서 변경승인
							<br />
							＊면허명이 긴 경우는 앞의 한자리 또는 두자리를 선택하여 면허명 찾기 가능
						</div>

						<div class="txt_pad4 div_margin13 fb">
							▲ 용역업종
						</div>
						<div class="txt_pad4 div_margin13 div_margin11" style="line-height:18px;">
							「공사ㆍ용역」항목에서 업체에서 보유하고 있는 업종(등록 또는 신고)을 확인하여 누락된 경우에는 변경 신청
							<br /><br />
							☞ 업종명 찾는 방법
							<br />
							⊙ 면허종류  :  면허명을 입력 → 찾기선택 → 확인 → 송신 → 시행문출력→ 접수 등록기관에 시행문과 증빙서류를 방문 또는
							<br />
							&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;우편 송부 → 조달청에서 변경승인
							<br /><br />
							⊙ 업종명 찾는 방법 유의사항
							<br />
							&nbsp;&nbsp;&nbsp;&nbsp;▣ 업종명은 등록 또는 신고서 발행 관서의 등록ㆍ신고에 의한 증빙서류를 기준으로 되어 있으므로 업체에서 보유하고 있는 
							&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;증빙서류를 토대로 작성
							<br /><br />
							&nbsp;&nbsp;&nbsp;&nbsp;▣ 업종명이  "～용역"으로 된 업종명은 등록 또는 신고서가 없는  경우로 이에 해당되는 업체는 반드시 사업자등록증 "종목"란
							&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;에 해당 업종명을 세무서에서 추가한 후 등록 신청하여 주시기 바람
							<br />
							&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;예) 건물(시설)관리용역인 경우
							<br />
							&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;사업자등록증 "종목"란에 해당업종명 확인 → 없는 경우 → 세무서 방문하여 사업자등록증 "종목"란에 추가한후
							<br />
							&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;→ 입찰참가자격변경신청서 작성후 송신하여 변경(증빙서류 제출 없음)
							<br /><br />
							⊙ 입력방법
							<br />
							&nbsp;&nbsp;&nbsp;&nbsp;▣ 업종명 : 건물(시설)관리용역, 등록번호: 사업자등록번호, 등록일 : 사업자등록년월일
						</div> -->
						<div class="add_area area_2">
		                    <p class="s_tit">주요 내용 설명</p>
		                    <p>공사ㆍ용역업종</p>
		                	<span><strong>▲ 공사업종</strong></span>
		                    <span>- 등록대상 : 건설산업기본법 등에 의한 등록수첩을 소지하고 있는 업체에 해당</span>
		                    <div class="area_3">
		                        <p class="bullet">공사업종 등록 절차</p>
		                        <span>⊙ 면허종류 : 면허명을 입력 → 찾기선택 → 확인 → 송신 → 시행문출력→ 접수 등록기관에 시행문과 증빙서류를 방문 또는 우편 송부 → 조달청에서 변경승인<br />＊면허명이 긴 경우는 앞의 한자리 또는 두자리를 선택하여 면허명 찾기 가능</span>
		                    </div><br />
		                	<span><strong>▲ 용역업종</strong></span>
		                    <span>「공사ㆍ용역」항목에서 업체에서 보유하고 있는 업종(등록 또는 신고)을 확인하여 누락된 경우에는 변경 신청</span>
		                    <div class="area_3">
		                        <p class="bullet">업종명 찾는 방법</p>
		                        <span>⊙ 면허종류 : 면허명을 입력 → 찾기선택 → 확인 → 송신 → 시행문출력→ 접수 등록기관에 시행문과 증빙서류를 방문 또는 우편 송부 → 조달청에서 변경승인<br /><br />⊙ 업종명 찾는 방법 유의사항</span>
		                        <ul>
		                        	<li>업종명은 등록 또는 신고서 발행 관서의 등록ㆍ신고에 의한 증빙서류를 기준으로 되어 있으므로 업체에서 보유하고 있는 증빙서류를 토대로 작성</li>
		                            <li>업종명이 "～용역"으로 된 업종명은 등록 또는 신고서가 없는 경우로 이에 해당되는 업체는 반드시 사업자등록증 "종목"란에 해당 업종명을 세무서에서 추가한 후 등록 신청하여 주시기 바람<span>예) 건물(시설)관리용역인 경우<br />사업자등록증 "종목"란에 해당업종명 확인 → 없는 경우 → 세무서 방문하여 사업자등록증 "종목"란에 추가한후 → 입찰참가자격변경신청서 작성후 송신하여 변경(증빙서류 제출 없음)</span></li>
		                        </ul><br />
		                        <span>⊙ 입력방법</span>
		                        <ul>
		                        	<li>업종명 : 건물(시설)관리용역, 등록번호: 사업자등록번호, 등록일 : 사업자등록년월일</li>
		                        </ul>
		                    </div>
		                </div>

						<!-- <div class="content_ico_div5">
							업체등록사항 수정/변경
						</div>
						<div class="txt_pad4 div_margin13 fb">
							▲ 업체정보수정관리/등록증출력
						</div>
						<div class="txt_pad4 div_margin13 div_margin11" style="line-height:18px;">
							- 조달청에 별도 승인절차 없이 업체가 직정 자기정보를 수정관리하는 항목
							<br />
							&nbsp;&nbsp;＊공급물품, 전화ㆍ팩스번호, 이메일, 홈페이지주소
						</div>
						<div class="txt_pad4 div_margin13 fb">
							▲ 입찰참가자격변경신청
						</div>
						<div class="txt_pad4 div_margin13 div_margin11" style="line-height:18px;">
							- G2B시스템에 접속하여 변경 내용을 입력하고 전송 후 시행문과 증빙 서류를  조달청에 방문 또는 우편 송부하여 변경 승인 받
							&nbsp;&nbsp;아야 되는 항목
							<br />
							&nbsp;&nbsp;＊상호, 주소, 대표자, 공장주소, 제조물품, 용역업종, 입찰대리인 등
						</div> -->
						<div class="add_area area_2">
		                    <p class="s_tit">업체등록사항 수정/변경</p>
							<span><strong>▲ 업체정보수정관리/등록증출력</strong></span>
		                    <span>- 조달청에 별도 승인절차 없이 업체가 직정 자기정보를 수정관리하는 항목<br />＊공급물품, 전화ㆍ팩스번호, 이메일, 홈페이지주소 </span><br />
							<span><strong>▲ 입찰참가자격변경신청</strong></span>
		                    <span>- G2B시스템에 접속하여 변경 내용을 입력하고 전송 후 시행문과 증빙 서류를 조달청에 방문 또는 우편 송부하여 변경 승인 받아야 되는 항목<br />＊상호, 주소, 대표자, 공장주소, 제조물품, 용역업종, 입찰대리인 등</span>
		                </div>

						<!-- <div class="contentbox_div06">
							각종 전자입찰관련 문의 : 정부조달콜센터 ☎  국번없이 1588- 0800
						</div> -->
						<div class="tel_box">
		                	<span>각종 전자입찰관련 문의 : 정부조달콜센터 국번없이 1588 - 0800</span>
		                </div>

					</div>
					<!--[Txt end]-->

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