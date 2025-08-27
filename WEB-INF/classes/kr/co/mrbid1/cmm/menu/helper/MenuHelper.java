package kr.co.mrbid1.cmm.menu.helper;

import javax.annotation.Resource;
import javax.servlet.http.HttpServletRequest;

import kr.co.mrbid1.cmm.menu.cache.MenuCache;
import kr.co.mrbid1.cmm.menu.domain.MenuGroupAuthorization;
import kr.co.mrbid1.cmm.security.helper.LoginUserHelper;

import org.springframework.security.web.context.HttpRequestResponseHolder;

import anselm.core.collection.ResultDataMap;
import anselm.spring.security.servlet.HttpServletHolder;

public class MenuHelper {

	@Resource(name = "loginUserHelper")
	private LoginUserHelper loginUserHelper;
	
	@Resource(name = "menuCache")
	private MenuCache menuCache;
	
	public boolean hasAdminRole(String role) {
		
		HttpRequestResponseHolder httpRequestResponseHolder = HttpServletHolder.getHttpRequestResponseHolder();
		HttpServletRequest request = httpRequestResponseHolder.getRequest();
		
		// 회원 번호 조회
		ResultDataMap adminStaff = loginUserHelper.getAdminStaffInfo();
		Integer groupSeq = adminStaff.getInteger("idx");
		
		// 현재 메뉴 일련번호 조회
		Integer menuSeq = menuCache.getMenuSeq(request);
		
		// 현재 메뉴 정보 조회
		MenuGroupAuthorization menuAuth = menuCache.getMenuGroupAuthorization(menuSeq, groupSeq);
		
		return menuAuth != null && menuAuth.hasRole(role);
	}
	
}
