package kr.co.mrbid1.cmm.menu.interceptor;

import javax.annotation.Resource;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import kr.co.mrbid1.cmm.menu.cache.MenuCache;
import kr.co.mrbid1.svc.util.CommonUtil;

import org.apache.logging.log4j.LogManager;
import org.apache.logging.log4j.Logger;
import org.springframework.web.servlet.handler.HandlerInterceptorAdapter;

public class MenuInterceptor extends HandlerInterceptorAdapter {

	protected Logger logger = LogManager.getLogger(getClass());

	@Resource(name = "menuCache")
	private MenuCache menuCache;
	
	@Override
	public boolean preHandle(HttpServletRequest request, HttpServletResponse response, Object handler)
		throws Exception {

		// 관리자 페이지 요청인 경우
		if (CommonUtil.isAdminPageRequest(request)) {
			
			// 리소스 prefix 설정 (css, image 등)
			request.setAttribute("resourcePrefix", "/admin");
			
		} else {

			// 리소스 prefix 설정 (css, image 등)
			request.setAttribute("resourcePrefix", "/front");
		}
		
		return true;
	}
	
}
