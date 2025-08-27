<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ include file="/WEB-INF/jsp/common/layout/includeCommon.jsp" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head>
	<jsp:include page="/WEB-INF/jsp/common/layout/includeAdminHead.jsp" />
	<link rel="stylesheet" href="/resources/admin/css/Popup_ad.css" type="text/css" />
</head>

<body>

<div class="ad_common_popup">

	<div class="ad_common_popupcont">

		<!--[내용]-->
		<div class="ad_popcont_div">

			<div class="ad_popcont_scro">

				<div>
					<table width="100%" class="table03">
						<caption>
							목록
						</caption>

						<colgroup>
							<col style="width:20%;"/>
							<col style="width:20%"/>
							<col style="width:auto;"/>
							<col style="width:10%;"/>
						</colgroup>


						<thead>
							<tr>
								<th scope="col">코드</th>
								<th scope="col">그룹</th>
								<th scope="col">그룹설명</th>
								<th scope="col">회원수</th>
							</tr>
						</thead>

						<tbody>
							<c:forEach var="menuAuthGroup" items="${menuAuthGroupList }" varStatus="menuAuthGroupStatus" >
								<tr>
									<td><a href="/admin/system/menu/group/detail.do?menuAuthGrpSeq=${menuAuthGroup.menuAuthGrpSeq }">${menuAuthGroup.menuAuthGrpSeq }</a></td>
									<td>${menuAuthGroup.menuAuthGrpNm }</td>
									<td>${menuAuthGroup.menuAuthGrpDesc }</td>
									<td>${menuAuthGroup.memberCount }</td>
								</tr>
							</c:forEach>
						</tbody>

					</table>
				</div>

			</div>

		</div>
		<!--[내용 end]-->

		<!--[팝업 닫기 버튼]-->
		<div class="ad_popup_close">
			<a href="/admin/system/menu/group/form.do" class="btn31 btnBase31"><span>신규</span></a>
			<a href="#" class="btn31 btnBase31 btn_close_popup"><span>닫기</span></a>
		</div>
		<!--[팝업 닫기 버튼 end]-->

	</div>

</div>

<!-- Script Defined -->
<jsp:include page="/WEB-INF/jsp/common/layout/includeScript.jsp" />

<script type="text/javascript">
$(document).ready(function() {
	
	// 삭제 버튼 바인딩
	$('.btn_delete_menuAuth').bind('click', function(e) {
		e.preventDefault();
		
		var menuAuthCd = $(this).parents('tr').find('.menuAuthCd').val();
		
		ASM.ajax.post('/admin/system/menu/auth/delete.json', {
			data : {
				menuAuthCd : menuAuthCd
			},
			before : function() {
				return confirm('삭제 하시겠습니까?')	;
			},
			success : function(data, process) {
				ASM.send('/admin/system/menu/auth.do');
			}
		});
	});
	
	// 닫기 버튼 바인딩
	$('.btn_close_popup').bind('click', function(e) {
		e.preventDefault();
		
		self.close();
	});
});
</script>
</body>
</html>
