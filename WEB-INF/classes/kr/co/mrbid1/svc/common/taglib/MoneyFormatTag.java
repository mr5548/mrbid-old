package kr.co.mrbid1.svc.common.taglib;

import java.io.IOException;

import javax.servlet.jsp.JspException;
import javax.servlet.jsp.JspWriter;
import javax.servlet.jsp.tagext.TagSupport;

public class MoneyFormatTag extends TagSupport {

	private static final long serialVersionUID = 3412176272777451115L;

	protected String value; // tag attribute

	/**
	 * 커스텀 태그 라이브러리
	 */
	public int doStartTag() throws JspException {
		try {
			JspWriter out = pageContext.getOut();
			StringBuffer sb = new StringBuffer();			
			
			out.print(sb.toString());
			return SKIP_BODY;	
		} catch (IOException ex) {
			throw new JspException(ex.toString(), ex);
		}
	}
	
}
