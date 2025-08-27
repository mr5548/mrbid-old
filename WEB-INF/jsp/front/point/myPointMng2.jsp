<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ include file="/WEB-INF/jsp/common/layout/includeCommon.jsp" %>
<%--
/**
 * 입찰교육센터
 * @since 2023.06.08
 * @version 1.0
 * @see
 * <pre>
 *  == 개정이력(Modification Information) ==
 *   수정일      		수정자           수정내용
 *  -------    		--------    ---------------------------
 * </pre>
 */
--%>
<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head>
	<jsp:include page="/WEB-INF/jsp/common/layout/includeFrontHead.jsp" />
</head>
<body>

<div class="">

	<!--[Top]-->
	<jsp:include page="/WEB-INF/jsp/common/layout/includeFrontTopNew.jsp" />
	<!--[Top End]-->

	<!--[Content 2021.09.17]-->
	<div id="content" class="Middle print_target">
    
    	<div class="sub_visual">
        	<div>
                <p class="tit">입찰교육센터</p>
        	</div>
            <p class="left_bg"></p>
        	<p class="right_bg"></p>
        </div> <!-- //sub_visual -->

		<div class="navi">
        	<div class="navi_box">
            	<p>Home&nbsp;&nbsp;>&nbsp;&nbsp;입찰교육센터&nbsp;&nbsp;>&nbsp;&nbsp;교육안내</p>
            </div>
		</div> <!-- //navi -->

		<div class="content_box_2">
		    <!-- left_menu -->
		    <jsp:include page="/WEB-INF/jsp/common/layout/includePointLnb2.jsp">
		    <jsp:param name="tabType" value="pointMng" />
		    </jsp:include>
        	<!-- //left_menu -->
            
            <div class="cont_point_01">
                <div class="check_box_2">
                    <div class="check_cont">
                    	<c:choose>
			         		<c:when test="${param.subLnb eq '2'}">
			         			<span>공고문의 이해</span>
			         		</c:when>
			         		<c:when test="${param.subLnb eq '3'}">
			         			<span>공동도급의 이해</span>
			         		</c:when>
			         		<c:when test="${param.subLnb eq '4'}">
			         			<span>기타</span>
			         		</c:when>
			         		<c:otherwise>
			         			<span>전자입찰 프로세스</span>
			         		</c:otherwise>
		         		</c:choose>
                    </div>
                </div> <!-- //check_box -->
                
                <div class="table_box">
					<table width="100%" class="table010 tb_10">
				         <caption>목록</caption>
				         <colgroup>
				             <col width="30%"/>
				             <col width="50%"/>
				             <col width="10%"/>
				         </colgroup>
				
				         <thead>
				             <tr>
				                 <th scope="col" class="bod_l">제목</th>
				                 <th scope="col">주요내용</th>
				                 <th scope="col">교육영상</th>
				             </tr>
				         </thead>
				         <tbody>
				         	<c:choose>
				         		<c:when test="${param.subLnb eq '2'}">
				         			<tr>
										<td style="text-align:left">5강. 공고문 이해 및 입찰용어정리 </td>
										<td style="text-align:left"></td>
										<td>재생</td>
									</tr>
									<tr>
										<td style="text-align:left">6강. 입찰의 종류</td>
										<td style="text-align:left">수의계약, 최저가 낙찰제등</td>
										<td>재생</td>
									</tr>
									<tr>
										<td style="text-align:left">7강. 경영상태 확인서 보는 방법</td>
										<td style="text-align:left"></td>
										<td>재생</td>
									</tr>
				         		</c:when>
				         		<c:when test="${param.subLnb eq '3'}">
				         			<tr>
										<td style="text-align:left">8강. 공동도급 정의와 종류</td>
										<td style="text-align:left"></td>
										<td>재생</td>
									</tr>
									<tr>
										<td style="text-align:left">9강. 지역의무 공동도급</td>
										<td style="text-align:left">정의와 예시</td>
										<td>재생</td>
									</tr>
									<tr>
										<td style="text-align:left">10강. 발주처별 협정하는 방법</td>
										<td style="text-align:left"></td>
										<td>재생</td>
									</tr>
				         		</c:when>
				         		<c:when test="${param.subLnb eq '4'}">
				         			<tr>
										<td style="text-align:left">11강. 자주하는 질문1</td>
										<td style="text-align:left">지자체 적격 접근성 점수, 계약과정</td>
										<td>재생</td>
									</tr>
									<tr>
										<td style="text-align:left">12강. 자주하는 질문2</td>
										<td style="text-align:left">시설물유지관리업의 업종전환, 단가공고</td>
										<td>재생</td>
									</tr>
				         		</c:when>
				         		<c:otherwise>
					         		<tr>
										<td style="text-align:left">1강. 입찰의 정의와 이해</td>
										<td style="text-align:left">입찰이란, 공사 면허소개, 면허별 협회 및 발주처</td>
										<td><a href="javascript:fnView('1')">재생</a></td>
									</tr>
									<tr>
										<td style="text-align:left">2강. 전자입찰의 진행절차</td>
										<td style="text-align:left">입찰순서</td>
										<td>재생</td>
									</tr>
									<tr>
										<td style="text-align:left">3강. 입찰준비</td>
										<td style="text-align:left">공인인증서 발급방법, 보안토큰 신청, 지문등록방법, 입찰대리인등록</td>
										<td>재생</td>
									</tr>
									<tr>
										<td style="text-align:left">4강. 나라장터 이용방법 및 입찰 시 주의사항</td>
										<td style="text-align:left">경영상태확인발급, 나의 나라장터 조회</td>
										<td>재생</td>
									</tr>
				         		</c:otherwise>
				         	</c:choose>
				         </tbody>
				
				     </table>
				</div>
				<div id="videoPlay" style="display:none">
				<video width="100%" height="100%" controls autoplay>
			  		<source id="videoIdx" src="http://www.mrbid1.co.kr/resources/front/video/1.mp4" type="video/mp4"/>
			  	</video>
				</div>
            </div> <!-- //cont_point_01 -->

		</div>
		</div>
		<!--[Content End]-->

	<!--[Copyright]-->
	<jsp:include page="/WEB-INF/jsp/common/layout/includeFrontFooterNew.jsp" />
	<!--[Copyright end]-->

</div>

<!-- Script Defined -->
<jsp:include page="/WEB-INF/jsp/common/layout/includeScript.jsp" />

<script type="text/javascript">
$(document).ready(function() {
	$('#videoPlay').hide();
});

function fnView(seq){
	$('#videoPlay').show();
	
}
</script>

</body>
</html>