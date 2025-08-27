package kr.co.mrbid1.cmm.mvc.paging.render;


public class FrontPagingRenderer extends MrbidPaginationRenderer {

	public FrontPagingRenderer() {
		StringBuffer firstPageLabelSb = new StringBuffer();
		firstPageLabelSb.append("\n<div class=\"BoardDIV\" style=\"width:9px; margin-right:10px; padding-top:5px;\">");
		firstPageLabelSb.append("\n<ul>");
		firstPageLabelSb.append("\n<li class=\"Board_btn1\"><a href=\"#\" onclick=\"{0}({1}); return false;\"><img src=\"/resources/front/images/common/mr_btn_pre2.gif\" alt=\"맨 앞으로\" /></a></li>");
		firstPageLabelSb.append("\n<ul>");
		firstPageLabelSb.append("\n</div>");
		
		StringBuffer previousPageLabelSb = new StringBuffer();
		previousPageLabelSb.append("\n<div class=\"BoardDIV\" style=\"width:4px; margin-right:10px; padding-top:5px;\">");
		previousPageLabelSb.append("\n<ul>");
		previousPageLabelSb.append("\n<li class=\"Board_btn1\"><a href=\"#\" onclick=\"{0}({1}); return false;\"><img src=\"/resources/front/images/common/mr_btn_pre1.gif\" alt=\"이전\" /></a></li>");
		previousPageLabelSb.append("\n<ul>");
		previousPageLabelSb.append("\n</div>");
		
		StringBuffer nextPageLabelSb = new StringBuffer();
		nextPageLabelSb.append("\n<div class=\"BoardDIV\" style=\"width:4px; margin-right:10px; padding-top:5px;\">");
		nextPageLabelSb.append("\n<ul>");
		nextPageLabelSb.append("\n<li class=\"Board_btn1\"><a href=\"#\" onclick=\"{0}({1}); return false;\"><img src=\"/resources/front/images/common/mr_btn_next1.gif\" alt=\"다음\" /></a></li>");
		nextPageLabelSb.append("\n<ul>");
		nextPageLabelSb.append("\n</div>");
		
		StringBuffer lastPageLabelSb = new StringBuffer();
		lastPageLabelSb.append("\n<div class=\"BoardDIV\" style=\"width:9px; padding-top:5px;\">");
		lastPageLabelSb.append("\n<ul>");
		lastPageLabelSb.append("\n<li class=\"Board_btn1\"><a href=\"#\" onclick=\"{0}({1}); return false;\"><img src=\"/resources/front/images/common/mr_btn_next2.gif\" alt=\"맨 뒤로\" /></a></li>");
		lastPageLabelSb.append("\n<ul>");
		lastPageLabelSb.append("\n</div>");
		
		firstPageLabel = firstPageLabelSb.toString();
        previousPageLabel = previousPageLabelSb.toString();
        pagingPrefix = "\n<div class=\"BoardDIV\">";
        currentPageLabel = "\n<span class=\"Page_current PageNUM\">{0}</span>";
        otherPageLabel = "\n<span class=\"PageNUM\"><a href=\"#\" onclick=\"{0}({1}); return false;\">{1}</a></span>";
        pagingSuffix = "\n</div>";
        nextPageLabel = nextPageLabelSb.toString();
        lastPageLabel = lastPageLabelSb.toString();
        
        visiblePrevPageLabel = true;
        visibleNextPageLabel = true;
	}
	
}