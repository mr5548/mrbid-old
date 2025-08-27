<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ include file="/WEB-INF/jsp/common/layout/includeCommon.jsp" %>

<!--[Local Map]-->
<div class="localmap_box">
	<c:choose>
		<c:when test="${!empty dispLnb && dispLnb eq 'N' }">
			<span class="fl"><a href="#" class="btn_toggle_lnb"><img src="${resourcePrefix}/images/common/an_btn_leftopen.gif" alt="메뉴펼치기" /></a></span><!--[닫혔을때]-->
		</c:when>
		<c:otherwise>
			<span class="fl"><a href="#" class="btn_toggle_lnb"><img src="${resourcePrefix}/images/common/an_btn_leftclose.gif" alt="메뉴닫기" /></a></span><!--[펼쳤을때]-->
		</c:otherwise>
	</c:choose>
	<div class="localmap"><mr:navigation navi="${menuNavi }" type="admin" /></div>
	<div class="clear"></div>

</div>
<!--[Local Map End]-->

<script type="text/javascript">
$(document).ready(function() {
	
	// LNB 토글 버튼 바인딩
	$('.btn_toggle_lnb').bind('click', function(e) {
		e.preventDefault();
		
		var closeImage = 'an_btn_leftclose.gif';
		var openImage = 'an_btn_leftopen.gif';
		
		var display = $('.lay_td02').toggle().css('display');
		var src = $(this).find('img').prop('src');
		
		if (display == 'none') {
			
			ASM.setCookie('dispLnb', 'N', 30, '/');
			
			$(this).find('img').attr({
				src : src.replace(closeImage, openImage),
				alt : '메뉴펼치기'
			});
		} else {
			
			ASM.setCookie('dispLnb', 'Y', 30, '/');
			
			$(this).find('img').attr({
				src : src.replace(openImage, closeImage),
				alt : '메뉴닫기'
			});
		}
	});
	
});
</script> 