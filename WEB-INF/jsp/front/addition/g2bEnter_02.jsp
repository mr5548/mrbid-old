<%
 /**
  * @File Name : g2bEnter_02.jsp
  * @Description : 부가서비스_조달청업체정보등록방법_물품업체등록안내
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

			<div class="Sub_body015 fr">부가서비스 &gt; 조달청업체정보등록방법 &gt; 물품업체등록안내</div>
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
							<li class="current"><a class="center" href="/front/addition/g2bEnter_02.do"><span>물품업체등록안내</span></a></li>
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

						<!-- <p class="hed_tit div_margin11"> --><p class="tit">업체등록 주요사항 안내(물품)</p>

						<!-- <div class="div_margin11">국가종합전자조달(G2B)시스템을 통한 조달업체 등록관련 주요 내용을 다음과 같이 안내 드리오니 등록업무에 참고하시기 바랍니다.</div> -->
						<span>국가종합전자조달(G2B)시스템을 통한 조달업체 등록관련 주요 내용을 다음과 같이 안내 드리오니 등록업무에 참고하시기 바랍니다.</span>

						<!-- <div class="content_ico_div5">
							등록관련 주요 내용
						</div>
						<div class="txt_pad4 div_margin13 div_margin11">
							<table width="100%" class="table08">

								<colgroup>
									<col style="width:20%;"/>
									<col style="width:auto;"/>
								</colgroup>

								<thead>
									<tr>
										<th scope="col">구분</th>
										<th scope="col">내용</th>
									</tr>
								</thead>

								<tbody>
									<tr>
										<td>물품등록</td>
										<td class="txt_l">
											ㅇ공급물품(업체가 해당 물품을 등록ㆍ삭제 가능)
											<br />
											&nbsp;&nbsp;&nbsp;- 업체에서 직접 변경하고 관리함
											<br />
											ㅇ제조물품(공장이 있는 경우만 해당)
											<br />
											&nbsp;&nbsp;&nbsp;- 조달청에 증빙서류 제출 및 승인절차 필요
										</td>
									</tr>
									<tr>
										<td>변경사항 정정</td>
										<td class="txt_l">
											ㅇ업체(자기정보)관리사항 (조달청에 서류 제출 없음)
											<br />
											&nbsp;&nbsp;&nbsp;- 업체가 G2B시스템에 접속하여 자기정보를 직접 변경   하고 관리함
											<br /><br />
											ㅇ변경신청 사항(조달청에 증빙서류 제출)
											<br />
											&nbsp;&nbsp;&nbsp;- 업체가 G2B시스템에 접속하여 변경 내용을 입력하고   전송 후 시행문과 증빙 서류를  조달청에 
											&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;방문 또는   우편 송부하여 변경 승인 받음
										</td>
									</tr>
									<tr>
										<td>사용인감</td>
										<td class="txt_l">
											ㅇ G2B홈페이지 ⇒ 로그인(좌측) ⇒ 나의 나라장터(좌측)
											<br />
											&nbsp;&nbsp;&nbsp;&nbsp;→ 사용인감등록 및 변경
											<br />
											&nbsp;&nbsp;&nbsp;&nbsp;→ 사용인감등록신청서 양식
										</td>
									</tr>
									<tr>
										<td>용역업종</td>
										<td class="txt_l">
											ㅇ용역 업종으로 모두 세분화 등록
											<br />
											&nbsp;&nbsp;&nbsp;&nbsp;※ 공사용역업종 반드시 참고바람(엑셀자료)
										</td>
									</tr>
								</tbody>

							</table>
						</div> -->
						<div class="add_area area_2">
		                    <p class="s_tit">등록관련 주요 내용</p>
		                    <table width="100%" class="table08 tb_08">
		
		                        <colgroup>
		                            <col width="20%"/>
		                            <col width="auto"/>
		                        </colgroup>
		
		                        <thead>
		                            <tr>
		                                <th scope="col">구분</th>
		                                <th scope="col">내용</th>
		                            </tr>
		                        </thead>
		
		                        <tbody>
		                            <tr>
		                                <td>물품등록</td>
		                                <td class="txt_l">
		                                	ㅇ공급물품(업체가 해당 물품을 등록ㆍ삭제 가능)<br />
		                                    &nbsp;&nbsp;&nbsp;- 업체에서 직접 변경하고 관리함<br />
		                                   	 ㅇ제조물품(공장이 있는 경우만 해당)<br />
		                                    &nbsp;&nbsp;&nbsp;- 조달청에 증빙서류 제출 및 승인절차 필요
		                                </td>
		                            </tr>
		                            <tr>
		                                <td>변경사항 정정</td>
		                                <td class="txt_l">
	                                    	ㅇ업체(자기정보)관리사항 (조달청에 서류 제출 없음)<br />
		                                    &nbsp;&nbsp;&nbsp;- 업체가 G2B시스템에 접속하여 자기정보를 직접 변경하고 관리함<br /><br />
	                                    	ㅇ변경신청 사항(조달청에 증빙서류 제출)<br />
		                                    &nbsp;&nbsp;&nbsp;- 업체가 G2B시스템에 접속하여 변경 내용을 입력하고 전송 후 시행문과 증빙 서류를 조달청에 방문 또는 우편 송부하여 변경 승인 받음
		                                </td>
		                            </tr>
		                            <tr>
		                                <td>사용인감</td>
		                                <td class="txt_l">
	                                    	ㅇ G2B홈페이지 ⇒ 로그인(좌측) ⇒ 나의 나라장터(좌측)<br />
		                                    &nbsp;&nbsp;&nbsp;&nbsp;→ 사용인감등록 및 변경<br />
		                                    &nbsp;&nbsp;&nbsp;&nbsp;→ 사용인감등록신청서 양식
		                                </td>
		                            </tr>
		                            <tr>
		                                <td>용역업종</td>
		                                <td class="txt_l">
		                                  	  ㅇ용역 업종으로 모두 세분화 등록<br />
		                                    &nbsp;&nbsp;&nbsp;&nbsp;※ 공사용역업종 반드시 참고바람(엑셀자료)
		                                </td>
		                            </tr>
		                        </tbody>
		                    </table>
		                </div>

						<!-- <div class="content_ico_div5">
							내용 및 절차 설명
						</div>
						<div class="div_margin13 contentbox_div05_02 fb">
							물품등록
						</div>
						<div class="txt_pad4 div_margin13 fb">
							▲ 공급물품
						</div>
						<div class="txt_pad4 div_margin13 div_margin11" style="line-height:18px;">
							- 사업자등록증 "종목"과 관계없이 업체에서『자기정보확인관리/등록증출력』에서 입찰참가 희망 물품을 추가하여 입찰 참여
							<br /><br />
							☞ 물품 찾는 절차
							<br />
							⊙ 구분 :  물품분류, 정부물품분류 선택은 반드시 입찰공고서의 내용을 참고하여 선택하여 주시기 바람
							<br />
							⊙ 물품분류명   : 물품명을 입력  → 찾기클릭 → 해당번호클릭→등록버튼클릭
							<br />
							⊙ 물품분류번호 : 물품번호 입력  → 찾기클릭 → 해당번호클릭→등록버튼클릭
							<br />
							&nbsp;&nbsp;&nbsp;&nbsp;＊입찰 공고서에 분류번호 122300으로 공고가 되었을 경우는 분류번호 입력  찾기하여 검색
						</div>

						<div class="txt_pad4 div_margin13 fb">
							▲ 제조물품
						</div>
						<div class="txt_pad4 div_margin13 div_margin11" style="line-height:18px;">
							- 등록대상 : 공장(공장등록증, 건축물관리대장, 중기청의 직접생산증명서, 생산(제조)인가ㆍ허가ㆍ등록증)이 있는  업체만 등록
							&nbsp;&nbsp;&nbsp;할 수 있음
							<br /><br />
							☞ 물품 찾는 절차
							<br />
							⊙ 구분 : 물품분류, 정부물품분류 선택은 반드시 입찰공고서의 내용을 참고하여 선택하여 주시기 바람
							<br />
							⊙ 물품분류명   : 찾기 → 물품명을 입력 → 찾기선택 → 조회품목등록
							<br />
							※ 1. 동일 품목을 제조, 공급에 이중적으로 등록할 수 없으므로 이 경우에는 제조물품에만 등록하시기 바람( 공급물품＜제조물
							&nbsp;&nbsp;&nbsp;품)
							<br /><br />
							&nbsp;&nbsp;&nbsp;2. 물품명이 검색되지 않는 경우는 물품관리과에 목록화 요청하여 부여 받음
						</div>

						<div class="div_margin13 contentbox_div05_02 fb">
							변경사항 정정
						</div>
						<div class="txt_pad4 div_margin13 fb">
							▲ 자기정보확인관리/등록증출력
						</div>
						<div class="txt_pad4 div_margin13 div_margin11" style="line-height:18px;">
							- 조달청에 별도 승인절차 없이 업체가 직정 자기정보를 수정․관리하는 항목
							<br />
							&nbsp;&nbsp;&nbsp;＊공급물품, 전화ㆍ팩스번호, 이메일, 홈페이지주소
						</div>

						<div class="txt_pad4 div_margin13 fb">
							▲ 입찰참가자격변경신청
						</div>
						<div class="txt_pad4 div_margin13 div_margin11" style="line-height:18px;">
							- G2B시스템에 접속하여 변경 내용을 입력하고 전송 후 시행문과 증빙 서류를  조달청에 방문 또는 우편 송부하여 변경 승인 받
							&nbsp;&nbsp;&nbsp;아야 되는 항목
							<br />
							&nbsp;&nbsp;&nbsp;＊상호, 주소, 대표자, 공장주소, 제조물품, 용역업종, 입찰대리인 등
						</div>

						<div class="div_margin13 contentbox_div05_02 fb">
							용역업종
						</div>
						<div class="txt_pad4 div_margin13 div_margin11" style="line-height:18px;">
							- 「공사ㆍ용역․기타업종」항목에서 업체에서 보유하고 있는 업종(등록 또는 신고)을 확인하여 누락된 경우에는 변경 신청
							<br /><br />
							☞ 업종명 찾는 방법
							<br />
							⊙ 업종명찾기 → 면허종류(면허명입력) → 확인 → 송신한 후 증빙서류를 방문 또는 우편송부 제출(조달청)
						</div> -->
						<div class="add_area area_2">
		                    <p class="s_tit">내용 및 절차 설명</p>
		                    <p>물품등록</p>
		                	<span><strong>▲ 공급물품</strong></span>
		                    <span>- 사업자등록증 "종목"과 관계없이 업체에서『자기정보확인관리/등록증출력』에서 입찰참가 희망 물품을 추가하여 입찰 참여</span>
		                    <div class="area_3">
		                        <p class="bullet">물품 찾는 절차</p>
		                        <span>⊙ 구분 : 물품분류, 정부물품분류 선택은 반드시 입찰공고서의 내용을 참고하여 선택하여 주시기 바람<br />⊙ 물품분류명 : 물품명을 입력 → 찾기클릭 → 해당번호클릭→등록버튼클릭<br />⊙ 물품분류번호 : 물품번호 입력 → 찾기클릭 → 해당번호클릭→등록버튼클릭<br />＊입찰 공고서에 분류번호 122300으로 공고가 되었을 경우는 분류번호 입력 찾기하여 검색</span>
		                    </div><br />
		                	<span><strong>▲ 제조물품</strong></span>
		                    <span>- 등록대상 : 공장(공장등록증, 건축물관리대장, 중기청의 직접생산증명서, 생산(제조)인가ㆍ허가ㆍ등록증)이 있는 업체만 등록 할 수 있음</span>
		                    <div class="area_3">
		                        <p class="bullet">물품 찾는 절차</p>
		                        <span>⊙ 구분 : 물품분류, 정부물품분류 선택은 반드시 입찰공고서의 내용을 참고하여 선택하여 주시기 바람<br />⊙ 물품분류명 : 찾기 → 물품명을 입력 → 찾기선택 → 조회품목등록<br />1. 동일 품목을 제조, 공급에 이중적으로 등록할 수 없으므로 이 경우에는 제조물품에만 등록하시기 바람(공급물품＜제조물품)<br />2. 물품명이 검색되지 않는 경우는 물품관리과에 목록화 요청하여 부여 받음</span>
		                        <p class="bullet">변경사항 정정</p>
		                    </div>
		                	<span><strong>▲ 자기정보확인관리/등록증출력</strong></span>
		                    <span>- 조달청에 별도 승인절차 없이 업체가 직정 자기정보를 수정․관리하는 항목<br />＊공급물품, 전화ㆍ팩스번호, 이메일, 홈페이지주소</span><br />
		                    
		                	<span><strong>▲  입찰참가자격변경신청</strong></span>
		                    <span>- G2B시스템에 접속하여 변경 내용을 입력하고 전송 후 시행문과 증빙 서류를 조달청에 방문 또는 우편 송부하여 변경 승인 받아야 되는 항목<br />＊상호, 주소, 대표자, 공장주소, 제조물품, 용역업종, 입찰대리인 등</span>
		                    <div class="area_3">
		                        <p class="bullet">용역업종</p>
		                        <span>- 「공사ㆍ용역․기타업종」항목에서 업체에서 보유하고 있는 업종(등록 또는 신고)을 확인하여 누락된 경우에는 변경 신청</span>
		                        <p class="bullet">업종명 찾는 방법</p>
		                        <span>⊙ 업종명찾기 → 면허종류(면허명입력) → 확인 → 송신한 후 증빙서류를 방문 또는 우편송부 제출(조달청)</span>
		                    </div>
		                </div>

						<!-- <div class="content_ico_div5">
							업체등록사항 변경 절차
						</div>
						<div class="txt_pad4 div_margin13 div_margin11" style="line-height:18px;">
							☞ 국가종합전자조달(www.g2b.go.kr)홈페이지 접속 ⇒ 로그인(좌측) ⇒ 나의 나라장터(좌측)
							<br />
							&nbsp;&nbsp;&nbsp;&nbsp;→ 자기정보확인관리/등록증출력
							<br />
							&nbsp;&nbsp;&nbsp;&nbsp;→ 입찰참가자격변경신청서/제조물품갱신등록신청
						</div> -->
						<div class="add_area area_2">
		                    <p class="s_tit">업체등록사항 변경 절차 </p>
		                 	<span><strong>국가종합전자조달(www.g2b.go.kr)홈페이지 접속 ⇒ 로그인(좌측) ⇒ 나의 나라장터(좌측)</strong></span>
		                    <span>→ 자기정보확인관리/등록증출력<br />→ 입찰참가자격변경신청서/제조물품갱신등록신청</span>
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