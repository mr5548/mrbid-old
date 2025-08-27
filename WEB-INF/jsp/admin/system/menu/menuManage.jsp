<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ include file="/WEB-INF/jsp/common/layout/includeCommon.jsp" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head>
	<jsp:include page="/WEB-INF/jsp/common/layout/includeAdminHead.jsp" />
</head>

<body>
<table class="layout">

	<tr>
		<td class="lay_td01" valign="top" colspan="2">

			<!--[Top]-->
			<jsp:include page="/WEB-INF/jsp/common/layout/includeAdminTop.jsp" />
			<!--[Top End]-->

		</td>
	</tr>

	<tr>
		<td class="lay_td02" valign="top">
			<!--[Left]-->
			<jsp:include page="/WEB-INF/jsp/common/layout/includeAdminLnb.jsp" />
			<!--[Left End]-->
		</td>


		<td class="lay_td03" valign="top">
		
			<!--[body]-->
			<div class="body">
				
				<!--[Left]-->
				<jsp:include page="/WEB-INF/jsp/common/layout/includeAdminNavi.jsp" />
				<!--[Left End]-->

				<!--[Title]-->
				<div class="body_ico_title body_cont_title body_cont_line">${menuInfo.name }</div>
				<div class="body_cont_line2"></div>
				<!--[Title End]-->

				<!--[Content area]-->
				<div class="cont_box">

					<!--[Table content area]-->
					<div class="table_box">

						<div class="fr" style="margin-bottom:10px; padding-right:10px;">
							<a href="#" class="btn27 btnGray27 btn_refresh_menu_cache"><span>메뉴 캐시 재설정</span></a>
							<a href="#" class="btn27 btnGray27 btn_open_menu_auth"><span>권한 관리</span></a>
							<a href="#" class="btn27 btnGray27 btn_open_auth_group"><span>그룹 관리</span></a>
							<a href="#" class="btn27 btnGray27 btn_add_menu"><span>신규 메뉴</span></a>
						</div>
						<div class="clear"></div>

						<!--[content area]-->
						<div>
	
							<div class="fl" style="border:#CCC solid 1px; margin-right:3px; padding:10px; width:25%; min-height:600px;">
								<div id="jstree_menu"></div>
							</div>
	
							<div class="fl" style="border:#CCC solid 1px; padding:10px; width:70%; min-height:600px;">
								<div id="menu_detail_container"></div>
							</div>
							<div class="clear"></div>
	
						</div>
						<!--[content area end]-->

					</div>
					<!--[Table content area end]-->

				</div>
				<!--[Content area end]-->

			</div>
			<!--[body End]-->
		
		</td>
	</tr>


	<tr>
		<td class="lay_td04" valign="top" colspan="2">
			<!--[Footer]-->
			<jsp:include page="/WEB-INF/jsp/common/layout/includeAdminFooter.jsp" />
			<!--[Footer End]-->
		</td>
	</tr>

</table>

<!-- Script Defined -->
<jsp:include page="/WEB-INF/jsp/common/layout/includeScript.jsp" />

<script type="text/javascript">
$(document).ready(function() {
	
	// 메뉴 캐시 재설정 버튼 바인딩
	$('.btn_refresh_menu_cache').bind('click', function(e) {
		e.preventDefault();
		
		ASM.ajax.post('/admin/system/menu/cache/refresh.json', {
			before : function() {
				return confirm('재설정 하시겠습니까?');
			}
		});
	});
	
	// 메뉴 권한 관리 버튼 바인딩
	$('.btn_open_menu_auth').bind('click', function(e) {
		e.preventDefault();
		
		// 권한 관리 팝업 호출
		ASM.open('/admin/system/menu/auth.do', {
			width : 800,
			height : 460
		});
	});
	
	// 권한 그룹 관리 버튼 바인딩
	$('.btn_open_auth_group').bind('click', function(e) {
		e.preventDefault();

		// 권한 관리 팝업 호출
		ASM.open('/admin/system/menu/group.do', {
			width : 800,
			height : 460
		});
	});
	
	// 신규 메뉴 버튼 바인딩
	$('.btn_add_menu').bind('click', function(e) {
		e.preventDefault();
		
		var ref = $('#jstree_menu').jstree(true);
		var sel = ref.get_selected();

		var uppMenuSeq = '';
		var uppMenuNm = '';
		
		if(sel.length > 1) {
			alert('메뉴를 한개 이상 선택할 수 없습니다.');
		} else if (sel.length == 1) {
			uppMenuSeq = sel[0];
			uppMenuNm = ref.get_text(sel[0]);
		}
		
		ASM.ajax.html('/admin/system/menu/form.do', '#menu_detail_container', {
			uppMenuSeq : uppMenuSeq,
			uppMenuNm : uppMenuNm
		});
	});
	
	// 메뉴 트리 생성
	$('#jstree_menu').jstree({
		  core : {
		    animation : 0,
		    'check_callback' : true,
		    themes : { stripes : true },
		    data : {
		      'url' : function (node) {
		    	  
		    	 console.log(node);
		    	  
		        return node.id === '#' ? '/admin/system/menu/root.json' : '/admin/system/menu/child.json';
		      },
		      'data' : function (node) {
		    	  
		    	  console.log(node);
		    	  
		        return { 'id' : node.id };
		      }
		    }
		  }
		,'plugins':["wholerow"]
		
	}).bind('select_node.jstree', function(e, data) {

		if (data.selected.length == 1) {
			var menuSeq = data.selected[0];
			
			ASM.ajax.html('/admin/system/menu/detail.do', '#menu_detail_container', {
				menuSeq : menuSeq
			});
		}
		
		console.log(data);
		
		
	}).bind('move_node.jstree', function(e, data) {

		
		
	});
});
</script>

</body>
</html>