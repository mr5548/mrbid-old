package kr.co.mrbid1.cmm.mvc.paging.render;


public class Front2PagingRenderer extends MrbidPaginationRenderer {

	public Front2PagingRenderer() {
		StringBuffer firstPageLabelSb = new StringBuffer();
		firstPageLabelSb.append("\n<div>");
		firstPageLabelSb.append("\n<ul>");
		firstPageLabelSb.append("\n<li class=\"Board_btn1 btn01\"><a href=\"#\" onclick=\"{0}({1}); return false;\"><img src=\"/resources/front/images/common/btn_first.gif\" alt=\"맨 앞으로\" /></a></li>");
		firstPageLabelSb.append("\n</ul>");
		firstPageLabelSb.append("\n</div>");
		
		StringBuffer previousPageLabelSb = new StringBuffer();
		previousPageLabelSb.append("\n<div>");
		previousPageLabelSb.append("\n<ul>");
		previousPageLabelSb.append("\n<li class=\"Board_btn1 btn01\"><a href=\"#\" onclick=\"{0}({1}); return false;\"><img src=\"/resources/front/images/common/btn_pre.gif\" alt=\"이전\" /></a></li>");
		previousPageLabelSb.append("\n</ul>");
		previousPageLabelSb.append("\n</div>");
		
		StringBuffer nextPageLabelSb = new StringBuffer();
		nextPageLabelSb.append("\n<div>");
		nextPageLabelSb.append("\n<ul>");
		nextPageLabelSb.append("\n<li class=\"Board_btn1 btn01\"><a href=\"#\" onclick=\"{0}({1}); return false;\"><img src=\"/resources/front/images/common/btn_next.gif\" alt=\"다음\" /></a></li>");
		nextPageLabelSb.append("\n</ul>");
		nextPageLabelSb.append("\n</div>");
		
		StringBuffer lastPageLabelSb = new StringBuffer();
		lastPageLabelSb.append("\n<div>");
		lastPageLabelSb.append("\n<ul>");
		lastPageLabelSb.append("\n<li class=\"Board_btn1 btn01\"><a href=\"#\" onclick=\"{0}({1}); return false;\"><img src=\"/resources/front/images/common/btn_last.gif\" alt=\"맨 뒤로\" /></a></li>");
		lastPageLabelSb.append("\n</ul>");
		lastPageLabelSb.append("\n</div>");
		
		firstPageLabel = firstPageLabelSb.toString();
        previousPageLabel = previousPageLabelSb.toString();
        pagingPrefix = "\n<div class=\"btn_number\">";
        currentPageLabel = "\n<span class=\"Page_current PageNUM on\">{0}</span>";
        otherPageLabel = "\n<span class=\"PageNUM\"><a href=\"#\" onclick=\"{0}({1}); return false;\">{1}</a></span>";
        pagingSuffix = "\n</div>";
        nextPageLabel = nextPageLabelSb.toString();
        lastPageLabel = lastPageLabelSb.toString();
        
        visiblePrevPageLabel = true;
        visibleNextPageLabel = true;
	}
	
}