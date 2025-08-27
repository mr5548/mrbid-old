package kr.co.mrbid1.cmm.menu.interceptor;

import javax.annotation.Resource;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import kr.co.mrbid1.cmm.menu.cache.MenuCache;
import kr.co.mrbid1.cmm.menu.config.MenuAuthConstans;
import kr.co.mrbid1.cmm.menu.domain.MenuGroupAuthorization;
import kr.co.mrbid1.cmm.security.helper.LoginUserHelper;

import org.apache.logging.log4j.LogManager;
import org.apache.logging.log4j.Logger;
import org.springframework.web.servlet.handler.HandlerInterceptorAdapter;

import anselm.core.collection.ResultDataMap;
import anselm.core.process.exception.ProcessPermissionAccessException;

public class AdminMenuAccessInterceptor extends HandlerInterceptorAdapter {

	protected Logger logger = LogManager.getLogger(getClass());

	@Resource(name = "loginUserHelper")
	private LoginUserHelper loginUserHelper;
	
	@Resource(name = "menuCache")
	private MenuCache menuCache;
	
	@Override
	public boolean preHandle(HttpServletRequest request, HttpServletResponse response, Object handler) throws Exception {

		logger.debug("[ADMIN MENU ACCESS...]");
		
		// 현재 메뉴 일련번호 조회
		Integer menuSeq = menuCache.getMenuSeq(request);
		
		if (menuSeq == null) {
			logger.debug("Menu url is not registered.");
			return true;
		}
	
		// 회원 번호 조회
		ResultDataMap adminStaff = loginUserHelper.getAdminStaffInfo();
		Integer groupSeq = adminStaff.getInteger("level");
	
		logger.debug("[ADMIN MENU ACCESS...]");
		logger.debug("menuSeq : " + menuSeq);
		logger.debug("groupSeq : " + groupSeq);
		
		// 현재 메뉴 정보 조회
		
		MenuGroupAuthorization menuAuth = menuCache.getMenuGroupAuthorization(menuSeq, groupSeq);
		if(groupSeq==9){
			return true;
		}else{
			if(menuAuth== null || !menuAuth.hasRole(MenuAuthConstans.ACCESS)){
				//response.sendRedirect("/common/exception/noAccessPermmision");
				throw new ProcessPermissionAccessException("메뉴 사용 권한이 없습니다.");
			}
			
			return menuAuth != null && menuAuth.hasRole(MenuAuthConstans.ACCESS);
		}
	}
}
