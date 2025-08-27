<%
 /**
  * @File Name : g2bEnter_04.jsp
  * @Description : 부가서비스_조달청업체정보등록방법_신청서 작성요령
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

			<div class="Sub_body015 fr">부가서비스 &gt; 조달청업체정보등록방법 &gt; 신청서 작성요령</div>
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
							<li><a href="/front/addition/g2bEnter_01.do"><span>공사용역업체안내</span></a></li>
							<li><a class="center" href="/front/addition/g2bEnter_02.do"><span>물품업체등록안내</span></a></li>
							<li><a class="m_left" href="/front/addition/g2bEnter_03.do"><span>신규등록 절차 안내자료</span></a></li>
							<li class="current"><a class="center" href="/front/addition/g2bEnter_04.do"><span>신청서 작성요령</span></a></li>
							<li><a class="m_left" href="/front/addition/g2bEnter_05.do"><span>전자입찰참가안내</span></a></li>
						</ul>
					</div>
					<div class="clear"></div>
					<!--[Tab end]-->

					<!--[Txt]-->
					<!-- <div class="div_margin9"> -->
					<div class="add_box">

						<!-- <p class="hed_tit div_margin11">
							<u>입찰참가자격 등록신청서 작성 요령</u>
						</p> -->
						<p class="tit">입찰참가자격 등록신청서 작성 요령</p>

						<!-- <div class="content_ico_div5">1. 등록 분야별 등록신청서 입력사항</div> -->
						<div class="add_area area_2">
                    		<p class="s_tit">등록 분야별 등록신청서 입력사항</p>

						<!-- <div class="txt_pad4 div_margin13 div_margin11"> -->
							<table width="100%" class="table08 tb_08">

								<colgroup>
									<col style="width:10%;"/>
									<!-- <col style="width:auto;"/>
									<col style="width:auto;"/>
									<col style="width:auto;"/>
									<col style="width:auto;"/>
									<col style="width:auto;"/> -->
									<col width="18%"/>
		                            <col width="18%"/>
		                            <col width="18%"/>
		                            <col width="18%"/>
		                            <col width="auto"/>
								</colgroup>

								<thead>
									<tr>
										<th scope="col">구분</th>
										<th scope="col">공급물품업체</th>
										<th scope="col">제조물품업체</th>
										<th scope="col">공사ㆍ용역업체</th>
										<th scope="col">공급물품ㆍ공사ㆍ용역업체</th>
										<th scope="col">제조물품ㆍ공사ㆍ용역업체</th>
									</tr>
								</thead>

								<tbody>
									<tr>
										<td>필수입력항목</td>
										<td class="txt_l" valign="top">1. 공통사항<br />2. 대표자정보<br />3. 공급물품<br />4.접수관련정보</td>
										<td class="txt_l" valign="top">1. 공통사항<br />2. 대표자정보<br />3. 공장정보<br />4. 제조물품<br />5. 접수관련정보	</td>
										<td class="txt_l" valign="top">1. 공통사항<br />2. 대표자정보<br />3. 공사ㆍ용역업종<br />4. 접수관련정보</td>
										<td class="txt_l" valign="top">1. 공통사항<br />2. 대표자정보<br />3. 공급물품<br />4. 공사ㆍ용역업종<br />5. 접수관련정보</td>
										<td class="txt_l" valign="top">1. 공통사항<br />2. 대표자정보<br />3. 공장정보<br />4. 제조물품<br />5. 공사ㆍ용역업종<br />6. 접수관련정보</td>
									</tr>
									<tr>
										<td>대상업체</td>
										<td class="txt_l" valign="top">⊙ 도ㆍ소매업체</td>
										<td class="txt_l" valign="top">⊙ 제조업체</td>
										<td class="txt_l" valign="top">⊙ 건설, 기술용역, 일반용역업체</td>
										<!-- <td class="txt_l" valign="top">
											⊙ 도ㆍ소매업체, 건
											&nbsp;&nbsp;&nbsp;&nbsp;설, 기술용역, 일
											&nbsp;&nbsp;&nbsp;&nbsp;반용역업체
										</td>
										<td class="txt_l" valign="top">
											⊙ 제조업체, 건설, 
											&nbsp;&nbsp;&nbsp;&nbsp;기술용역, 일반용
											&nbsp;&nbsp;&nbsp;&nbsp;역업체
										</td> -->
										<td class="txt_l" valign="top">⊙ 도ㆍ소매업체, 건설, 기술용역, 일반용역업체</td>
                                		<td class="txt_l" valign="top">⊙ 제조업체, 건설, 기술용역, 일반용역업체</td>
									</tr>
									<tr>
										<td>유의사항</td>
										<!-- <td class="txt_l" valign="top">
											⊙ 사업자등록증
											<br />
											&nbsp;&nbsp;&nbsp;&nbsp;- 도.소매
										</td>
										<td class="txt_l" valign="top">
											⊙ 사업자등록증
											<br />
											&nbsp;&nbsp;&nbsp;&nbsp;- 제조
											<br /><br />
											⊙ 공장 등록 (공장
											&nbsp;&nbsp;&nbsp;&nbsp;의 업종), 공장 특
											&nbsp;&nbsp;&nbsp;&nbsp;례, 직접생산확인
										</td>
										<td class="txt_l" valign="top">
											⊙ 면허수첩 또는 업
											&nbsp;&nbsp;&nbsp;&nbsp;종등록증이 있는 
											&nbsp;&nbsp;&nbsp;&nbsp;경우
										</td>
										<td class="txt_l" valign="top">
											⊙ 도ㆍ소매업을 하
											&nbsp;&nbsp;&nbsp;&nbsp;면서 면허수첩 또
											&nbsp;&nbsp;&nbsp;&nbsp;는 업종등록증이 
											&nbsp;&nbsp;&nbsp;&nbsp;있는 경우
										</td>
										<td class="txt_l" valign="top">
											⊙ 공장과 제조물품
											&nbsp;&nbsp;&nbsp;&nbsp;이 있으면서 면허
											&nbsp;&nbsp;&nbsp;&nbsp;수첩 또는 업종등
											&nbsp;&nbsp;&nbsp;&nbsp;록증이 있는 경우
										</td> -->
										<td class="txt_l" valign="top">⊙ 사업자등록증 - 도.소매</td>
		                                <td class="txt_l" valign="top">⊙ 사업자등록증 - 제조<br /><br />⊙ 공장 등록 (공장의 업종), 공장 특례, 직접생산확인</td>
		                                <td class="txt_l" valign="top">⊙ 면허수첩 또는 업종등록증이 있는 경우</td>
		                                <td class="txt_l" valign="top">⊙ 도ㆍ소매업을 하면서 면허수첩 또는 업종등록증이 있는 경우</td>
		                                <td class="txt_l" valign="top">⊙ 공장과 제조물품이 있으면서 면허수첩 또는 업종등록증이 있는 경우</td>
									</tr>
									<tr>
										<td>기타</td>
										<td class="txt_l" valign="top"></td>
										<!-- <td class="txt_l" valign="top">
											⊙ 등록하고자 하는 
											&nbsp;&nbsp;&nbsp;&nbsp;물품이 [공급물
											&nbsp;&nbsp;&nbsp;&nbsp;품]에 이미 등록
											&nbsp;&nbsp;&nbsp;&nbsp;되어 있는 경우, 
											&nbsp;&nbsp;&nbsp;&nbsp;[공급물품]에서 
											&nbsp;&nbsp;&nbsp;&nbsp;삭제 후 제조물품
											&nbsp;&nbsp;&nbsp;&nbsp;으로 등록
										</td> -->
										<td class="txt_l" valign="top">⊙ 등록하고자 하는 물품이 [공급물품]에 이미 등록 되어 있는 경우, [공급물품]에서 삭제 후 제조물품으로 등록</td>
										<td class="txt_l" valign="top"></td>
										<td class="txt_l" valign="top"></td>
										<!-- <td class="txt_l" valign="top">
											⊙ 등록하고자 하는 
											&nbsp;&nbsp;&nbsp;&nbsp;물품이 [공급물
											&nbsp;&nbsp;&nbsp;&nbsp;품]에 이미 등록
											&nbsp;&nbsp;&nbsp;&nbsp;되어 있는 경우, 
											&nbsp;&nbsp;&nbsp;&nbsp;[공급물품]에서 
											&nbsp;&nbsp;&nbsp;&nbsp;삭제 후 제조물품
											&nbsp;&nbsp;&nbsp;&nbsp;으로 등록
										</td> -->
										<td class="txt_l" valign="top">⊙ 등록하고자 하는 물품이 [공급물 품]에 이미 등록 되어 있는 경우, [공급물품]에서 삭제 후 제조물품으로 등록</td>
									</tr>
									<tr>
										<td>제출서류</td>
										<td>전송 후 출력된   시행문 참고</td>
										<td>전송 후 출력된   시행문 참고</td>
										<td>전송 후 출력된   시행문 참고</td>
										<td>전송 후 출력된   시행문 참고</td>
										<td>전송 후 출력된   시행문 참고</td>
									</tr>
								</tbody>

							</table>
						</div>

						<div class="add_area area_2">
						<!-- <div class="content_ico_div5">
							2. 제출서류
						</div> -->
						<p class="s_tit">제출서류</p>
						<!-- <div class="div_margin13 contentbox_div05_02 fb">
							공급물품업체
						</div>
						<div class="txt_pad4 div_margin13 div_margin11 txt_hit">
							⊙ 벤처기업 증명서사본(벤처기업인 경우만 해당)
							<br />
							⊙ 인감증명서원본
							<br />
							⊙ 사용인감등록(시행문 출력시 관련 내용물 있음)
							<br />
							※ 개인사업자 업체는 별도의 제출서류 없이 승인되며, 사용인감등록시 서류를 제출하시기 바람
						</div> -->
						<p>공급물품업체</p>
                    	<span>⊙ 벤처기업 증명서사본(벤처기업인 경우만 해당)<br />⊙ 인감증명서원본<br />⊙ 사용인감등록(시행문 출력시 관련 내용물 있음)<br />※ 개인사업자 업체는 별도의 제출서류 없이 승인되며, 사용인감등록시 서류를 제출하시기 바람</span>

						<!-- <div class="div_margin13 contentbox_div05_02 fb">
							제조물품업체
						</div>
						<div class="txt_pad4 div_margin13 div_margin11 txt_hit">
							⊙ 제조 증명 서류
							<br /> -->
						<p>제조물품업체</p>
                    	<span>⊙ 제조 증명 서류</span>
							<table width="100%" class="table08 tb_08">

								<colgroup>
									<col style="width:50%;"/>
									<!-- <col style="width:50%;"/> -->
									<col width=""/>
								</colgroup>

								<thead>
									<tr>
										<th scope="col">대상 업체</th>
										<th scope="col">제출 서류</th>
									</tr>
								</thead>

								<tbody>
									<tr>
										<td class="txt_l">1. 공장등록증을 소지한 업체</td>
										<!-- <td class="txt_l">
											- 임대차공장등록증명서에 임차기간이 명기되지 않은 경우에
											&nbsp;&nbsp;는 임대차계약서(임대기간 명기)를 별도 제출
										</td> -->
										<td class="txt_l">- 임대차공장등록증명서에 임차기간이 명기되지 않은 경우에는 임대차계약서(임대기간 명기)를 별도 제출</td>
									</tr>
									<tr>
										<!-- <td class="txt_l">
											2. 소기업체
											<br />
											&nbsp;&nbsp;&nbsp;(건축면적 또는 사업장 면적이 500㎡ 미만 공장)
										</td> -->
										<td class="txt_l">2. 소기업체(건축면적 또는 사업장 면적이 500㎡ 미만 공장)</td>
										<td class="txt_l">- 품질관리단 실사확인서(확인기간 약 10일)<br />※ 임차한 경우에는 임대차계약서(임대기간 명기) 사본</td>
									</tr>
									<tr>
										<td class="txt_l">3. 직접생산증명서를 소지한 업체</td>
										<td class="txt_l">- 조달청에서 확인함</td>
									</tr>
									<tr>
										<td class="txt_l">4. 생산(제조) 인가․허가․등록증을 소지한 업체</td>
										<td class="txt_l">- 해당 인가․허가․등록증</td>
									</tr>
								</tbody>

							</table>
							<!-- <br />
							⊙ 벤처기업 증명서사본(벤처기업인 경우만 해당)
							<br />
							⊙ 인감증명서원본
							<br />
							⊙ 사용인감등록(시행문 출력시 관련 내용물 있음) -->
							<span>⊙ 벤처기업 증명서사본(벤처기업인 경우만 해당)<br />⊙ 인감증명서원본<br />사용인감등록(시행문 출력시 관련 내용물 있음)</span>
						<!-- </div> -->

						<!-- <div class="div_margin13 contentbox_div05_02 fb">
							공사ㆍ용역업체
						</div>
						<div class="txt_pad4 div_margin13 div_margin11 txt_hit">
							⊙ 등기부등본사본(법인만 해당)
							<br />
							⊙ 면허수첩/업체등록증사본
							<br />
							&nbsp;&nbsp;&nbsp;&nbsp;- 일반ㆍ전문건설업인 경우 : 등록/면허수첩사본
							<br />
							&nbsp;&nbsp;&nbsp;&nbsp;- 업체등록증만 있는 경우   : 업체등록증사본
							<br />
							⊙ 인감증명서원본
							<br />
							⊙ 사용인감등록(시행문 출력시 관련 내용물 있음)
						</div> -->
							<p>공사ㆍ용역업체</p>
		                    <span>⊙ 등기부등본사본(법인만 해당)<br />⊙ 면허수첩/업체등록증사본</span>
		                    <div class="area_3">
		                        <span>- 일반ㆍ전문건설업인 경우 : 등록/면허수첩사본</span>
		                        <span>- 업체등록증만 있는 경우 : 업체등록증사본</span>
		                    </div>
		                    <span>⊙ 인감증명서원본<br />⊙ 사용인감등록(시행문 출력시 관련 내용물 있음)</span>
		                </div>

						<div class="add_area area_2">
						<!-- <div class="content_ico_div5">3. 등록신청서 입력방법</div>
						<div class="div_margin13 contentbox_div05_02 fb">문서번호  : 업체 발신 문서번호, 입력하지 않아도 됨</div>
						<div class="hed_tit2 div_margin13 txt_pad4 div_margin11">[ 기본사항 ]</div>
						<div class="div_margin13 contentbox_div05_02 fb">사업자등록번호</div>
						<div class="txt_pad4 div_margin13 div_margin11 txt_hit">
							⊙ 3-2-5 자리로 나누어 입력<br />
							⊙ 법인의 지사의 경우는 본사의 이행각서 등을 제출 후 본사 입찰증 아래 등록
						</div>

						<div class="div_margin13 contentbox_div05_02 fb">상호명 : 등기부등본상의 상호명을 그대로 입력>
						<div class="txt_pad4 div_margin13 div_margin11 txt_hit">&nbsp;&nbsp;예) ｢(주)｣를 ｢주식회사｣로 그대로 입력, 등기부등본에 한자로 등록된 경우에도 한자로등록</div>

						<br />

						<div class="div_margin13 contentbox_div05_02 fb">영문상호명 : 약식 영문 상호도 가능 단, 특수문자는 불가능</div>

						<br />

						<div class="div_margin13 contentbox_div05_02 fb">개업년월일 : 사업자등록증상의 개업년월일</div>

						<br />

						<div class="div_margin13 contentbox_div05_02 fb">입찰참가지역코드 : 사업자등록증상의 주소를 읍․면․동 단위로 입력</div>
						<div class="txt_pad4 div_margin13 div_margin11 txt_hit">&nbsp;&nbsp;예) 실제 주소지가 행정동(둔산2동)으로 나뉘어져 있어도 사업자등록증상 주소인 법정동(둔산동)으로 입력</div>

						<div class="div_margin13 contentbox_div05_02 fb">우편번호 : 실제 주소지 관할 행정동 우편번호 선택</div>
						<div class="txt_pad4 div_margin13 div_margin11 txt_hit">&nbsp;&nbsp;예) 사업자등록증에 둔산동이더라고 실제 거주지 둔산2동에 해당되는 우편주소 기입</div>

						<div class="div_margin13 contentbox_div05_02 fb">주소지</div>
						<div class="txt_pad4 div_margin13 div_margin11 txt_hit">
							&nbsp;&nbsp;⊙ 개인과세자 : 사업자등록증상 사업장 주소 기재<br />
							&nbsp;&nbsp;⊙ 법인사업자 : 사업자등록증상 본점소재지 주소 기재
						</div>

						<br />

						<div class="div_margin13 contentbox_div05_02 fb">전화번호 및 팩스번호 : 입찰업무 담당자 전화 및 팩스번호 기재</div>

						<br />

						<div class="div_margin13 contentbox_div05_02 fb">종업원수 : 노동청에 고용보험료를 내는 직원의 수</div>

						<br />

						<div class="div_margin13 contentbox_div05_02 fb">홈페이지 : 홈페이지 주소가 있는 경우만 기재</div>

						<br />

						<div class="div_margin13 contentbox_div05_02 fb">기업구분 : 해당사항이 있는 업체만 기입</div>
						<div class="txt_pad4 div_margin13 div_margin11 txt_hit">
							&nbsp;&nbsp;⊙ 창업ㆍ벤처기업 : 기관에서 발행한 창업ㆍ벤처 증명서가 있는 경우<br /><br />
							&nbsp;&nbsp;⊙ 원호기업 : 국가보훈처로부터 지정받은 물품을 공급하는 협회 및 업체<br />
							&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;- 국가보훈처장이 지정하는 국가유공자 자활용사촌<br />
							&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;- 국가유공자등단체설립에관한 법률 제17조2제5항에 의한 협회<br />
							&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;- 대한민국재향군인회법 제4조의2항에 의한 협회<br />
							&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;- 기타 국가보훈처장이 지정하는 단체<br /><br />
							&nbsp;&nbsp;⊙ 조합	<br />
							&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;- 중소기업조합법에 의한 협동조합, 사업협동조합, 협동조합연합회, 협동조합중앙회등 법인만 해당<br /><br />
							&nbsp;&nbsp;⊙ 공익단체<br />
							&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;- 직업안정법시행령 제14조 제3항<br />
							&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;▣ 법인이 아닌 단체 중 그 설립에 관하여 행정기관의 인ㆍ허가를 받았거나 행정기관에 신고를 한 단체로서 활동의<br />
							&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;공공성ㆍ사회성이 인정된 단체<br /><br />
							&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;- 부가가치세법 제39조<br />
							&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;▣ 주무관청의 허가 또는 인가를 받거나 주무관청에 등록된 단체로서 상속세및증여세법시행령 제12조 각호의 1에<br />
							&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;규정하는 사업을 하는 단체<br /><br />
							&nbsp;&nbsp;⊙ 새마을공장 : 농어촌정비법에 의하여 농공단지에 입주한 업체<br /><br />
							&nbsp;&nbsp;⊙ 문화상품 : 인간문화재 및 장인이 생산한 전통공예품을 조달청에 조달품목으로 지정 공급받고자 하는 사업자
						</div>
						<br /><br /><br /> -->
							<p class="s_tit">등록신청서 입력방법</p>
		                    <p>문서번호 : 업체 발신 문서번호, 입력하지 않아도 됨</p>
		                    <p class="b_bg">기본사항</p>
		                    <p>사업자등록번호</p>
		                 	<span>⊙ 3-2-5 자리로 나누어 입력<br />⊙ 법인의 지사의 경우는 본사의 이행각서 등을 제출 후 본사 입찰증 아래 등록</span>
		                    <p>상호명 : 등기부등본상의 상호명을 그대로 입력</p>
		                    <span>예) ｢(주)｣를 ｢주식회사｣로 그대로 입력, 등기부등본에 한자로 등록된 경우에도 한자로등록</span>
		                    <p>영문상호명 : 약식 영문 상호도 가능 단, 특수문자는 불가능</p>
		                    <p>개업년월일 : 사업자등록증상의 개업년월일</p>
		                    <p>입찰참가지역코드 : 사업자등록증상의 주소를 읍․면․동 단위로 입력</p>
		                    <span>예) 실제 주소지가 행정동(둔산2동)으로 나뉘어져 있어도 사업자등록증상 주소인 법정동(둔산동)으로 입력</span>
		                    <p>우편번호 : 실제 주소지 관할 행정동 우편번호 선택</p>
		                    <span>예) 사업자등록증에 둔산동이더라고 실제 거주지 둔산2동에 해당되는 우편주소 기입</span>
		                    <p>주소지</p>
		                    <span>⊙ 개인과세자 : 사업자등록증상 사업장 주소 기재<br />⊙ 법인사업자 : 사업자등록증상 본점소재지 주소 기재</span>
		                    <p>전화번호 및 팩스번호 : 입찰업무 담당자 전화 및 팩스번호 기재</p>
		                    <p>종업원수 : 노동청에 고용보험료를 내는 직원의 수</p>
		                    <p>홈페이지 : 홈페이지 주소가 있는 경우만 기재</p>
		                    <p>기업구분 : 해당사항이 있는 업체만 기입</p>
		                    <span>⊙ 창업ㆍ벤처기업 : 기관에서 발행한 창업ㆍ벤처 증명서가 있는 경우</span>
		                    <span>⊙ 원호기업 : 국가보훈처로부터 지정받은 물품을 공급하는 협회 및 업체
		                    	<div class="area_3">- 국가보훈처장이 지정하는 국가유공자 자활용사촌<br />- 국가유공자등단체설립에관한 법률 제17조2제5항에 의한 협회<br />- 대한민국재향군인회법 제4조의2항에 의한 협회<br />- 기타 국가보훈처장이 지정하는 단체</div>
		                    </span>
		                    <span>⊙ 조합
		                    	<div class="area_3">- 중소기업조합법에 의한 협동조합, 사업협동조합, 협동조합연합회, 협동조합중앙회등 법인만 해당</div>
		                    </span>
		                    <span>⊙ 공익단체
		                    	<div class="area_3">
		                            - 직업안정법시행령 제14조 제3항
		                        	<ul>
		                            	<li>법인이 아닌 단체 중 그 설립에 관하여 행정기관의 인ㆍ허가를 받았거나 행정기관에 신고를 한 단체로서 활동의 공공성ㆍ사회성이 인정된 단체</li>
		                            </ul>
		                            - 부가가치세법 제39조 
		                        	<ul>
		                            	<li>주무관청의 허가 또는 인가를 받거나 주무관청에 등록된 단체로서 상속세및증여세법시행령 제12조 각호의 1에 규정하는 사업을 하는 단체</li>
		                            </ul>
		                        </div>
		                    </span>
		                    <span>⊙ 새마을공장 : 농어촌정비법에 의하여 농공단지에 입주한 업체</span>
		                    <span>⊙ 문화상품 : 인간문화재 및 장인이 생산한 전통공예품을 조달청에 조달품목으로 지정 공급받고자 하는 사업자</span>
		                </div>
						
						<!-- <div class="hed_tit2 div_margin13 txt_pad4 div_margin11">&lt;&lt; 법인의 경우 &gt;&gt;</div>
						<div class="div_margin13 contentbox_div05_02 fb">법인설립일 : 등기부등본상 ｢회사성립연월일｣</div>

						<br />

						<div class="div_margin13 contentbox_div05_02 fb">
							법인등록번호 : 등기부등본상 등록번호<br /><br />
							※ 법인등록번호가 없는 비영리법인이나 종교단체의 경우는 <법인등록번호가 없는 경우 체크>하고 관련부처의 허가번호 기재
						</div>

						<br />

						<div class="div_margin13 contentbox_div05_02 fb">자본금 : 등기부등본상 ｢자본의 총액｣</div>

						<br /><br /><br />

						<div class="hed_tit2 div_margin13 txt_pad4 div_margin11">[ 대표자 정보 ]</div>
						<div class="div_margin13 contentbox_div05_02 fb">대표자 성명 및 주민번호</div>
						<div class="txt_pad4 div_margin13 div_margin11 txt_hit">
							&nbsp;&nbsp;⊙ 대표자 입력	<br />
							&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;- 1명인 경우 : 인적사항 입력, 대표 대표자 여부를 Y로 선택한 다음 추가버튼 클릭<br />
							&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;- 2명 이상인 경우 : 인적사항을 입력하고 대표 대표자 여부에 한명만 Y로 선택하여 추가하고 나머지는 N으로 선택하고
							&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;추가하여 등록
						</div>

						<br />

						<div class="div_margin13 contentbox_div05_02 fb">e-메일/핸드폰번호 : 가급적 대표 대표자의 메일 주소 및 휴대전화(필수)를 기재</div>

						<br /><br /><br />

						<div class="hed_tit2 div_margin13 txt_pad4 div_margin11">[ 공급물품 ]</div>
						<div class="div_margin13 contentbox_div05_02 fb">물품명</div>
						<div class="txt_pad4 div_margin13 div_margin11 txt_hit">
							&nbsp;&nbsp;⊙ 업체에서 취급하고 있는 물품을 등록<br /><br />
							&nbsp;&nbsp;⊙ 입찰공고에 특정물품 등록을 자격요건으로 하고 있는 경우 업체는 반드시 입찰참가 품목명(G2B분류번호 8자리)으로 등록
							&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;되어 있어야 함	<br /><br />
							&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;☞ 공급물품 등록 절차<br />
							&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;▣ 품목명 찾기 클릭<br />
							&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;◈ 구분 :  G2B분류번호, 정부물품분류 선택<br />
							&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;◈ G2B분류명(G2B분류번호선택시) : 물품명을 입력 → 찾기선택 → 조회품목등록<br />
							&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;◈ 등록한 물품중 하나만 대표물품여부 "Y"로하고 나머지는 "N"으로 등록<br /><br />
							&nbsp;&nbsp;⊙ 공급물품 검색 요령<br />
							&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;☞ G2B목록정보에  분류되어 있는 물품을 검색하여 등록하는 절차<br />
							&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;▣ G2B → 목록정보(우측 상단) → 일반검색 → 품명검색 → 한글품명 → 검색하여 해당g2b 분류번호 확인
						</div> -->
						<div class="add_area area_2">
		                    <p class="b_bg">법인의 경우</p>
		                    <p>법인설립일 : 등기부등본상 ｢회사성립연월일｣</p>
		                    <p>법인등록번호 : 등기부등본상 등록번호</p>
		                    <span>※ 법인등록번호가 없는 비영리법인이나 종교단체의 경우는 &lt;법인등록번호가 없는 경우 체크&gt;하고 관련부처의 허가번호 기재</span>
		                    <p>자본금 : 등기부등본상 ｢자본의 총액｣</p><br />
		                    
		                    <span class="bg">대표자 정보</span>
		                    <p>대표자 성명 및 주민번호</p>
		                    <span>⊙ 대표자 입력
		                    	<div class="area_3">- 1명인 경우 : 인적사항 입력, 대표 대표자 여부를 Y로 선택한 다음 추가버튼 클릭<br />- 2명 이상인 경우 : 인적사항을 입력하고 대표 대표자 여부에 한명만 Y로 선택하여 추가하고 나머지는 N으로 선택하고 추가하여 등록</div>
		                    </span>
		                    <p>e-메일/핸드폰번호 : 가급적 대표 대표자의 메일 주소 및 휴대전화(필수)를 기재</p><br />
		                    
		                    <span class="bg">공급물품</span>
		                    <p>물품명</p>
		                    <span>⊙ 업체에서 취급하고 있는 물품을 등록</span>
		                    <span>⊙ 입찰공고에 특정물품 등록을 자격요건으로 하고 있는 경우 업체는 반드시 입찰참가 품목명(G2B분류번호 8자리)으로 등록되어 있어야 함
		                    	<div class="area_3">
		                        	<strong>공급물품 등록 절차</strong>
		                            <span>- 품목명 찾기 클릭</span>
		                            <ul>
		                            	<li>구분 : G2B분류번호, 정부물품분류 선택</li>
		                            	<li>G2B분류명(G2B분류번호선택시) : 물품명을 입력 → 찾기선택 → 조회품목등록</li>
		                            	<li>등록한 물품중 하나만 대표물품여부 "Y"로하고 나머지는 "N"으로 등록</li>
		                            </ul>
		                        </div>
		                    </span>
		                    <span>⊙ 공급물품 검색 요령
		                    	<div class="area_3">
		                        	<strong>G2B목록정보에 분류되어 있는 물품을 검색하여 등록하는 절차</strong>
		                            <span>- G2B → 목록정보(우측 상단) → 일반검색 → 품명검색 → 한글품명 → 검색하여 해당g2b 분류번호 확인</span>
		                        </div>
		                    </span>
		                </div>

						<!-- <div class="hed_tit2 div_margin13 txt_pad4 div_margin11">[ 공장정보 ]  ※ 물품제조 업체만 해당</div>
						<div class="div_margin13 contentbox_div05_02 fb">공장명을 기입하며 공장이 여러 개일 경우는 추가 기능을 이용하여 입력</div>
						<div class="txt_pad4 div_margin13 div_margin11 txt_hit">&nbsp;&nbsp;※ 같은 공장 이름으로 2개 이상 등록할 수 없음</div>

						<br />

						<div class="div_margin13 contentbox_div05_02 fb">우편번호 및 주소 : 공장주소에 해당되는 주소지 선택하여 입력</div>

						<br />

						<div class="div_margin13 contentbox_div05_02 fb">전화번호 및 팩스번호 : 공장에 관련된 전화번호 및 팩스번호 기재</div>

						<br />

						<div class="div_margin13 contentbox_div05_02 fb">공장 임대 여부 : 임차한 공장시설일 경우 확인 등록</div> -->
						<div class="add_area area_2">
		                    <span class="bg">공장정보 ※ 물품제조 업체만 해당</span>
		                    <p>공장명을 기입하며 공장이 여러 개일 경우는 추가 기능을 이용하여 입력</p>
		                    <span>※ 같은 공장 이름으로 2개 이상 등록할 수 없음</span>
		                    <p>우편번호 및 주소 : 공장주소에 해당되는 주소지 선택하여 입력</p>
		                    <p>전화번호 및 팩스번호 : 공장에 관련된 전화번호 및 팩스번호 기재</p>
		                    <p>공장 임대 여부 : 임차한 공장시설일 경우 확인 등록</p>
		                </div>

						<!-- <div class="hed_tit2 div_margin13 txt_pad4 div_margin11">[ 제조물품 ]</div>
						<div class="div_margin13 contentbox_div05_02 fb">제조물품명(G2B분류번호 8자리)</div>
						<div class="txt_pad4 div_margin13 div_margin11 txt_hit">
							&nbsp;&nbsp;⊙ 제조에 필요한 생산공장을 보유한 경우에만 해당<br /><br />
							&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;☞ 제조물품 등록 절차<br />
							&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;▣ 품목명 찾기 클릭<br />
							&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;◈ 구분 :  G2B분류번호, 정부물품분류 선택<br />
							&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;◈ G2B분류명(G2B분류번호선택시) : 물품명을 입력 → 찾기선택 → 조회품목등록<br />
							&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;◈ 등록한 물품중 하나만 대표물품여부 "Y"로하고 나머지는 "N"으로 등록<br />
							&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;※ 등록하고자 하는 물품이 [공급물품]에 이미 등록되어 있는 경우, [공급물품]에서 해당물품 삭제 후 제조물품으로 
							&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;등록)<br />
							&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;즉, 동일 물품을 제조, 공급에 이중으로 등록할 수 없음(공급물품&lt;제조물품)<br /><br />
							&nbsp;&nbsp;⊙ 다수의 물품 등록은 추가 기능을 이용하여 등록하고 하나에만 대표물품여부에 "Y"<br /><br />
							&nbsp;&nbsp;⊙ 제조물품 검색 요령<br /><br />
							&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;☞ G2B목록정보에  분류되어 있는 물품을 검색하여 등록하는 절차<br />
							&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;▣ G2B → 목록정보(상단 중앙) → 일반검색 → 품명검색 → 한글품명 → 검색하여 해당g2b 분류번호 확인
						</div>

						<br />

						<div class="div_margin13 contentbox_div05_02 fb">형식승인번호 : 형식승인서에 기재된  물품에 대한 번호</div>

						<br />

						<div class="div_margin13 contentbox_div05_02 fb">제조증명 서류</div>
						<div class="txt_pad4 div_margin13 div_margin11 txt_hit">
							&nbsp;&nbsp;⊙ 직접생산증명, 공장등록증, 건축물관리대장(직접생산확인신청서) 등 해당사항 체크<br /><br />
							&nbsp;&nbsp;⊙ 생산(제조)인가ㆍ허가ㆍ등록증
						</div> -->
						<div class="add_area area_2">
		                    <span class="bg">제조물품</span>
		                    <p>제조물품명(G2B분류번호 8자리)</p>
		                    <span>⊙ 제조에 필요한 생산공장을 보유한 경우에만 해당
		                    	<div class="area_3">
		                        	<strong>제조물품 등록 절차</strong>
		                            <span>- 품목명 찾기 클릭</span>
		                            <ul>
		                            	<li>구분 : G2B분류번호, 정부물품분류 선택</li>
		                            	<li>G2B분류명(G2B분류번호선택시) : 물품명을 입력 → 찾기선택 → 조회품목등록</li>
		                            	<li>등록한 물품중 하나만 대표물품여부 "Y"로하고 나머지는 "N"으로 등록</li>
		                            </ul>
		                            <span>※ 등록하고자 하는 물품이 [공급물품]에 이미 등록되어 있는 경우, [공급물품]에서 해당물품 삭제 후 제조물품으로 등록)<br />즉, 동일 물품을 제조, 공급에 이중으로 등록할 수 없음(공급물품<제조물품)</span>
		                        </div>
		                    </span>
		                    <span>⊙ 다수의 물품 등록은 추가 기능을 이용하여 등록하고 하나에만 대표물품여부에 "Y"</span>
		                    <span>⊙ 제조물품 검색 요령
		                    	<div class="area_3">
		                        	<strong>G2B목록정보에 분류되어 있는 물품을 검색하여 등록하는 절차</strong>
		                            <span>- G2B → 목록정보(상단 중앙) → 일반검색 → 품명검색 → 한글품명 → 검색하여 해당g2b 분류번호 확인</span>
		                        </div>
		                    </span>
		                    <p>형식승인번호 : 형식승인서에 기재된 물품에 대한 번호</p>
		                    <p>제조증명 서류</p>
		                    <span>⊙ 직접생산증명, 공장등록증, 건축물관리대장(직접생산확인신청서) 등 해당사항 체크</span>
		                    <span>⊙ 생산(제조)인가ㆍ허가ㆍ등록증</span>
		                </div>

						<!-- <div class="hed_tit2 div_margin13 txt_pad4 div_margin11">[ 공사ㆍ용역업종․기타업종 ]</div>
						<div class="div_margin13 contentbox_div05_02 fb">업종명</div>
						<div class="txt_pad4 div_margin13 div_margin11 txt_hit">
							&nbsp;&nbsp;⊙ 면허수첩/등록증이 있는 경우(각 기관에서 발행한 신고 또는 등록증)<br /><br />
							&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;☞ 공사ㆍ용역․기타업종 입력 절차<br />
							&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;▣ 업종명 : 업종명찾기 클릭 →면허명 입력 → 찾기 → 등록번호입력→등록일입력→시공능력평가액입력→평가액기준년
							&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;도입력→대표업종여부선택<br />
							&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;＊등록된 업종 중 하나만 대표업종여부 "Y"로하고 나머지는 "N"으로 등록<br /><br />
							&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;- 면허명 찾기 : 면허수첩 또는 등록증상의 업종명을 한 두자리 또는 전체 입력하여 조회<br />
							&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;- 등록번호 : 등록/면허수첩상 등록기관 발행번호 입력<br />
							&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;예) 대전동구2000-12-14<br />
							&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;- 등록일 : 등록/면허수첩에 기재되어 있는 등록일<br />
							&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;- 시공능력평가액 : 등록/면허 수첩에 있는 평가액을 기재(없는 경우 기재하지 않음)<br />
							&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;- 평가액기준년도 : 등록/면허수첩에 기재되어 있는 평가액 기준년도 기입<br />
							&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;- 유효기간 만료일자 : 등록/면허수첩에 기재되어 있는 일자<br /><br />
							&nbsp;&nbsp;⊙ 면허수첩/등록증이 없는 경우(업종명이『 ～용역』으로 끝나는 명칭)<br />
							&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;- 사업자등록증 "종목"란에 등록코자 하는 용역명 또는 유사명이 있어야 등록 가능<br />
							&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;- 사업자등록증 "종목"란에 없는 경우는  세무서를 방문하여 사업자등록증 "종목"란에 용역명 또는 유사명을 추가 하고 등록
							&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;해야 됨<br /><br />
							&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;☞ 용역업종 입력 절차<br />
							&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;▣ 업종명 : 찾기클릭 →용역명입력 → 찾기 → 등록번호입력→등록일입력→대표업종여부선택<br />
							&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;＊등록된 업종 중 하나만 대표업종여부 "Y"로하고 나머지는 "N"으로 등록<br /><br />
							&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;- 업종명 찾기 : 용역 입력하여 업종확인<br />
							&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;- 등록번호 : 사업자등록번호를 입력<br />
							&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;- 등록일 : 사업자등록증 개시년월일 입력<br />
							&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;- 시공능력평가액 및 평가액 기준년도 : 기재하지 않음
						</div> -->
						<div class="add_area area_2">
		                    <span class="bg">공사ㆍ용역업종․기타업종</span>
		                    <p>업종명</p>
		                    <span>⊙ 면허수첩/등록증이 있는 경우(각 기관에서 발행한 신고 또는 등록증)
		                    	<div class="area_3">
		                        	<strong>공사ㆍ용역․기타업종 입력 절차</strong>
		                            <span>- 업종명 : 업종명찾기 클릭 →면허명 입력 → 찾기 → 등록번호입력→등록일입력→시공능력평가액입력→평가액기준년도입력→대표업종여부선택<br />＊등록된 업종 중 하나만 대표업종여부 "Y"로하고 나머지는 "N"으로 등록</span>
		                            <ul>
		                            	<li>면허명 찾기 : 면허수첩 또는 등록증상의 업종명을 한 두자리 또는 전체 입력하여 조회</li>
		                            	<li>등록번호 : 등록/면허수첩상 등록기관 발행번호 입력<br />예) 대전동구2000-12-14</li>
		                            	<li>등록일 : 등록/면허수첩에 기재되어 있는 등록일</li>
		                            	<li>시공능력평가액 : 등록/면허 수첩에 있는 평가액을 기재(없는 경우 기재하지 않음)</li>
		                            	<li>평가액기준년도 : 등록/면허수첩에 기재되어 있는 평가액 기준년도 기입</li>
		                            	<li>유효기간 만료일자 : 등록/면허수첩에 기재되어 있는 일자</li>
		                            </ul>
		                        </div>
		                    </span>
		                    <span>⊙ 면허수첩/등록증이 없는 경우(업종명이『 ～용역』으로 끝나는 명칭)
		                    	<div class="area_3">
		                            <span>- 사업자등록증 "종목"란에 등록코자 하는 용역명 또는 유사명이 있어야 등록 가능</span>
		                            <span>- 사업자등록증 "종목"란에 없는 경우는 세무서를 방문하여 사업자등록증 "종목"란에 용역명 또는 유사명을 추가 하고 등록해야 됨</span><br />
		                            <strong>용역업종 입력 절차</strong>
		                            <span>- 업종명 : 찾기클릭 →용역명입력 → 찾기 → 등록번호입력→등록일입력→대표업종여부선택<br />＊등록된 업종 중 하나만 대표업종여부 "Y"로하고 나머지는 "N"으로 등록</span>
		                            <ul>
		                            	<li>업종명 찾기 : 용역 입력하여 업종확인</li>
		                            	<li>등록번호 : 사업자등록번호를 입력</li>
		                            	<li>등록일 : 사업자등록증 개시년월일 입력</li>
		                            	<li>시공능력평가액 및 평가액 기준년도 : 기재하지 않음</li>
		                            </ul>
		                        </div>
		                    </span>
		                </div>

						<!-- <div class="hed_tit2 div_margin13 txt_pad4 div_margin11">[ 입찰대리인 ]</div>
						<div class="hed_tit2 div_margin13 div_margin11">※ 입찰대리인은 필수입력 항목은 아니므로 기입하지 않아도 됨</div>
						<div class="div_margin13 contentbox_div05_02 fb">부서 : 근무부서 입력</div>

						<br />

						<div class="div_margin13 contentbox_div05_02 fb">부서 : 근무부서 입력</div>

						<br />

						<div class="div_margin13 contentbox_div05_02 fb">직책명 : 회사의 직책 입력</div>

						<br />

						<div class="div_margin13 contentbox_div05_02 fb">성명 및 주민등록번호 : 입찰대리인만 입력 (대표자 제외)</div>

						<br />

						<div class="div_margin13 contentbox_div05_02 fb">전화번호 및 팩스번호 : 입찰기관과 연락 가능한 담당자전화 및 팩스번호 입력</div>

						<br />

						<div class="div_margin13 contentbox_div05_02 fb">이메일 : 기관에서 이메일로 문서를 보낼시 받아볼 수 있는 메일주소 기입</div>

						<br />

						<div class="div_margin13 contentbox_div05_02 fb">휴대폰번호 : 입찰관련 담당자 휴대폰번호 기입</div> -->
						<div class="add_area area_2">
		                    <span class="bg">입찰대리인&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;※ 입찰대리인은 필수입력 항목은 아니므로 기입하지 않아도 됨</span>
		                    <p>부서 : 근무부서 입력</p>
		                    <p>직책명 : 회사의 직책 입력</p>
		                    <p>성명 및 주민등록번호 : 입찰대리인만 입력 (대표자 제외)</p>
		                    <p>전화번호 및 팩스번호 : 입찰기관과 연락 가능한 담당자전화 및 팩스번호 입력</p>
		                    <p>이메일 : 기관에서 이메일로 문서를 보낼시 받아볼 수 있는 메일주소 기입</p>
		                    <p>휴대폰번호 : 입찰관련 담당자 휴대폰번호 기입</p>
		                </div>

						<!-- <div class="hed_tit2 div_margin13 txt_pad4 div_margin11">[ 접수관련정보 ]</div>
						<div class="div_margin13 contentbox_div05_02 fb">등록기관 : 업체에서 가장 가까운 조달청을 선택</div>
						<div class="txt_pad4 div_margin13 div_margin11 txt_hit">
							&nbsp;&nbsp;⊙ 택하여 전송한 조달청에 시행문을 출력하여 제출서류가 있으면 우편 또는 방문에 의거 제출해야 하므로 업체에서 가장 이용 
							&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;편리한 본(지방)청을 선택
						</div>

						<br />

						<div class="div_margin13 contentbox_div05_02 fb">청렴계약 이행서약서 : 동의함에 체크</div>

						<br />

						<div class="div_margin13 contentbox_div05_02 fb">등록결과를 받고자하는 이메일 주소 및 휴대폰번호</div>
						<div class="txt_pad4 div_margin13 txt_hit">
							&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;☞ 진행 과정에 대한 확인은 G2B ⇒ 이용자등록(중앙상단) ⇒ 조달업체이용자(좌측) =>등록신청확인 및 시행문출력에서 
							&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;할 수 있으며, 확정 등록되면 그 사항이 메일로 송부됨
						</div> -->
						<div class="add_area area_2">
		                    <span class="bg">접수관련정보</span>
		                    <p>등록기관 : 업체에서 가장 가까운 조달청을 선택</p>
		                    <span>⊙ 택하여 전송한 조달청에 시행문을 출력하여 제출서류가 있으면 우편 또는 방문에 의거 제출해야 하므로 업체에서 가장 이용편리한 본(지방)청을 선택</span>
		                    <p>청렴계약 이행서약서 : 동의함에 체크</p>
		                    <p>등록결과를 받고자하는 이메일 주소 및 휴대폰번호</p>
		                    <span><strong>진행 과정에 대한 확인은 G2B ⇒ 이용자등록(중앙상단) ⇒ 조달업체이용자(좌측) =>등록신청확인 및 시행문출력에서 할 수 있으며, 확정 등록되면 그 사항이 메일로 송부됨</strong></span>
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