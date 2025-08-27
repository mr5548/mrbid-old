package kr.co.mrbid1.cmm.security.admin;

import java.io.IOException;

import javax.annotation.Resource;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import kr.co.mrbid1.cmm.security.front.FrontUser;
import kr.co.mrbid1.cmm.security.helper.LoginUserHelper;
import kr.co.mrbid1.cmm.security.service.LoginService;

import org.apache.commons.lang.StringUtils;
import org.apache.logging.log4j.LogManager;
import org.apache.logging.log4j.Logger;
import org.springframework.security.core.Authentication;
import org.springframework.security.web.authentication.SimpleUrlAuthenticationSuccessHandler;

import anselm.core.collection.ParamMap;
import anselm.core.collection.ResultDataMap;
import anselm.core.util.IpUtil;
import anselm.spring.security.servlet.HttpServletHolder;

public class AdminStaffLoginPostSuccessHandler extends SimpleUrlAuthenticationSuccessHandler {

	protected Logger logger = LogManager.getLogger(getClass().getCanonicalName());
	
	@Resource(name = "loginService")
	private LoginService loginService;
	
	@Resource(name = "loginUserHelper")
	private LoginUserHelper loginUserHelper;

	@Override
	public void onAuthenticationSuccess(HttpServletRequest request, HttpServletResponse response,
			Authentication authentication) throws IOException, ServletException {

		logger.debug("Admin Staff Login Success...");
		
		if(!loginUserHelper.isAdminLogin()&&!StringUtils.defaultString(request.getParameter("serverLogin")).equals("true")){
			AdminStaff principal = (AdminStaff) authentication.getPrincipal();
			ResultDataMap adminStaff = principal.getAdminStaffInfo();
			adminStaff.put("Address", IpUtil.getIpFromRequest(request));
			
			try {
				if(loginService.getAdminLoginCount(adminStaff)==0){
					loginService.insertAdminLogIn(adminStaff); //출근확인,2022-04-06
				}
			} catch (Exception e) {
				// TODO: handle exception
			}
		}

		super.onAuthenticationSuccess(request, response, authentication);
	}
	
}
