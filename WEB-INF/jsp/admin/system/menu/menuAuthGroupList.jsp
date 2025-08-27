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
<%-- 			<jsp:include page="/WEB-INF/jsp/common/layout/includeAdminLnb.jsp" /> --%>
			<!--[Left End]-->
			
				<div class="left_title">시스템 관리</div>

				<!--[Left Menuv]-->
				<div class="left_navi_box">

					<div id="left_navi">
						<ul>
							<li>
								<a id="current" href="/admin/system/menu.do">메뉴 관리</a>
								<ul>
									<li><a id="current2" href="/admin/system/menu.do">메뉴 관리</a></li>
									<li><a href="/admin/system/menuUrl.do">URL 관리</a></li>
									<li><a href="/admin/system/menuAuth.do">권한 관리</a></li>
									<li><a href="/admin/system/menu.do">그룹별 권한 관리</a></li>
								</ul>
							</li>
							<li>
								<a href="/admin/system/menu.do">그룹 관리</a>
								<ul>
									<li><a id="current2" href="/admin/system/auth/group.do">그룹 관리</a></li>
									<li><a href="/admin/system/auth/groupMember.do">그룹별 회원 관리</a></li>
								</ul>
							</li>
						</ul>
					</div>

				</div>
				<!--[Left Menu end]-->
			
		</td>


		<td class="lay_td03" valign="top">

			<!--[body]-->
			<div class="body">

				<div id="jstree_demo"></div>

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
// 	$('#jstree_demo').jstree({ 'core' : {
// 	    'data' : [
// 	       { "id" : "ajson1", "parent" : "#", "text" : "Simple root node" },
// 	       { "id" : "ajson2", "parent" : "#", "text" : "Root node 2" },
// 	       { "id" : "ajson3", "parent" : "ajson2", "text" : "Child 1" },
// 	       { "id" : "ajson4", "parent" : "ajson2", "text" : "Child 2" },
// 	    ]
// 	}
// 	,'plugins':["wholerow","checkbox"]
// 	});
	
	
	$('#jstree_demo').jstree({
		  core : {
		    animation : 0,
		    'check_callback' : true,
		    themes : { stripes : true },
		    data : {
		      'url' : function (node) {
		    	  
		    	 console.log(node);
		    	  
		        return node.id === '#' ? '/admin/system/rootList.json' : '/admin/system/childList.json';
		      },
		      'data' : function (node) {
		    	  
		    	  console.log(node);
		    	  
		        return { 'id' : node.id };
		      }
		    }
		  }
	,'plugins':["wholerow","checkbox"]
		});
});
</script>

</body>
</html>