package kr.co.mrbid1.svc.announcement.web.front;

import java.util.ArrayList;
import java.util.Calendar;
import java.util.List;

import javax.annotation.Resource;
import javax.servlet.http.HttpServletRequest;

import kr.co.mrbid1.cmm.code.domain.CommonCode;
import kr.co.mrbid1.cmm.config.CodeConstants;
import kr.co.mrbid1.cmm.config.Constants;
import kr.co.mrbid1.cmm.mvc.web.MrbidAbstarctController;
import kr.co.mrbid1.cmm.security.helper.LoginUserHelper;
import kr.co.mrbid1.svc.announcement.service.AnnouncementService;
import kr.co.mrbid1.svc.announcement.service.CustomAnnouncementService;
import kr.co.mrbid1.svc.license.type.LicensePartType;
import kr.co.mrbid1.svc.util.CommonUtil;

import org.apache.commons.lang.math.NumberUtils;
import org.apache.commons.lang.StringUtils;
import org.apache.commons.lang.time.DateFormatUtils;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.RequestMapping;

import anselm.core.collection.ParamMap;
import anselm.core.collection.ResultDataList;
import anselm.core.collection.ResultDataMap;
import anselm.core.util.DateUtil;
import egovframework.rte.ptl.mvc.tags.ui.pagination.PaginationInfo;

@Controller
@RequestMapping("/bidding")
public class BiddingController extends MrbidAbstarctController {

	@Resource(name = "announcementService")
	private AnnouncementService announcementService;
	
	@Resource(name = "customAnnouncementService")
	private CustomAnnouncementService customAnnouncementService;


	@Resource(name = "loginUserHelper")
	private LoginUserHelper loginUserHelper;

	/**
	 * 입찰정보 목록 조회
	 * 
	 * @param request
	 * @param model
	 * @return
	 */
	@RequestMapping("")
	public String biddingList(HttpServletRequest request, Model model) {
		
		/************************************************************************************************
		 * 기본 데이터 설정
		 ************************************************************************************************/
		// 페이지 사이즈 목록
		model.addAttribute("recordCountPerPageList", CodeConstants.RECORD_COUNT_PER_PAGE_LIST);
		// 검색 타입 목록
		model.addAttribute("searchTypeList", CodeConstants.ANNOUNCEMENT_SEARCH_TYPE_LIST);
		// 검색 기간 목록
		model.addAttribute("searchDateTypeList", CodeConstants.ANNOUNCEMENT_SEARCH_DATE_TYPE_LIST);
		// 공고 등급 목록
		model.addAttribute("gradeTypeList", CodeConstants.ANNOUNCEMENT_GRADE_TYPE_LIST);
		
		/************************************************************************************************
		 * ParamMap 세팅
		 ************************************************************************************************/
		ParamMap paramMap = getParamMap(request);
		
		PaginationInfo paginationInfo = pageHelper.getPaginationInfo(paramMap);
		
		// 검색 타입별 날짜 설정
		String searchDateType = paramMap.getParameter("searchDateType");
		
		if (StringUtils.equals(searchDateType, CodeConstants.ANNOUNCEMENT_SEARCH_DATE_TYPE_YEAR.getCode())) {
			// 시작시간 초기화
			if (StringUtils.isEmpty(paramMap.getParameter("startTimeInfo")) ) {
				Calendar calendar = Calendar.getInstance();
				calendar.add(Calendar.YEAR, -1);
				paramMap.setParameter("startTimeInfo", DateFormatUtils.format(calendar, Constants.DATE_FORMAT));
			}
			// 종료시간 초기화
			if (StringUtils.isEmpty(paramMap.getParameter("endTimeInfo"))) {
				Calendar calendar = Calendar.getInstance();
				paramMap.setParameter("endTimeInfo", DateFormatUtils.format(calendar, Constants.DATE_FORMAT));
			}
		} else {
			paramMap.setParameter("searchDateType", CodeConstants.ANNOUNCEMENT_SEARCH_DATE_TYPE_IN_RESULT.getCode());
			// 시작시간 초기화
			if (StringUtils.isEmpty(paramMap.getParameter("startTimeInfo")) ) {
				Calendar calendar = Calendar.getInstance();

				paramMap.setParameter("startTimeInfo", DateFormatUtils.format(calendar, Constants.DATE_FORMAT));
			}
			// 종료시간 초기화
			if (StringUtils.isEmpty(paramMap.getParameter("endTimeInfo"))) {
				Calendar calendar = Calendar.getInstance();
				calendar.add(Calendar.MONTH, 3);
				
				paramMap.setParameter("endTimeInfo", DateFormatUtils.format(calendar, Constants.DATE_FORMAT));
				
			}
		}

		String startTimeInfo = paramMap.getParameter("startTimeInfo");
		String endTimeInfo = paramMap.getParameter("endTimeInfo");

		// 시작시간 설정
		paramMap.setParameter("startTime", CommonUtil.getStartTime(startTimeInfo));
		paramMap.setParameter("endTime", CommonUtil.getEndTime(endTimeInfo));
		
		
		paramMap.setParameter("searchTimeType", "closeBidTime");
		
		//지역정보 체크한 내역이 있으면
		if(paramMap.containsKey("localCode")){
//			paramMap.setParameter("localList", paramMap.getStringList("localCode"));
			
			ResultDataMap myInfo = new ResultDataMap();
			myInfo.put("localList", paramMap.getStringList("localCode"));
			myInfo.put("sidoAddList", paramMap.getStringList("sidoAdd")); //도내포함 체크값
			model.addAttribute("myInfo", myInfo);
			
			List<String> local = paramMap.getStringList("localCode");
			ResultDataMap sigunGuMap = new ResultDataMap();
			
			List<String> tempLocal = new ArrayList<String>();
			List<String> sidoAdd = paramMap.getStringList("sidoAdd");
			
			for(String local1 : local){
				int sidoCnt = 0;
				if(StringUtils.endsWith(local1, "00")){
					
					sigunGuMap.put(local1 , selectBoxHelper.getLocalSigunguList(local1.substring(0,2)));
					
					//지역2 선택값 확인
					for(String local2 : local){
						if(StringUtils.startsWith(local2,local1.substring(0,2))&&!StringUtils.endsWith(local2, "00")){
							sidoCnt++;
							tempLocal.add(local2);
						}
					}
					
					//지역1 값만 선택된 경우
					if(sidoCnt==0){
						//지역1 값 추가
						tempLocal.add(local1);
					}else{
						//도내포함 확인
						if(sidoAdd!=null){
							for(String sido: sidoAdd){
								if((local1.substring(0,2)).equals(sido)){
									tempLocal.add(local1);
								}
							}
						}
					}
				}
			}
			
			
			paramMap.setParameter("localList", tempLocal);
			
			paramMap.setParameter("sigunGuMap",sigunGuMap);
			
			
			
		}
		
		//업종 체크한 내역이 있으면
		if(paramMap.containsKey("licenseCode")){
			
			paramMap.setParameter("searchLicenseCodeList", paramMap.getStringList("licenseCode"));
			
			List<String> searchLicenseCodeList = paramMap.getStringList("searchLicenseCodeList");
			
			List<String> licenseList = new ArrayList<String>();
			for(String licenseCode : searchLicenseCodeList){
				if(StringUtils.contains(licenseCode, ",")){
					String[] split = StringUtils.split(licenseCode, ",");
					for(String license : split){
						licenseList.add(license);
					}
				}else{
					licenseList.add(licenseCode);
				}
			}
			paramMap.setParameter("searchLicenseList", licenseList);
			
			String searchLicenseSort = paramMap.getString("searchLicenseSort");
			if( StringUtils.isNotBlank(searchLicenseSort)){
				List<String> searchLicenseSortList = new ArrayList<String>();
				String[] split = StringUtils.split(searchLicenseSort, ",");
				for(String license : split){
					searchLicenseSortList.add(license);
				}
				if(searchLicenseSortList.size() > 0 )
					paramMap.setParameter("searchLicenseSortList", searchLicenseSortList);
			}
		}

		if (!paramMap.containsKey("orderType")) {
			paramMap.put("orderType", CodeConstants.ANNOUNCEMENT_ORDER_TYPE_CLOSE_BID_TIME.getCode());
		}
		
	
		
		/************************************************************************************************
		 * 데이터 처리
		 ************************************************************************************************/
		// 목록 데이터 조회
		ResultDataList biddingList = announcementService.getBiddingAnnouncementList(paramMap);
		// 총 개수 조회
		int biddingListTotalCount = announcementService.getBiddingAnnouncementListTotalCount(paramMap);
		
		// 총 개수 설정
		paginationInfo.setTotalRecordCount(biddingListTotalCount);
		
		// 입찰 목록
		model.addAttribute("biddingList", biddingList);
		
		// 페이지 정보
		model.addAttribute("paginationInfo", paginationInfo);
		
		// 파라미터맵 설정
		model.addAttribute("paramMap", paramMap);
		
		//시도 코드 리스트
		model.addAttribute("localSidoList", selectBoxHelper.getLocalSidoList());
		
		// 종목 목록
		model.addAttribute("licenseCodeList1", CodeConstants.LICENSE_GENERAL_CODE_LIST);
		model.addAttribute("licenseCodeList2", CodeConstants.LICENSE_PROFESSIONAL_CODE_LIST);
		model.addAttribute("licenseCodeList3", CodeConstants.LICENSE_ETC_CODE_LIST);
		model.addAttribute("licenseCodeList4", CodeConstants.LICENSE_NEW_CODE_LIST);

		
		if (StringUtils.equals(paramMap.getString("excelYn"), "Y")) {
			return processResultHelper.send(model, "/front/bidding/excel/biddingListExcel");
		} else {
			return processResultHelper.send(model, "/front/bidding/biddingList");
		}
		
		
	}
	
	/**
	 * 관내 콤보
	 * 
	 * @param request
	 * @param model
	 * @return
	 */
	@RequestMapping("/sigungu")
	public String customBidConfigMyInfoSigungu(HttpServletRequest request, Model model) {

		ParamMap paramMap = getParamMap(request);

		// 시군구 정보 조회
		model.addAttribute("localSigunguList", selectBoxHelper.getLocalSigunguList(paramMap.getString("sidoCode")));
		
		// 파라미터맵 설정
		model.addAttribute("paramMap", paramMap);

		//지역정보 체크한 내역이 있으면
		if(paramMap.containsKey("localCode[]")){
			
			ResultDataMap myInfo = new ResultDataMap();
			myInfo.put("localList", paramMap.getStringList("localCode[]"));
			
			if(paramMap.containsKey("sidoAddCode[]")){
				myInfo.put("sidoAddList", paramMap.getStringList("sidoAddCode[]"));
			}
			model.addAttribute("myInfo", myInfo);
		}
		
		return processResultHelper.send("/front/bidding/ajax/customBidConfigMyInfoSigunguAjax");
	}
	
	/**
	 * 입찰정보 상세 조회
	 * 
	 * @param request
	 * @param model
	 * @return
	 */
	@RequestMapping("/detail")
	public String biddingDetail(HttpServletRequest request, Model model) {
		
		ParamMap paramMap = getParamMap(request);
		
		// 공고 상세 정보 조회
		ResultDataMap noticeBase = announcementService.getNoticeBaseInfo(paramMap);
		
		model.addAttribute("noticeBase", noticeBase);
		
		// keyBaseTable 설정
		paramMap.setParameter("keyBaseTable", noticeBase.getInteger("number"));
		// contractMethod 설정
		paramMap.setParameter("contractMethod", noticeBase.getInteger("contractMethod"));
		
		// 공고 계약 타입 조회
		model.addAttribute("contractMethod", announcementService.getContractMethod(paramMap));
		// 공고 지역 제한 목록 조회
		model.addAttribute("noticeLimitLocalList", announcementService.getNoticeLimitLocalList(paramMap));
		// 공고 업종 제한 목록 조회
		model.addAttribute("noticeLimitLicenseList", announcementService.getNoticeLimitLicenseList(paramMap));
		// 공고 파일 목록 조회
		model.addAttribute("noticeFileList", announcementService.getNoticeFileList(paramMap));
		
		return processResultHelper.send(model, "/front/bidding/biddingDetail");
	}

	/**
	 * 복수예가 산출 팝업
	 * 
	 * @param request
	 * @param model
	 * @return
	 */
	@RequestMapping("/calculate")
	public String calculate(HttpServletRequest request, Model model) {

		ParamMap paramMap = getParamMap(request);

		// 공고 상세 정보 조회
		ResultDataMap noticeBase = announcementService.getNoticeBaseInfo(paramMap);

		// 공고 번호 재설정
		paramMap.put("noticeNumber", noticeBase.getString("noticeNumber"));
		
		model.addAttribute("noticeBase", noticeBase);
		
		// 복수예가 정보 조회
		model.addAttribute("prePriceInfo", announcementService.getPrePriceInfo(paramMap));
		
		// 파라미터맵 설정
		model.addAttribute("paramMap", paramMap);
		
		return processResultHelper.send(model, "/front/bidding/popup/calculatePopup");
	}

	/**
	 * 복수예가 결과
	 * 
	 * @param request
	 * @param model
	 * @return
	 */
	@RequestMapping("/calculate/result")
	public String calculateResult(HttpServletRequest request, Model model) {

		ParamMap paramMap = getParamMap(request);
		
		// 공고 상세 정보 조회
		model.addAttribute("noticeBase", announcementService.getNoticeBaseInfo(paramMap));
		
		// 복수예가 계산 결과 조회
		model.addAttribute("calculateResult", announcementService.getCalculateResult(paramMap));
		
		// 파라미터맵 설정
		model.addAttribute("paramMap", paramMap);
		
		return processResultHelper.send(model, "/front/bidding/ajax/calculateResultAjax");
	}
	

}
