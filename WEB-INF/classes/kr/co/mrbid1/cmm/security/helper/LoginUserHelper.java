package kr.co.mrbid1.cmm.security.helper;

import javax.annotation.Resource;

import kr.co.mrbid1.cmm.security.admin.AdminStaff;
import kr.co.mrbid1.cmm.security.front.FrontUser;

import org.springframework.security.core.context.SecurityContext;
import org.springframework.security.web.context.SecurityContextRepository;

import anselm.core.collection.ResultDataMap;
import anselm.spring.security.servlet.HttpServletHolder;

public class LoginUserHelper {

	@Resource(name = "frontSecurityContextRepository")
	private SecurityContextRepository frontSecurityContextRepository;
	
	@Resource(name = "adminSecurityContextRepository")
	private SecurityContextRepository adminSecurityContextRepository;
	
	public SecurityContext getFrontSecurityContext() {
		return frontSecurityContextRepository.loadContext(HttpServletHolder.getHttpRequestResponseHolder());
	}
	
	/**
	 * 사용자 회원 객체 조회
	 * 
	 * @return
	 */
	public FrontUser getFrontUser() {
		
		SecurityContext securityContext = frontSecurityContextRepository.loadContext(HttpServletHolder.getHttpRequestResponseHolder());
		
		if (securityContext.getAuthentication() != null) {
			Object principal = securityContext.getAuthentication().getPrincipal();
			
			if (principal instanceof FrontUser) {
				return (FrontUser) principal;
			}
		}
		
		return null;
	}
	
	/**
	 * 사용자 회원 정보 조회
	 * 
	 * @return
	 */
	public ResultDataMap getFrontUserInfo() {
		
		FrontUser frontUser = getFrontUser();
		
		return frontUser != null ? frontUser.getFrontUserInfo() : null;
	}
	
	/**
	 * 사용자 로그인 유무
	 * 
	 * @return
	 */
	public boolean isFrontLogin() {
		return frontSecurityContextRepository.containsContext(HttpServletHolder.getHttpServletRequest());
	}
	
	/**
	 * 관리자 객체 조회
	 * 
	 * @return
	 */
	public AdminStaff getAdminStaff() {
		
		SecurityContext securityContext = adminSecurityContextRepository.loadContext(HttpServletHolder.getHttpRequestResponseHolder());
		
		if (securityContext.getAuthentication() != null) {
			Object principal = securityContext.getAuthentication().getPrincipal();
			
			if (principal instanceof AdminStaff) {
				return (AdminStaff) principal;
			}
		}
		
		return null;
		
	}
	
	/**
	 * 관리자 정보 조회
	 * 
	 * @return
	 */
	public ResultDataMap getAdminStaffInfo() {
		
		AdminStaff adminStaff = getAdminStaff();
		
		return adminStaff != null ? adminStaff.getAdminStaffInfo() : null;
		
	}
	
	/**
	 * 관리자 로그인 유무
	 * 
	 * @return
	 */
	public boolean isAdminLogin() {
		return adminSecurityContextRepository.containsContext(HttpServletHolder.getHttpServletRequest());
	}
	
}
