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
			
				<form name="authGroupForm" id="authGroupForm" method="post" action="/admin/system/menu/group/insert.do" >
					
					<input type="hidden" name="menuAuthGrpSeq" value="${menuAuthGroup.menuAuthGrpSeq}" />
					
					<div>
						<table width="100%" class="table03">
							<caption>
								목록
							</caption>
	
							<colgroup>
								<col style="width:20%"/>
								<col style="width:auto;"/>
								<col style="width:10%"/>
							</colgroup>
	
	
							<thead>
								<tr>
									<th scope="col">그룹</th>
									<th scope="col">그룹설명</th>
									<th scope="col">활성여부</th>
								</tr>
							</thead>
	
							<tbody>
								<tr>
									<td>
										<input type="text" name="menuAuthGrpNm" value="${menuAuthGroup.menuAuthGrpNm }" />
									</td>
									<td>
										<input type="text" name="menuAuthGrpDesc" value="${menuAuthGroup.menuAuthGrpDesc }" style="width:95%;" />
									</td>
									<td>
										<select name="atvYn">
											<option value="Y" <c:if test="${menuAuthGroup.atvYn eq 'Y' }">selected</c:if>>사용</option>
											<option value="N" <c:if test="${menuAuthGroup.atvYn eq 'N' }">selected</c:if>>미사용</option>
										</select>
									</td>
								</tr>
							</tbody>
	
						</table>
					</div>

				</form>

			</div>

		</div>
		<!--[내용 end]-->

		<!--[팝업 닫기 버튼]-->
		<div class="ad_popup_close">
		<c:choose>
			<c:when test="${!empty menuAuthGroup }">
				<a href="#" class="btn31 btnBase31 btn_save_auth_group"><span>수정</span></a>
			</c:when>
			<c:otherwise>
				<a href="#" class="btn31 btnBase31 btn_save_auth_group"><span>저장</span></a>
			</c:otherwise>
		</c:choose>
			<a href="#" class="btn31 btnBase31 btn_cancel"><span>취소</span></a>
			<a href="#" class="btn31 btnBase31 btn_close_popup"><span>닫기</span></a>
		</div>
		<!--[팝업 닫기 버튼 end]-->

	</div>

</div>

<!-- Script Defined -->
<jsp:include page="/WEB-INF/jsp/common/layout/includeScript.jsp" />

<script type="text/javascript">
$(document).ready(function() {
	
	// 저장 버튼 바인딩
	$('.btn_save_auth_group').bind('click', function(e) {
		e.preventDefault();
		
		var callUrl = '';
		var confirmMsg = '';
		
		if ($(this).find('span').text() == '수정') {
			callUrl = '/admin/system/menu/group/update.json';
			confirmMsg = '수정 하시겠습니까?';
		} else {
			callUrl = '/admin/system/menu/group/insert.json';
			confirmMsg = '저장 하시겠습니까?';
		}
		
		ASM.ajax.post(callUrl, {
			formSelector : '#authGroupForm',
			before : function() {
				return confirm(confirmMsg)	;
			},
			success : function(data, process) {
				ASM.send('/admin/system/menu/group/detail.do?menuAuthGrpSeq=' + data.menuAuthGrpSeq);
			}
		});
	});
	
	// 취소 버튼 바인딩
	$('.btn_cancel').bind('click', function(e) {
		e.preventDefault();
		
		history.back();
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
