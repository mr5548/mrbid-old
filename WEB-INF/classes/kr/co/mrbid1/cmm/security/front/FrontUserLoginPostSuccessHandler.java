package kr.co.mrbid1.cmm.security.front;

import java.io.IOException;
import java.net.URLDecoder;

import javax.annotation.Resource;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import kr.co.mrbid1.cmm.security.helper.LoginUserHelper;
import kr.co.mrbid1.cmm.security.service.LoginService;

import org.apache.commons.lang.StringUtils;
import org.apache.logging.log4j.LogManager;
import org.apache.logging.log4j.Logger;
import org.springframework.security.core.Authentication;
import org.springframework.security.web.authentication.SimpleUrlAuthenticationSuccessHandler;
import org.springframework.security.web.savedrequest.HttpSessionRequestCache;
import org.springframework.security.web.savedrequest.RequestCache;
import org.springframework.security.web.savedrequest.SavedRequest;

import anselm.core.collection.ParamMap;
import anselm.core.collection.ResultDataMap;

public class FrontUserLoginPostSuccessHandler extends SimpleUrlAuthenticationSuccessHandler {
	private RequestCache requestCache = new HttpSessionRequestCache();

	protected Logger logger = LogManager.getLogger(getClass().getCanonicalName());

	@Resource(name = "loginService")
	private LoginService loginService;
	
	@Resource(name = "loginUserHelper")
	private LoginUserHelper loginUserHelper;
	
	@Override
	public void onAuthenticationSuccess(HttpServletRequest request, HttpServletResponse response,
			Authentication authentication) throws IOException, ServletException {
		logger.debug("Front User Login Success...");
		
		// returnUrl이 있으면 세팅
		String returnUrl = request.getParameter("returnUrl");
		logger.debug("[RETURN URL]"+returnUrl);
		
		if (StringUtils.isNotEmpty(returnUrl)) {
			
			logger.debug("[RETURN URL]");
			logger.debug("low : " + returnUrl);
			logger.debug("decode : " + URLDecoder.decode(returnUrl, "utf-8"));
			
			setDefaultTargetUrl(URLDecoder.decode(returnUrl, "utf-8"));
		}else{
			setDefaultTargetUrl(URLDecoder.decode("/main.do", "utf-8"));
		}
		
		//사용자 로그인인 경우만 로그인 counting한다.
		if(!loginUserHelper.isAdminLogin()&&!StringUtils.defaultString(request.getParameter("serverLogin")).equals("true")){
			FrontUser principal = (FrontUser) authentication.getPrincipal();
			ResultDataMap frontUser = principal.getFrontUserInfo();
			//login count
			loginService.updateLoginTime(frontUser.getInteger("mpNum"));
			
			//비드컨트롤 유료기간 확인후 결제페이지로 이동시킴
			/*if("4".equals(frontUser.getString("serverSeq"))){
				if("N".equals(frontUser.getString("use_yn"))){
					setDefaultTargetUrl(URLDecoder.decode("/cardPayment.do", "utf-8"));
				}
			}*/
		}
				
		
		//System.out.println(request.getHeader("REFERER"));
		/* SavedRequest savedRequest = requestCache.getRequest(request, response);

		  if(savedRequest == null){
			  getRedirectStrategy().sendRedirect(request, response, "/main.do");  //로그인 하기 전의 페이지가 없었다면 이주소로 이동 
		  }else{
			  super.onAuthenticationSuccess(request, response, authentication);    //로그인 하기 전의 접속한 주소로 다시 돌아갑니다.
		  }*/
		

		
		//System.out.println(getDefaultTargetUrl());

		super.onAuthenticationSuccess(request, response, authentication);
	}
	
}
