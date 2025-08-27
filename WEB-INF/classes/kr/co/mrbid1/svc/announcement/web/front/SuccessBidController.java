package kr.co.mrbid1.svc.announcement.web.front;

import java.util.ArrayList;
import java.util.Calendar;
import java.util.List;

import javax.annotation.Resource;
import javax.servlet.http.HttpServletRequest;

import kr.co.mrbid1.cmm.config.CodeConstants;
import kr.co.mrbid1.cmm.mvc.web.MrbidAbstarctController;
import kr.co.mrbid1.cmm.security.helper.LoginUserHelper;
import kr.co.mrbid1.svc.announcement.helper.AnnouncementHelper;
import kr.co.mrbid1.svc.announcement.service.AnnouncementService;
import kr.co.mrbid1.svc.member.service.RivalMemberService;

import org.apache.commons.lang.StringUtils;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.RequestMapping;

import anselm.core.collection.ParamMap;
import anselm.core.collection.ResultDataList;
import anselm.core.collection.ResultDataMap;
import anselm.core.process.domain.ProcessResultData;
import anselm.core.process.type.ResultCodeType;
import anselm.core.util.DateUtil;
import egovframework.rte.ptl.mvc.tags.ui.pagination.PaginationInfo;

@Controller
@RequestMapping("/successbid")
public class SuccessBidController extends MrbidAbstarctController {
	
	@Resource(name = "announcementHelper")
	private AnnouncementHelper announcementHelper;
	
	@Resource(name = "announcementService")
	private AnnouncementService announcementService;

	@Resource(name = "rivalMemberService")
	private RivalMemberService rivalMemberService;
	
	@Resource(name = "loginUserHelper")
	private LoginUserHelper loginUserHelper;
	
	/**
	 * 낙찰정보 목록 조회
	 * 
	 * @param request
	 * @param model
	 * @return
	 */
	@RequestMapping("")
	public String successBidList(HttpServletRequest request, Model model) {

		/************************************************************************************************
		 * 기본 데이터 설정
		 ************************************************************************************************/
		// 페이지 사이즈 목록
		model.addAttribute("recordCountPerPageList", CodeConstants.RECORD_COUNT_PER_PAGE_LIST);
		// 검색 타입 목록
		model.addAttribute("searchTypeList", CodeConstants.ANNOUNCEMENT_SEARCH_TYPE_LIST);
		// 검색 기간 목록
		model.addAttribute("searchDateTypeList", CodeConstants.ANNOUNCEMENT_SEARCH_DATE_TYPE_LIST);

		/************************************************************************************************
		 * ParamMap 세팅
		 ************************************************************************************************/
		ParamMap paramMap = getParamMap(request);
		
		PaginationInfo paginationInfo = pageHelper.getPaginationInfo(paramMap);
		
		// 검색 타입별 날짜 설정
		String searchDateType = paramMap.getParameter("searchDateType");
		
		Calendar calendar = Calendar.getInstance();
		Long endTime = DateUtil.getTimeMaxSeconds(calendar.get(Calendar.YEAR), calendar.get(Calendar.MONTH) + 1, calendar.get(Calendar.DATE));

		if (StringUtils.equals(searchDateType, CodeConstants.ANNOUNCEMENT_SEARCH_DATE_TYPE_YEAR.getCode())) {
			calendar.add(Calendar.YEAR, -1);
		} else {
			paramMap.setParameter("searchDateType", CodeConstants.ANNOUNCEMENT_SEARCH_DATE_TYPE_IN_RESULT.getCode());
			calendar.add(Calendar.DATE, -6);
		}

		Long startTime = DateUtil.getTimeMinSeconds(calendar.get(Calendar.YEAR), calendar.get(Calendar.MONTH) + 1, calendar.get(Calendar.DATE));
		
		paramMap.setParameter("startTime", startTime);
		paramMap.setParameter("endTime", endTime);
		paramMap.setParameter("searchTimeType", "openBidTime");
		//지역정보 체크한 내역이 있으면
		if(paramMap.containsKey("localCode")){
			paramMap.setParameter("localList", paramMap.getStringList("localCode"));
			
			ResultDataMap myInfo = new ResultDataMap();
			myInfo.put("localList", paramMap.getStringList("localCode"));
			model.addAttribute("myInfo", myInfo);
			
			List<String> local = paramMap.getStringList("localCode");
			ResultDataMap sigunGuMap = new ResultDataMap();
			
			for(String local1 : local){
				if(StringUtils.endsWith(local1, "00")){
					sigunGuMap.put(local1 , selectBoxHelper.getLocalSigunguList(local1.substring(0,2)) );
				}
			}
			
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
		/************************************************************************************************
		 * 데이터 처리
		 ************************************************************************************************/
		// 목록 데이터 조회
		ResultDataList biddingList = announcementService.getSuccessBidAnnouncementList(paramMap);
		// 총 개수 조회
		int successBidListTotalCount = announcementService.getSuccessBidAnnouncementListTotalCount(paramMap);
		
		// 총 개수 설정
		paginationInfo.setTotalRecordCount(successBidListTotalCount);
		
		// 입찰 목록
		model.addAttribute("successBidList", biddingList);
		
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
			return processResultHelper.send(model, "/front/bidding/excel/successBidListExcel");
		} else {
			return processResultHelper.send(model, "/front/bidding/successBidList");
		}
	}

	/**
	 * 낙찰정보 상세 조회
	 * 
	 * @param request
	 * @param model
	 * @return
	 */
	@RequestMapping("/detail")
	public String successfullBidDetail(HttpServletRequest request, Model model) {
		
		ParamMap paramMap = getParamMap(request);
		
		// 공고 상세 정보 조회
		ResultDataMap noticeBase = announcementService.getNoticeBaseInfo(paramMap);
		
		// 공고 번호 재설정
		paramMap.put("noticeNumber", noticeBase.getString("noticeNumber"));
		
		Float resultPrice = noticeBase.getFloat("resultPrice");
		Float basePrice = noticeBase.getFloat("basePrice");
		Float noticeLowLimit = noticeBase.getFloat("noticeLowLimit");
		noticeBase.put("soldRate", announcementHelper.getSoldRate(resultPrice, basePrice, noticeLowLimit));
		
		int miCompanySize = 0; //낙찰하한가 업체
		int miCompanySize2 = 0; //낙찰하한가 업체2
		model.addAttribute("noticeBase", noticeBase);
		
		// 복수예가 정보 조회
		model.addAttribute("prePriceInfo", announcementService.getPrePriceInfo(paramMap));
		
		// 참여 업체 목록 조회
		ResultDataList joinCompanyList = announcementService.getJoinCompanyList(paramMap);
		model.addAttribute("joinCompanyList", joinCompanyList);
		
		// 내업체정보 설정
		
		if (joinCompanyList != null && joinCompanyList.size() > 0) {
			
			ResultDataMap frontUser= loginUserHelper.getFrontUserInfo();
			
			for (ResultDataMap joinCompany : joinCompanyList) {
				
				String mpBusNum2 = frontUser.getString("mpBusNum2", "#");
//				String mpBusNum2 = "1418104081";
				String mpPresident = frontUser.getString("mpPresident");
				String mpCName = frontUser.getString("mpCName");
				String bizNumber = joinCompany.getString("bizNumber", "##");
				
				if(joinCompany.getString("etc")!=null){
					if("예가초과".equals(joinCompany.getString("etc"))){
						miCompanySize++;
					}
				}
				
				//if(noticeBase.getDouble("bidPriceLimit") < joinCompany.getDouble("bidPrice"))
				
				// 사업자 번호 or (업체명 &대표자명) 동일하면 본인 업체로 판단
				if (StringUtils.equals(mpBusNum2, bizNumber)
						|| (StringUtils.equals(mpPresident, joinCompany.getString("companyCeo", "#")) 
								&& StringUtils.equals(mpCName, joinCompany.getString("companyName","#")))) {
					
					// 투찰금액 설정
					noticeBase.put("myBidPrice", joinCompany.getLong("bidPrice"));

					Float myBidPrice = noticeBase.getFloat("myBidPrice");
					noticeBase.put("mySoldRate", announcementHelper.getSoldRate(myBidPrice, basePrice, noticeLowLimit));
					
					model.addAttribute("myBidInfo", joinCompany);
					//break;
				}
			}
		}
		
		// 파라미터맵 설정
		paramMap.setParameter("miCompanySize",miCompanySize);
		model.addAttribute("paramMap", paramMap);
		
		return processResultHelper.send(model, "/front/bidding/successBidDetail");
	}

	/**
	 * 낙찰정보 상세 참여 업체 목록
	 * 
	 * @param request
	 * @param model
	 * @return
	 */
	@RequestMapping("/detail/joincompany")
	public String successfullBidDetailJoinCompanyList(HttpServletRequest request, Model model) {
		
		ParamMap paramMap = getParamMap(request);
		
		PaginationInfo paginationInfo = pageHelper.getPaginationInfo(paramMap);
		
		// 공고 상세 정보 조회
		ResultDataMap noticeBase = announcementService.getNoticeBaseInfo(paramMap);
		
		// 공고 번호 재설정
		paramMap.put("noticeNumber", noticeBase.getString("noticeNumber"));
		
		Float resultPrice = noticeBase.getFloat("resultPrice");
		Float basePrice = noticeBase.getFloat("basePrice");
		Float noticeLowLimit = noticeBase.getFloat("noticeLowLimit");
		noticeBase.put("soldRate", announcementHelper.getSoldRate(resultPrice, basePrice, noticeLowLimit));
		
		model.addAttribute("noticeBase", noticeBase);
		
		// 한컬럼에서 관리되는 데이터라 파싱 후 절삭하는 방식으로 진행(rankList를 parsing)
		ResultDataList resultList = announcementService.getJoinCompanyList(paramMap);
		
		Integer totalRecordCount = 0;
		String searchType = paramMap.getString("searchType");
		String searchKeyword = paramMap.getString("searchKeyword");
		
		ResultDataList decodeRankList = new ResultDataList();

		// 검색 조건이 있을 경우
		if (StringUtils.isNotBlank(searchType) && StringUtils.isNotBlank(searchKeyword)) {

			for (int i = 0; i < resultList.size(); i++) {
				
				ResultDataMap company = resultList.get(i);
				
					// 업체명 검색
					if (StringUtils.equals(searchType, "companyName")
							&& !StringUtils.contains(company.getString("companyName"), searchKeyword)) {
						
						continue;
						
					// 대표자 성명 검색
					} else if (StringUtils.equals(searchType, "companyCeo")
							&& !StringUtils.contains(company.getString("companyCeo"), searchKeyword)) {
		
						continue;
						
					// 사업자등록번호 검색
					} else if (StringUtils.equals(searchType, "bizNumber")
							&& !StringUtils.contains(company.getString("bizNumber"), searchKeyword)) {
		
						continue;
					}

					decodeRankList.add(company);
			}
			
		}else{
			decodeRankList = resultList ;
		}
		
		
		if (decodeRankList != null && decodeRankList.size() > 0) {
			
			Integer limitFirst = paramMap.getInteger("limitFirst");
			Integer recordCountPerPage = paramMap.getInteger("recordCountPerPage");
			totalRecordCount = decodeRankList.size();
			
			ResultDataList joinCompanyList = announcementService.getJoinCompanyListByPaging(decodeRankList
																						, limitFirst
																						, recordCountPerPage
																						, searchType
																						, searchKeyword);
			
			model.addAttribute("joinCompanyList", joinCompanyList);
			
			//경쟁업체사업자 번호update (TCompany_Info_new table)
			//rivalMemberService.updateBiznum(joinCompanyList);
		}
		
		paginationInfo.setTotalRecordCount(totalRecordCount);
		
		// 파라미터맵 설정
		model.addAttribute("paramMap", paramMap);
		// 페이지 정보
		model.addAttribute("paginationInfo", paginationInfo);
		
		return processResultHelper.send(model, "/front/bidding/ajax/successBidDetailJoinCompanyListAjax");
	}
	
	/**
	 * 낙찰정보 참여 업체 정보
	 * 
	 * @param request
	 * @param model
	 * @return
	 */
	@RequestMapping("/detail/joincompanyInfo")
	public String joincompanyInfo(HttpServletRequest request, Model model) {
		
		ParamMap paramMap = getParamMap(request);
		
		ResultDataMap companyMap = rivalMemberService.companyInfo(paramMap);
		
		// 파라미터맵 설정
		model.addAttribute("companyMap", companyMap);
		
		ProcessResultData processResultData = new ProcessResultData();
		processResultData.setResultCodeType(ResultCodeType.SUCCESS);
    	
    	return processResultHelper.send(model, processResultData);
	}
}
