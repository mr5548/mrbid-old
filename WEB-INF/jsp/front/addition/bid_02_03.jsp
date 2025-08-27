<%
 /**
  * @File Name : code.jsp
  * @Description : 부가서비스_업체별 나라장터 코드번호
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
            	<p>Home&nbsp;&nbsp;>&nbsp;&nbsp;부가서비스&nbsp;&nbsp;>&nbsp;&nbsp;전자입찰관리지침</p>
            </div>

		</div> <!-- //navi -->
		
		<div class="content_box add_cont">
            <!--[Tab]-->
            <div class="tabs03 new_tab tab_08 div_margin11">
                <ul>
                    <li><a href="/front/addition/bid_01_01.do"><span>국방부</span></a></li><li class="current"><a class="m_left" href="/front/addition/bid_02_01.do"><span>나라장터</span></a></li><li><a class="m_left" href="/front/addition/bid_03_01.do"><span>수력원자력</span></a></li><li><a class="m_left" href="/front/addition/bid_04_01.do"><span>토지주택공사</span></a></li><li><a class="m_left" href="/front/addition/bid_05_01.do"><span>한국도로공사</span></a></li><li><a class="m_left" href="/front/addition/bid_06_01.do"><span>한국전력공사</span></a></li>
                </ul>
            </div>
            
            <ul class="tab_s tab_s01">
                <li class="first"><a href="/front/addition/bid_02_01.do">이용자등록</a></li> <li><a href="/front/addition/bid_02_02.do">입찰방법</a></li> <li class="last"><a class="on" href="/front/addition/bid_02_03.do">공동수급협정</a></li>
            </ul>
            
            <div class="clear"></div>
            <!--[Tab end]-->
            
            <div class="add_box">
               	<div class="add_area area_2">
                    <p class="s_tit">공동수급협정</p>
                    <img class="b_n" src="${resourcePrefix}/images/07service/img077.gif" alt="" />
                    <p>공동수급협정서 작성 및 공개</p>
                    <span>1. <img class="c_img" src="${resourcePrefix}/images/07service/img087.gif" alt="" /> 버튼을 클릭하여 구성업체수 만큼 행추가 (<img class="c_img" src="${resourcePrefix}/images/07service/img088.gif" alt="" /> : 행삭제 버튼)</span>
                    <span>2. 업종 검색( <img class="c_img" src="${resourcePrefix}/images/07service/img089.gif" alt="" /> )하여 입력</span>
                    <span>3. 상호명 검색( <img class="c_img" src="${resourcePrefix}/images/07service/img089.gif" alt="" /> )하여 구성업체 입력</span>
                    <span>4. 업체별 지분율 입력(지분율합은 100%) - 소숫점 2자리까지 입력가능</span>
                    <span>5. 경영상태평가방식(재무비율ㆍ신용평가등급ㆍ종합평가방법) 선택</span>
                    <span>6. 협정방식(공동ㆍ분담ㆍ주계약자관리방식) 선택</span>
                    <span>7. 공동수급협정서 저장 후 공개</span>
                    <img class="b_n" src="${resourcePrefix}/images/07service/img078.gif" alt="" />
                    <ul>
                    	<li><strong>"나의구성사"</strong> : 최근 1년동안 협정 맺은 업체로 구성사 조회됨</li>
                    	<li><span class="under">협정내용이 잘못 입력된 경우에는 대표업체가 내용수정 후 다시 공개해야 함 (재공개하면 구성업체 모두 다시 승인해야함)</span> → 협정내용수정은 대표업체가 입찰정보⇒입찰정보검색⇒해당 공고의 협정 버튼을 클릭하여 수정 가능</li>
                    	<li class="under">공동으로만 협정을 맺는 경우에는 모든 공종에 대표사가 포함되어있어야 함</li>
                    	<li>공동수급협정 내용 확인 후 공개</li>
                    </ul>
                </div>
                
               	<div class="add_area area_2">
                    <p class="s_tit">공동수급협정서 승인 (구성업체)</p>
                    <img class="b_n" src="${resourcePrefix}/images/07service/img079.gif" alt="" />
                    <ul>
                    	<li>경로 : 업체 로그인⇒공사⇒투찰관리⇒공동수급협정서</li>
                    	<li class="under">대표업체에서 협정서 작성/공개한 경우 목록이 보여짐</li>
                    </ul><br />
                    <table width="100%" class="table08 tb_08">
                        <colgroup>
                            <col width="" />
                            <col width="" />
                            <col width="" />
                        </colgroup>
                        <thead>
                            <tr>
                                <th>상태</th>
                                <th>대표사</th>
                                <th>구성사</th>
                            </tr>
                        </thead>
                        <tbody>
                            <tr>
                                <th>작성</th>
                                <td>미공개(N)</td>
                                <td>미공개(N)</td>
                            </tr>
                            <tr>
                                <th>공개</th>
                                <td>대표사승인(P)</td>
                                <td>구성사미승인(R)</td>
                            </tr>
                            <tr>
                                <th>구성승인</th>
                                <td>대표사승인(P)</td>
                                <td>구성사미승인(P)</td>
                            </tr>
                            <tr>
                                <th>최종제출</th>
                                <td>최종승인(Y)</td>
                                <td>최종승인(Y)</td>
                            </tr>
                        </tbody>
                    </table>
                    <ul>
                    	<li>해당 공고번호 클릭하면 공동수급협정서 승인 및 조회 화면으로 이동</li>
                    	<li><span class="under">협정내용이 잘못 입력된 경우에는 대표업체가 내용수정 후 다시 공개해야 함 (재공개하면 구성업체 모두 다시 승인해야함)</span> → 협정내용수정은 대표업체가 입찰정보⇒입찰정보검색⇒해당 공고의 협정 버튼을 클릭하여 수정 가능</li>
                    	<li>협정 내역 확인</li>
                    	<li><strong>구성업체에서는 협정내역 수정 불가(대표사만 수정 가능)</strong></li>
                    	<li>해당 업체에서 경영상태 평가시 적용할 <strong>경영상태평가구분 선택</strong> → 행안부기준의 적격심사대상 건</li>
                    	<li>협정내역 확인 후 승인</li>
                    </ul>
                    
                    <p>공동수급협정서 승인 후 화면 (구성업체)</p>
                    <img class="b_n" src="${resourcePrefix}/images/07service/img080.gif" alt="" />
                    <ul>
                    	<li>구성업체의 승인 사항 확인 가능</li>
                    </ul>
                    
                    <p>공동수급협정서 최종제출된 상태의 협정서 승인 및 조회 화면 (구성업체)</p>
                    <img class="b_n" src="${resourcePrefix}/images/07service/img081.gif" alt="" />
                    <ul>
                    	<li><strong>대표사 최종승인일자</strong> 및 <strong>최종승인처리 상태</strong> 확인 가능</li>
                    </ul>
               </div>

               	<div class="add_area area_2">
                    <p class="s_tit">공동수급협정서 최종제출 (대표업체)</p>
                    <img class="b_n" src="${resourcePrefix}/images/07service/img082.gif" alt="" />
                    <ul>
                    	<li>경로 : 업체 로그인⇒공사⇒투찰관리⇒공동수급협정서</li>
                    	<li>해당 <strong>공고번호</strong> 클릭하면 <strong>공동수급협정서 승인 및 조회</strong> 화면으로 이동</li>
                    </ul>
                    
                    <p>구성업체 미승인이 있는 경우 화면</p>
                    <img class="b_n" src="${resourcePrefix}/images/07service/img083.gif" alt="" />
                    <ul>
                    	<li><span class="under">협정내용이 잘못 입력된 경우에는 대표업체가 내용수정 후 다시 공개해야 함 (재공개하면 구성업체 모두 다시 승인해야함)</span><span>→ 협정내용수정은 대표업체가 입찰정보⇒입찰정보검색⇒해당 공고의 협정 버튼을 클릭하여 수정 가능<br />→ 하단의 "수정" 버튼을 통해 수정 가능</span></li>
                    </ul>
                    
                    <p>구성업체 미승인이 없는(모두 승인된) 경우 화면</p>
                    <img class="b_n" src="${resourcePrefix}/images/07service/img084.gif" alt="" />
                    <ul>
                    	<li class="under">공동으로만 협정을 맺은 경우에는 모든 공종에 대표사가 포함되어있어야 함</li>
                    	<li><strong>각 업종의 지분율 및 전체지분율 확인</strong> 필요<br /><span class="under">→ 공종별 전체 지분율을 입력하지 않은 공고의 경우 전체지분율이 0 임</span><br /><span class="under">→ 공종별 전체 지분율이 입력된 지역의무 공고의 경우 투찰제한이 될 수도 있음</span></li>
                    	<li>협정내역 확인 후 <strong>최종제출</strong></li>
                    	<li>최종제출 후 협정내역 변경불가 → <span class="under">변경하려면 승인취소 후 협정내역 수정 가능</span></li>
                    	<li><strong>보낸문서함에서 확인 요망</strong></li>
                    	<li><strong>협정서 송수신상세이력조회</strong></li>
                    </ul>
               </div>

               	<div class="add_area area_2">
                    <p class="s_tit">공동수급협정서 승인취소 (대표업체)</p>
                    <img class="b_n" src="${resourcePrefix}/images/07service/img085.gif" alt="" />
                    <ul>
                    	<li>경로 : 업체 로그인⇒공사⇒투찰관리⇒공동수급협정서</li>
                    	<li>해당 <strong>공고번호</strong> 클릭하면 <strong>공동수급협정서 승인 및 조회</strong> 화면으로 이동</li>
                    	<li>최종제출이 완료된 경우 "투찰" 버튼을 이용해서도 투찰 가능</li>
                    	<li><strong>협정서 승인내역</strong> 확인</li>
                    	<li><span class="under">협정내용이 잘못 입력된 경우에는 대표업체가 승인취소 후 내용 수정하여 다시 공개해야 함 (재공개하면 구성업체 모두 다시 승인해야함)</span> → 협정내용수정은 대표업체가 입찰정보⇒입찰정보검색⇒해당 공고의 협정 버튼을 클릭하여 수정 가능</li>
                    	<li><strong>최종제출된 협정서에 대해 대표사에서 승인취소 가능</strong> → <span class="under">단, 협정서마감일시가 지났거나, 입찰서전송한 경우에는 불가</span></li>
                    	<li>승인취소 완료 메시지 → <strong>최종승인 전 상태로 되돌아감</strong></li>
                    </ul>
               </div>

            </div>
			
		</div> <!-- //content_box -->
	
	</div><!-- content -->
	
	</div><!-- wrap -->
	
	<!--[Copyright]-->
	<jsp:include page="/WEB-INF/jsp/common/layout/includeFrontFooterNew.jsp" />			
	<!--[Copyright end]-->

</div><!-- index -->

</body>
</html>