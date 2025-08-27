package kr.co.mrbid1.cmm.code.taglib;

import java.io.IOException;
import java.util.List;

import javax.servlet.jsp.JspException;
import javax.servlet.jsp.JspWriter;
import javax.servlet.jsp.tagext.TagSupport;

import kr.co.mrbid1.cmm.code.domain.CommonCode;

import org.apache.commons.lang.StringUtils;

public class CommonCodeComboTag extends TagSupport {

	private static final long serialVersionUID = -3830270935520385100L;

	private List<CommonCode> items;
	private String selected;
	private String split;
	
	private String prefix;
	private String suffix;
	
	private String type;
	private String name;
	private String id;
	private String clazz;
	private String style;
	private String onclick;
	private String onchange;
	
	public void setItems(List<CommonCode> items) {
		this.items = items;
	}
	
	public void setSelected(String selected) {
		this.selected = selected;
	}

	public void setSplit(String split) {
		this.split = split;
	}
	public void setPrefix(String prefix) {
		this.prefix = prefix;
	}
	public void setSuffix(String suffix) {
		this.suffix = suffix;
	}

	public void setType(String type) {
		this.type = type;
	}

	public void setName(String name) {
		this.name = name;
	}

	public void setId(String id) {
		this.id = id;
	}

	public void setClass(String clazz) {
		this.clazz = clazz;
	}

	public void setStyle(String style) {
		this.style = style;
	}

	public void setOnclick(String onclick) {
		this.onclick = onclick;
	}

	public void setOnchange(String onchange) {
		this.onchange = onchange;
	}
	
	@Override
	public int doStartTag() throws JspException {
		try {
			
			JspWriter out = pageContext.getOut();
			
			
			if (StringUtils.equals(type, "select")) {
				
				String attrStr = getAttributeString(null);
				
				if (StringUtils.isNotEmpty(prefix)) {
					out.println(prefix);
				}
				
				out.print("<select " + attrStr + ">");
				
				if (items != null) {
					for (CommonCode code : items) {
						out.print("<option value=\"" + code.getCode() + "\"" + (StringUtils.equals(code.getCode(), selected) ? " selected" : "") + ">");
						out.print(code.getName());
						out.println("</option>");
					}
				}
				out.print("</select>");

				if (StringUtils.isNotEmpty(suffix)) {
					out.println(suffix);
				}
			} else 	if (StringUtils.equals(type, "print")) {
				
				if (StringUtils.isNotEmpty(prefix)) {
					out.println(prefix);
				}
				
				
				if (items != null) {
					for (CommonCode code : items) {
						if (StringUtils.equals(code.getCode(), selected)){
							out.print(code.getName());
						}
					}
				}

				if (StringUtils.isNotEmpty(suffix)) {
					out.println(suffix);
				}

				
			} else {
				
				if (items != null) {
					
					Integer idx = 0;

					for (CommonCode code : items) {
						
						String attrStr = getAttributeString(idx);
						
						if (StringUtils.isNotEmpty(prefix)) {
							out.println(prefix);
						}
						
						boolean checked = false;
						
						if (StringUtils.isNotEmpty(selected)) {
							String[] selectedTempArr = StringUtils.isNotEmpty(split) ? StringUtils.split(selected, split) : new String[] { selected };
							
							for (String selectedTemp : selectedTempArr) {
								if (StringUtils.equals(code.getCode(), selectedTemp)) {
									checked = true;
									break;
								}
							}
						}
						
						out.println("<input type=\"" + type + "\" " + attrStr + " value=\"" + code.getCode() + "\"" + (checked ? " checked" : "") + " />");
						out.println("<label for=\"" + id + (idx != null ? "_" + idx : "") + "\">" + code.getName() + "</label>");

						if (StringUtils.isNotEmpty(suffix)) {
							out.println(suffix);
						}
						
						idx++;
					}
				}
			}
			
			return SKIP_BODY;
		} catch (IOException ex) {
			throw new JspException(ex.toString(), ex);
		}
	}
	
	private String getAttributeString(Integer idx) {
		StringBuffer attrSb = new StringBuffer();
		if (StringUtils.isNotEmpty(id)) attrSb.append("id=\"" + id + (idx != null ? "_" + idx : "") + "\" ");
		if (StringUtils.isNotEmpty(name)) attrSb.append("name=\"" + name + "\" ");
		if (StringUtils.isNotEmpty(clazz)) attrSb.append("class=\"" + clazz + "\" ");
		if (StringUtils.isNotEmpty(style)) attrSb.append("style=\"" + style + "\" ");
		if (StringUtils.isNotEmpty(onclick)) attrSb.append("onclick=\"" + onclick + "\" ");
		if (StringUtils.isNotEmpty(onchange)) attrSb.append("onchange=\"" + onchange + "\" ");
		
		return attrSb.toString();
	}
}
