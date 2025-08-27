<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ include file="/WEB-INF/jsp/common/layout/includeCommon.jsp" %>
<c:set var="serverIp" value="${pageContext.request.serverName}:${pageContext.request.serverPort}"/>
<c:set var="viewMenuSeq" value="1"/> 
<c:if test="${'192.168.0.87:81' eq serverIp or 'www.bidcontrol.co.kr:80' eq serverIp}">
<c:set var="viewMenuSeq" value="4"/> 
</c:if>
<style>
.new {color:red; }
.blink {
      -webkit-animation: blink 1.0s linear infinite;
        }
@keyframes blink {
       /*0% 부터 100% 까지*/ 
        /*0% { color:#FF0000;}
        100% {color:#FFE400; }
        from부터 to 까지         
        from {color:#00a0e9;}
        to {color:#000;} 
        
         
        from {top:0px;}
        to {top:10px;}*/
        }
</style>
	<div class="Header header_box">

		<div class="top_link util_box">
			<p class="left_bg"></p>
			
			<div class="util">
            	<div class="link_left"><!-- <a href="#">VIP 낙찰사정율 분포조회</a> --></div>
                <div class="link_right">
                	<ul>
                    	<li><a href="/"><img src="${resourcePrefix}/images/common/icon_home.gif" alt="홈" /></a></li>
                    	<c:choose>
							<c:when test="${isFrontLogin }">
								<li><a href="/logout.do"><img class="icon" src="${resourcePrefix}/images/common/icon_logout.gif" alt="로그아웃" /> 로그아웃</a></li>
							</c:when>
							<c:otherwise>
								<li><a href="/login.do"><img class="icon" src="${resourcePrefix}/images/common/icon_login.gif" alt="로그인" /> 로그인</a></li>
							</c:otherwise>
						</c:choose>
                    	<li><a href="#" class="btn_bookmark"><img src="${resourcePrefix}/images/common/icon_bookmark.gif" alt="즐겨찾기" /> 즐겨찾기</a></li>
                    	<li class="last"><a href="http://ezh.kr/mr5548/" target="_blank"><img src="${resourcePrefix}/images/common/icon_pc.gif" alt="PC원격접속" /> PC원격접속</a></li>
                    </ul>
                </div>
            </div> <!-- //util -->
            
            </div> <!-- //top_link util_box -->
			
			<%-- <div class="left"></div>
			<div class="logo_n">
				<a href="/"><img src="${resourcePrefix}/images/common/mr_logo.gif" alt="(주)미래입찰연구소" /></a>
			</div>

			<div class="top_link_div">
				<div class="vip"><a href="#" class="vip_check"><img src="${resourcePrefix}/images/vip/btn_vip.png" alt="vip" /></a></div>
				<div class="top_linkbox_n"><a href="/"><img src="${resourcePrefix}/images/common/mr_btn_top01.gif" alt="홈" /></a></div>
				<c:choose>
					<c:when test="${isFrontLogin }">
						<div class="top_linkbox_n"><a href="/logout.do"><img src="${resourcePrefix}/images/common/mr_btn_top02_1.gif" alt="로그아웃" /></a></div>
					</c:when>
					<c:otherwise>
						<div class="top_linkbox_n"><a href="/login.do"><img src="${resourcePrefix}/images/common/mr_btn_top02.gif" alt="로그인" /></a></div>
						<div class="top_linkbox_n"><a href="/join/intro.do"><img src="${resourcePrefix}/images/common/mr_btn_top03.gif" alt="회원가입" /></a></div>
					</c:otherwise>
				</c:choose>
				
				<div class="top_linkbox_n"><a href="#" class="btn_bookmark" ><img src="${resourcePrefix}/images/common/mr_btn_top04.gif" alt="즐겨찾기" /></a></div>
				<div class="top_linkbox_n"><a href="http://ezh.kr/mr5548/" target="_blank"><img src="${resourcePrefix}/images/common/mr_btn_top05.gif" alt="PC 원격접속" /></a></div>
			</div>

			<div class="right clear"></div> 
		</div>
		--%>
		<div class="top_menu top_box">
			<div class="top_menu_div top_area">
			
				<div style="padding-top:5px"><a href="/"><img src="${resourcePrefix}/images/common/logo_main.png" width="70" alt="(주)미래입찰연구소"></a></div>

				<!--[Top Navi]-->
				<c:set var="topCss1" value=""/>
				<c:set var="topCss2" value=""/>
				<c:if test="${!(pageContext.request.requestURI eq '/WEB-INF/jsp/front/main/frontMain.jsp')}">
				<c:set var="topCss1" value="sub_gnb_box"/>
				<c:set var="topCss2" value="sub_gnb_area"/>
				</c:if>
				<div class="navi_div gnb_box ${topCss1}">
				  <ul id="navi" class="gnb_area ${topCss2}">
					<c:if test="${!empty gnbList }">
						<c:forEach var="gnb" items="${gnbList }" varStatus="gnbStatus" >
						    <c:set var="subcss" value=""/>
						    <c:choose>
						    	<c:when test="${gnb.menuSeq eq '9'}"><c:set var="subcss" value="sub_01"/></c:when>
						    	<c:when test="${gnb.menuSeq eq '13'}"><c:set var="subcss" value="sub_02"/></c:when>
						    	<c:when test="${gnb.menuSeq eq '19'}"><c:set var="subcss" value="sub_03"/></c:when>
						    </c:choose>
							<c:if test="${gnb.serverSeq eq 0 or gnb.serverSeq eq viewMenuSeq}">
							<li>
								<a href="${gnb.url }">${gnb.name }</a>
								<c:if test="${!empty gnb.childs }">
									<div class="navi-column sub_menu ${subcss}" id="menu_control_1" style="display:none;">
										<c:set var="childs" value="0"/>
		                            	<c:forEach var="gnb2depth" items="${gnb.childs }" varStatus="gnb2depthStatus">
				                            <c:if test="${gnb2depth.serverSeq eq 0 or gnb2depth.serverSeq eq viewMenuSeq}">
				                            <c:set var="childs" value="${childs+1}"/>
				                            </c:if>
				                        </c:forEach>
										<c:forEach var="gnb2depth" items="${gnb.childs }" varStatus="gnb2depthStatus">
											<c:if test="${gnb2depth.serverSeq eq 0 or gnb2depth.serverSeq eq viewMenuSeq}">
											<span><a href="${gnb2depth.url }">${gnb2depth.name }</a></span>
											<c:if test="${gnb2depth.menuSeq eq '18' or gnb2depth.menuSeq eq '87' or gnb2depth.menuSeq eq '88'}"><span>l</span></c:if>
											<c:if test="${childs > gnb2depthStatus.count }"><span>l</span></c:if>
											</c:if>
										</c:forEach>
									</div>
								</c:if>
							</li>
							</c:if>
						</c:forEach>
					</c:if>
					<%--
						<li>
							<a href="#"><img src="${resourcePrefix}/images/common/mr_navi_04.png" alt="나의입찰실" onMouseOut="hide();" onmouseover="javascript:show('1');"></a>
							<div class="navi-column" id="menu_control_1" style="display:none" onMouseOut="hide();" onmouseover="show('1');">
								<span class="sub_mem01"><a href="#">투찰실</a></span>
								<span>l</span>
								<span><a href="#">내입찰결과</a></span>
							</div>
						</li>
				 --%>
				 <%-- <c:if test="${stockInfo.coupon eq '1'}">
				        <li><a  href="/myPointMng.do">포인트</a></li>
				        <li style="margin-right:30px;" ><a  href="/myPointMng.do"><span class="new  blink">주식룰렛</span></a></li>
				 </c:if>
				 <c:if test="${stockInfo.coupon ne '1'}">
					    <li style="margin-right:50px;"><a  href="/myPointMng.do">포인트</a></li>
				 </c:if> --%>
				 		<c:if test="${isFrontLogin }">
				 		<!-- <li style=""><img class="gnb_point" src="/resources/front/images/common/icon_open.gif" /><a  href="/myPointMng.do">테스트메뉴</a></li> -->
				        <li><img class="gnb_point" src="/resources/front/images/common/icon_open.gif" /><a  href="/myPointMng.do">포인트</a></li>
				        <c:if test="${adminStaff.idx eq 199}">
				        <li><a  href="/myPointMng2.do">입찰교육센터</a></li>
				        </c:if>
				        </c:if>
					</ul>

				</div>
				<!--[Top Navi End]-->
				<c:if test="${!(pageContext.request.requestURI eq '/WEB-INF/jsp/front/main/frontMain.jsp')}">
				<!-- //2021추가_회원정보 -->
				<c:if test="${isFrontLogin }">
                <div class="sub_member_box">
                    <div class="sub_member_area">
                        <c:set var="userStr" value="${frontUser.mpCName }"/> 
			            <div class="tit_box"><span title="${userStr}" class="member">${fn:substring(userStr,0,8)}<c:if test="${fn:length(userStr)>8}">..</c:if></span> 님 환영합니다.</div>
                        
                        <div class="bullet">
                            <c:set var="colorCss" value="color_4"/>
                            <c:if test="${userPointInfo.tmi_point>userPointInfo.tmi_prePoint}">
	                        	<c:set var="colorCss" value="color_3"/>
	                        </c:if>
	                        <c:choose>
	                        	<c:when test="${userPointInfo.tmi_point < 0}">
	                        		<span class="${colorCss}"><strong>P>0</strong>
	                        	</c:when>
	                        	<c:otherwise>
	                        		<span class="${colorCss}"><strong>P><fmt:formatNumber value="${empty userPointInfo.tmi_point ? '0' : userPointInfo.tmi_point}" pattern="#,###" /></strong>
	                        	</c:otherwise>
	                        </c:choose>
                            
	                        <c:choose>
	                        	<c:when test="${userPointInfo.tmi_point < 0}">
	                        	(0P / 0%)</span>
	                        	</c:when>
	                        	<c:when test="${userPointInfo.tmi_prePoint>0}">
	                        	(<fmt:formatNumber value="${userPointInfo.tmi_point-userPointInfo.tmi_prePoint}" pattern="#,###" />P/<fmt:formatNumber value="${(userPointInfo.tmi_point-userPointInfo.tmi_prePoint)/(userPointInfo.tmi_point+userPointInfo.tmi_prePoint) * 100}" pattern="#.##"/>%)</span>
	                        	</c:when>
	                        	<c:otherwise>
	                        	(0P / 0%)</span>
	                        	</c:otherwise>
	                        </c:choose>
                        </div>
                                                
                    </div> <!-- //sub_member_area -->
                </div>
                </c:if>
                <!-- //sub_member_box -->
                </c:if>

			</div> <!-- //top_menu_div top_area -->
		</div> <!-- //top_menu top_box -->

	</div> <!-- //Header header_box -->
	
<script type="text/javascript">
$(document).ready(function() {
	
	// 마우스 오버시 이벤트
	$('#navi li').mouseenter(function() {
		$(this).find('.navi-column').show();
	});
	
	// 마우스 리브시 이벤트
	$('#navi li').mouseleave(function () {
		$(this).find('.navi-column').hide();
	});
	
	// 서브 메뉴 위치 조정
	$('.navi-column').each(function() {
		
		var $parent = $(this).prev();
		var left = $parent.position().left;
		
		// 첫번째 서브 메뉴에 margin값 설정
		/* $(this).find('span:first').css({
			'margin-left' : left
		}); */

		// 만약 영역이 20px 보다 커지면 margin값 초기화
		if ($(this).height() > 20) {
			$(this).find('span:first').css({
				'margin-left' : 0
			});
		}
	});
	
	// 즐겨찾기 버튼 바인딩
	$('.btn_bookmark').bind('click', function(e) {
		e.preventDefault();
		
		ASM.bookmark(ASM.getProtocolDomainPort(), '▩ 미래입찰연구소 ▩');
	});
	
	// 마우스 리브시 이벤트
	$('.vip_check').bind('click', function(e) {
		e.preventDefault();
		// ajax 전송
		ASM.ajax.post('/vip/check.json', {
			enableMessage : false,
			data : {
				mpNum : '${frontUser.mpNum}'
			},
			success : function(data, processResult) {
				location.href="/vip/vipMain.do?searchEx=N";
			},
			fail : function(data, processResult) {
				alert("VIP전용 유료서비스 입니다.");
				if("${pointInfo.tmi_point}">=3000){
					if(confirm("유료신청 하시겠습니까? 1일 포인트 1,000P 차감됩니다.")){
						vipPoint();
					}
				}
				
			}
		});
	});

});

//vip 유료 결제 처리
function vipPoint(){
	ASM.ajax.post('/point/vipInsert.json', {
		enableMessage : false,
		data : {
			lid : '${frontUser.mpId}',
			tpl_point_send1 : '1000'
		},
		success : function(data, processResult) {
			alert(processResult.message);
			location.href="/vip/vipMain.do?searchEx=N";
		},
		fail : function(data, processResult) {
			alert(processResult.message);
			return;
		}
	});
	
}
</script>