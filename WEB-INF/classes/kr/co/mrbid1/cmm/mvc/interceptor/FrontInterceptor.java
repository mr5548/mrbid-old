package kr.co.mrbid1.cmm.mvc.interceptor;

import java.text.SimpleDateFormat;
import java.util.Calendar;

import javax.annotation.Resource;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import kr.co.mrbid1.cmm.config.Constants;
import kr.co.mrbid1.cmm.menu.cache.MenuCache;
import kr.co.mrbid1.cmm.menu.domain.MenuNavigation;
import kr.co.mrbid1.cmm.security.helper.LoginUserHelper;
import kr.co.mrbid1.svc.announcement.service.MyBoxService;
import kr.co.mrbid1.svc.common.service.PointService;

import org.apache.commons.lang.time.DateFormatUtils;
import org.apache.logging.log4j.LogManager;
import org.apache.logging.log4j.Logger;
import org.springframework.web.servlet.handler.HandlerInterceptorAdapter;

import anselm.core.collection.ParamMap;
import anselm.core.collection.ResultDataMap;

public class FrontInterceptor extends HandlerInterceptorAdapter {

	protected Logger logger = LogManager.getLogger(getClass());

	@Resource(name = "loginUserHelper")
	private LoginUserHelper loginUserHelper;

	@Resource(name = "menuCache")
	private MenuCache menuCache;
	
	@Resource(name = "pointService")
	private PointService pointService;
	
	@Resource(name = "myBoxService")
	private MyBoxService myBoxService;

	@Override
	public boolean preHandle(HttpServletRequest request, HttpServletResponse response, Object handler)
		throws Exception {
		
		logger.debug("front access....");

		// 프론트 로그인 된 상태인 경우
		if (loginUserHelper.isFrontLogin()) {
			
			ResultDataMap frontUser = loginUserHelper.getFrontUserInfo();

			logger.debug("front user login : " + frontUser.getString("MP_C_NAME") + "(" + frontUser.getString("MP_ID")  + ")");
			
			//포인트 정보 조회, 2015.10.05
			ParamMap map = new ParamMap();
			map.setParameter("mpNum",frontUser.getString("mpNum"));
			request.setAttribute("userPointInfo", pointService.select_tb_bidmember_info(map));
			
			//주식응모권 확인, 2021.10.18
			//11월 한시적 진행
			SimpleDateFormat formatter = new SimpleDateFormat("yyyyMM");
			Calendar calendar = Calendar.getInstance();
			String toDate = DateFormatUtils.format(calendar, "yyyyMM");
			calendar.setTime(formatter.parse(toDate));
			Calendar calendar2 = Calendar.getInstance();
			calendar2.setTime(formatter.parse("202111"));
	        
	        int result1 = calendar.compareTo(calendar2);
	        
			map.setParameter("mbUserNum",frontUser.getString("mpNum"));
			if(result1==0){
				request.setAttribute("stockInfo", myBoxService.getEventUserTrxCount(map,""));
			}
			
			request.setAttribute("kakaInfo", pointService.getKaKaCount(map));
			
			request.setAttribute("isFrontLogin", true);
			request.setAttribute("frontUser", frontUser);
			
			
		}
		
		// 관리자 로그인 된 상태인 경우
		// - 관리자가 사용자 페이지에 접근할 경우도 있으므로 관리자 정보도 설정
		if (loginUserHelper.isAdminLogin()) {
			
			ResultDataMap adminStaff = loginUserHelper.getAdminStaffInfo();
			
			logger.debug("admin staff login : " + adminStaff.getString("NAME") + "(" + adminStaff.getString("ID_NUM")  + ")");
			
			request.setAttribute("isAdminLogin", true);
			request.setAttribute("adminStaff", adminStaff);
		}

		// 접근 페이지 Type (admin / front)
		request.setAttribute("accessPageType", "admin");

		// 리소스 prefix 설정 (css, image 등)
		request.setAttribute("resourcePrefix", "/resources/front");

		/**************************************************************************************************************
		 * 메뉴 정보 조회
		 **************************************************************************************************************/
		// 1. 현재 메뉴 일련번호 조회
		Integer menuSeq = menuCache.getMenuSeq(request);
		
		// 2. 현재 메뉴 정보 조회
		request.setAttribute("menuInfo", menuCache.getMenu(menuSeq));
		
		// 3. 네비게이션 정보 조회
		MenuNavigation menuNavi = menuCache.getMenuNavigation(menuSeq);
		request.setAttribute("menuNavi", menuNavi);
		
		// 3. LNB 메뉴 조회
		request.setAttribute("lnbList", menuCache.getLnbMenus(menuNavi));
		
		// 4. GNB 메뉴 조회
		request.setAttribute("gnbList", menuCache.getGnbMenus(Constants.MENU_FRONT_MENU_SEQ));
		
		return true;
	}
	

}
