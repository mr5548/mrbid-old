package kr.co.mrbid1.cmm.mvc.interceptor;

import java.util.Calendar;

import javax.annotation.Resource;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import kr.co.mrbid1.cmm.config.Constants;
import kr.co.mrbid1.cmm.menu.cache.MenuCache;
import kr.co.mrbid1.cmm.menu.domain.MenuNavigation;
import kr.co.mrbid1.cmm.security.helper.LoginUserHelper;
import kr.co.mrbid1.svc.analysis.service.AnalysisCompanyService;
import kr.co.mrbid1.svc.board.service.BoardService;
import kr.co.mrbid1.svc.util.CommonUtil;

import org.apache.commons.lang.StringUtils;
import org.apache.commons.lang.time.DateFormatUtils;
import org.apache.logging.log4j.LogManager;
import org.apache.logging.log4j.Logger;
import org.springframework.web.servlet.handler.HandlerInterceptorAdapter;

import anselm.core.collection.ParamMap;
import anselm.core.collection.ResultDataMap;
import anselm.core.util.HttpUtil;

public class AdminInterceptor extends HandlerInterceptorAdapter {

	protected Logger logger = LogManager.getLogger(getClass());

	@Resource(name = "loginUserHelper")
	private LoginUserHelper loginUserHelper;

	@Resource(name = "menuCache")
	private MenuCache menuCache;
	
	@Resource(name = "boardService")
    private BoardService boardService;

	@Resource(name = "analysisCompanyService")
	private AnalysisCompanyService analysisCompanyService;
	

	@Override
	public boolean preHandle(HttpServletRequest request, HttpServletResponse response, Object handler)
		throws Exception {
		
		logger.debug("admin access....");
		
		// 관리자 로그인 된 상태인 경우
		if (loginUserHelper.isAdminLogin()) {
			
			ResultDataMap adminStaff = loginUserHelper.getAdminStaffInfo();
			
			logger.debug("admin staff login : " + adminStaff.getString("NAME") + "(" + adminStaff.getString("ID_NUM")  + ")");
			
			request.setAttribute("isAdminLogin", true);
			request.setAttribute("adminStaff", adminStaff);
			
			//분석관리 메뉴 하단 lnb(특이사항)
			if(StringUtils.contains(request.getRequestURI(), "/admin/analysis") || StringUtils.contains(request.getRequestURI(), "/admin/board/my") || StringUtils.contains(request.getRequestURI(), "/admin/board/analysis")){
			   	if(!StringUtils.contains(request.getRequestURI(), "/admin/analysis/successbid/nakchalList3")&&!StringUtils.contains(request.getRequestURI(), "/admin/analysis/organ")&&!StringUtils.contains(request.getRequestURI(), "/admin/analysis/result")){
				//내업체Qna
				logger.debug("내업체Qna............................");
				request.setAttribute( "myQnaCount", this.getMyQnaCount(adminStaff));
				
				//내업체 칭찬합시다
				logger.debug("내업체 칭찬합시다............................");
				request.setAttribute( "myPointCount", this.getMyPointBoardCount(adminStaff));
				
				//종료예정업체
				logger.debug("종료예정업체............................");
				request.setAttribute( "closeSoonCount", this.getColseSoonCompanyCount(adminStaff));
			   	}
			}
		}

		// 접근 페이지 Type (admin / front)
		request.setAttribute("accessPageType", "admin");

		// 리소스 prefix 설정 (css, image 등)
		request.setAttribute("resourcePrefix", "/resources/admin");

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
		request.setAttribute("gnbList", menuCache.getGnbMenus(Constants.MENU_ADMIN_MENU_SEQ));
		
		// LNB 노출 여부
		request.setAttribute("dispLnb", HttpUtil.getCookieValue(request, "dispLnb"));
		
		return true;
	}

	/**
	 * 내업체Qna count
	 * @param adminStaff
	 * @return
	 */
	private Integer getMyQnaCount(ResultDataMap adminStaff) {
 		ParamMap paramMap = new ParamMap();
 		if("32".equals(adminStaff.getString("idx"))){
 			//이현희 차장 전체 건수 보이도록 요청.
 			paramMap.setParameter("idx", "");
 		}else{
 			paramMap.setParameter("idx", adminStaff.getString("idx"));
 		}
		
		paramMap.setParameter("search_my_check","Y");

		return boardService.selectBoardQnaListTotCnt_S(paramMap);
	}
	
	private Integer getMyPointBoardCount(ResultDataMap adminStaff) {
 		ParamMap paramMap = new ParamMap();
		paramMap.setParameter("idx", adminStaff.getString("idx"));
		paramMap.setParameter("search_my_check","Y");

		return boardService.selectBoardPointListTotCnt_S(paramMap);
	}

	/**
	 * 종료예정 20일 업체 count
	 * @param adminStaff 
	 * @return
	 */
	private Integer getColseSoonCompanyCount(ResultDataMap adminStaff) {
		ParamMap paramMap = new ParamMap();
		paramMap.setParameter("mpEndYn", "Y");
		
		// 검색 타입별 날짜 설정
		paramMap.setParameter("searchDateType", "inputTime");
		
		// 시작시간 초기화
		if (StringUtils.isEmpty(paramMap.getParameter("startTimeInfo"))) {
			Calendar calendar = Calendar.getInstance();
			calendar.add(Calendar.DATE, -7);
			
			paramMap.setParameter("startTimeInfo", DateFormatUtils.format(calendar, Constants.DATE_FORMAT));
			
		}

		String startTimeInfo = paramMap.getParameter("startTimeInfo");
		String endTimeInfo = paramMap.getParameter("endTimeInfo");

		// 시작시간 설정
		paramMap.setParameter("startTime", CommonUtil.getStartTime(startTimeInfo));
		paramMap.setParameter("endTime", CommonUtil.getEndTime(endTimeInfo));
		
		//paramMap.setParameter("server_seq",adminStaff.getString("serverSeq"));
		
		return analysisCompanyService.getAnalysisCompanyManageListTotalCount(paramMap);
	}
	

}
