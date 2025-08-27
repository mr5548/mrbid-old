package kr.co.mrbid1.cmm.mvc.interceptor;

import javax.annotation.Resource;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import kr.co.mrbid1.cmm.menu.cache.MenuCache;
import kr.co.mrbid1.cmm.security.helper.LoginUserHelper;

import org.apache.logging.log4j.LogManager;
import org.apache.logging.log4j.Logger;
import org.springframework.web.servlet.handler.HandlerInterceptorAdapter;

public class BasicDataSettingInterceptor extends HandlerInterceptorAdapter {

	protected Logger logger = LogManager.getLogger(getClass());

	@Resource(name = "loginUserHelper")
	private LoginUserHelper loginUserHelper;
	
	@Resource(name = "menuCache")
	private MenuCache menuCache;
	
	@Override
	public boolean preHandle(HttpServletRequest request, HttpServletResponse response, Object handler)
		throws Exception {
		
		logger.debug("basic data setting....");
		
		return true;
	}
	
}
