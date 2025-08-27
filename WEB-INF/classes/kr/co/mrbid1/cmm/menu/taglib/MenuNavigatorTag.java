package kr.co.mrbid1.cmm.menu.taglib;

import java.io.IOException;
import java.util.List;

import javax.servlet.jsp.JspException;
import javax.servlet.jsp.JspWriter;
import javax.servlet.jsp.tagext.TagSupport;

import kr.co.mrbid1.cmm.menu.domain.Menu;
import kr.co.mrbid1.cmm.menu.domain.MenuNavigation;

import org.apache.commons.lang.StringUtils;

public class MenuNavigatorTag extends TagSupport {

	private static final long serialVersionUID = 7369843356047588404L;
	
	private String type;
	private MenuNavigation navi;

	public int doStartTag() throws JspException {
		try {
			JspWriter out = pageContext.getOut();
			StringBuffer sb = new StringBuffer();			

			if (StringUtils.equals(type, "admin")) {
				sb.append("Admin");
			}
			
			List<Menu> menus = navi.getMenus();
			
			if (menus != null && menus.size() > 1) {
				for (int i = 1; i < menus.size(); i++) {
					Menu menu = menus.get(i);
					if (sb.length() > 0) {
						sb.append(" &gt; ");
					}
					
					sb.append(menu.getName());
				}
			}
			
			out.print(sb.toString());
			return SKIP_BODY;	
		} catch (IOException ex) {
			throw new JspException(ex.toString(), ex);
		}
	}

	public void setType(String type) {
		this.type = type;
	}

	public void setNavi(MenuNavigation navi) {
		this.navi = navi;
	}
}
