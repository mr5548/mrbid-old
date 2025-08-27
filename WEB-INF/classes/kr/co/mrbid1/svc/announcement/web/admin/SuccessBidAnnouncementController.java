package kr.co.mrbid1.svc.announcement.web.admin;

import java.io.File;
import java.io.IOException;
import java.text.SimpleDateFormat;
import java.util.ArrayList;
import java.util.Calendar;
import java.util.Date;
import java.util.List;

import javax.annotation.Resource;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import kr.co.mrbid1.cmm.code.domain.CommonCode;
import kr.co.mrbid1.cmm.config.CodeConstants;
import kr.co.mrbid1.cmm.config.Constants;
import kr.co.mrbid1.cmm.mvc.web.MrbidAbstarctController;
import kr.co.mrbid1.svc.announcement.service.AnnouncementMngService;
import kr.co.mrbid1.svc.announcement.service.AnnouncementService;
import kr.co.mrbid1.svc.common.helper.ExcelParsingHelper;
import kr.co.mrbid1.svc.common.helper.SelectBoxHelper;
import kr.co.mrbid1.svc.license.type.LicensePartType;
import kr.co.mrbid1.svc.organization.service.OrganizationService;
import kr.co.mrbid1.svc.util.CommonUtil;

import org.apache.commons.io.FileUtils;
import org.apache.commons.lang.StringUtils;
import org.apache.commons.lang.time.DateFormatUtils;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.multipart.MultipartFile;

import anselm.core.collection.ExtensionMap;
import anselm.core.collection.ParamMap;
import anselm.core.collection.ResultDataList;
import anselm.core.collection.ResultDataMap;
import anselm.core.process.domain.ProcessResultData;
import anselm.core.process.exception.ProcessResultException;
import anselm.core.process.type.ResultCodeType;
import anselm.core.util.JavaScriptUtil;
import anselm.spring.mvc.collection.MultipartFileParamMap;
import egovframework.rte.ptl.mvc.tags.ui.pagination.PaginationInfo;

@Controller
@RequestMapping("/admin/announcement/successbid")
public class SuccessBidAnnouncementController extends MrbidAbstarctController {

	@Value("${system.documentRoot}")
	private String documentRoot;
	
	@Value("${global.path.upload.temp}")
	private String tempUploadPath;

	@Resource(name = "organizationService")
	private OrganizationService organizationService;
	
	@Resource(name = "announcementService")
	private AnnouncementService announcementService;
	
	@Resource(name = "announcementMngService")
	private AnnouncementMngService announcementMngService;

	@Resource(name = "selectBoxHelper")
	private SelectBoxHelper selectBoxHelper;
	
	@Resource(name = "excelParsingHelper")
	private ExcelParsingHelper excelParsingHelper;


	/**
	 * 개찰 공고 관리 목록 화면
	 * 
	 * @param request
	 * @param model
	 * @return
	 */
	@RequestMapping("")
	public String successBidAnnouncementList(HttpServletRequest request, Model model) {

		/************************************************************************************************
		 * ParamMap 세팅
		 ************************************************************************************************/
		ParamMap paramMap = getParamMap(request);
		
		PaginationInfo paginationInfo = pageHelper.getPaginationInfo(paramMap);

		// 체크 타입 기본 설정
		if (StringUtils.isEmpty(paramMap.getString("checkType"))) {
			paramMap.setParameter("checkType", "none");
		}
		
		//server체크인 경우 입력완료만 조회
		if(paramMap.getString("adminCk").equals("Y")){
			paramMap.setParameter("checkType", "complete");
		}
		
		
		// 시작시간 초기화
		if (StringUtils.isEmpty(paramMap.getParameter("startTimeInfo")) ) {
			
			Calendar calendar = Calendar.getInstance();


			calendar.add(Calendar.DATE, -7);
			paramMap.setParameter("startTimeInfo", DateFormatUtils.format(calendar, Constants.DATE_FORMAT));
		}
		// 종료시간 초기화
		if (StringUtils.isEmpty(paramMap.getParameter("endTimeInfo"))) {
			Calendar calendar = Calendar.getInstance();
			
			paramMap.setParameter("endTimeInfo", DateFormatUtils.format(calendar, Constants.DATE_FORMAT));
			
		}


		String startTimeInfo = paramMap.getParameter("startTimeInfo");
		String endTimeInfo = paramMap.getParameter("endTimeInfo");

		// 시작시간 설정
		paramMap.setParameter("startTime", CommonUtil.getStartTime(startTimeInfo));
		paramMap.setParameter("endTime", CommonUtil.getEndTime(endTimeInfo));
		
		/************************************************************************************************
		 * 데이터 처리
		 ************************************************************************************************/
		// 목록 데이터 조회
		ResultDataList biddingList = announcementService.getSuccessBidAnnouncementMngList(paramMap);
		// 총 개수 조회
		int successBidListTotalCount = announcementService.getSuccessBidAnnouncementMngListTotalCount(paramMap);
		
		// 총 개수 설정
		paginationInfo.setTotalRecordCount(successBidListTotalCount);
		
		// 입찰 목록
		model.addAttribute("successBidList", biddingList);
		
		// 페이지 정보
		model.addAttribute("paginationInfo", paginationInfo);
		
		// 파라미터맵 설정
		model.addAttribute("paramMap", paramMap);

		/************************************************************************************************
		 * 기본 데이터 설정
		 ************************************************************************************************/
		// 페이지 사이즈 목록
		model.addAttribute("recordCountPerPageList", CodeConstants.RECORD_COUNT_PER_PAGE_LIST);
		// 입력 타입 목록
		model.addAttribute("checkTypeList", CodeConstants.ADMIN_ANNOUNCEMENT_CHECK_TYPE_LIST);
		// 기간 조회 조건 목록
		model.addAttribute("searchTimeList", CodeConstants.ADMIN_ANNOUNCEMENT_SEARCH_TIME_LIST);
		// 입찰공고 검색 타입 목록
		model.addAttribute("searchTypeList", CodeConstants.ADMIN_ANNOUNCEMENT_SUCCESSBID_SEARCH_TYPE_LIST);
		// 발주처 목록
		List<CommonCode> organList = selectBoxHelper.getOrganizationList();
		organList.add(0, new CommonCode("", "전체"));
		model.addAttribute("organList", organList);
		// 종목 목록
		List<CommonCode> licenseList = selectBoxHelper.getLicenseList(LicensePartType.facilities);
		licenseList.add(0, new CommonCode("", "전체"));
		model.addAttribute("licenseList", licenseList);
		// 지역1 목록
		List<CommonCode> local1List = selectBoxHelper.getLocalSidoList();
		local1List.add(0, new CommonCode("", "전체"));
		model.addAttribute("local1List", local1List);
		// 지역으로 조회한 값이 있는 경우
		if (StringUtils.isNotEmpty(paramMap.getString("local1"))) {

			String sido = StringUtils.substring(paramMap.getString("local1"), 0, 2);
			
			// 전국이 아닌 경우
			if (!StringUtils.equals(sido, "00")) {

				// 지역2 목록
				List<CommonCode> local2List = selectBoxHelper.getLocalSigunguList(sido);
				local2List.add(0, new CommonCode("", "전체"));
				model.addAttribute("local2List", local2List);
			}
		}

		if (StringUtils.equals(paramMap.getString("mediaType"), "excel")
				|| StringUtils.equals(paramMap.getString("mediaType"), "word")) {
			return processResultHelper.send(model, "/admin/announcement/excel/successBidAnnouncementListExcel");
		} else {
			return processResultHelper.send(model, "/admin/announcement/successBidAnnouncementList");
		}
	}
	
	/**
	 * 개찰 공고 관리 입력 화면
	 * 
	 * @param request
	 * @param model
	 * @return
	 */
	@RequestMapping("/form")
	public String successBidAnnouncementForm(HttpServletRequest request, Model model) {
		
		ParamMap paramMap = getParamMap(request);

		// 공고 기본 정보 조회
		ResultDataMap noticeBase = announcementService.getNoticeBaseInfo(paramMap);
		
		model.addAttribute("noticeBase",noticeBase);

		// 공고 번호 재설정
		paramMap.put("noticeNumber", noticeBase.getString("noticeNumber"));
		
		// 발주기관 번호 설정
		paramMap.put("organKey", noticeBase.getInteger("noticeOrgan"));
		
		// 발주기관 정보 조회
		model.addAttribute("noticeOrgan", organizationService.getNoticeOrgan(paramMap));
		
		// 복수예가 정보 조회
		model.addAttribute("prePrice", announcementService.getPrePrice(paramMap));
		model.addAttribute("prePriceInfo", announcementService.getPrePriceInfo(paramMap));
		
		// 참여 업체 목록 조회
		model.addAttribute("joinCompanyList", announcementService.getJoinCompanyList(paramMap));
		
		// 파라미터맵 설정
		model.addAttribute("paramMap", paramMap);
		
		/************************************************************************************************
		 * 기본 데이터 설정
		 ************************************************************************************************/
		// 하한율 목록
		model.addAttribute("lowLimitList", CodeConstants.LOW_LIMIT_LIST);
		
		return processResultHelper.send(model, "/admin/announcement/successBidAnnouncementForm");
	}

	/**
	 * 개찰 공고 관리 수정
	 * 
	 * @param request
	 * @param model
	 * @return
	 */
	@RequestMapping("/update")
	public String successBidAnnouncementUpdate(HttpServletRequest request, Model model) {

		ParamMap paramMap = getParamMap(request);
		
		ProcessResultData processResultData = new ProcessResultData();
		
		try {
			announcementMngService.updateSuccessBidInfo(paramMap);

			processResultData.setResultCodeType(ResultCodeType.SUCCESS);
			processResultData.setReturnUrl("/admin/announcement/successbid.do");
			
		} catch (ProcessResultException pre) {
			processResultData.setResultCodeType(pre.getResultCodeType());
			processResultData.setCallback(JavaScriptUtil.historyBack());
		}
		
		return processResultHelper.send(model, processResultData);
		//return "forword:/admin/announcement/successbid/form.do";
	}
	
	/**
	 * 상태 수정
	 * 
	 * @param request
	 * @param model
	 * @return
	 */
	@RequestMapping("/status/update")
	public String successBidAnnouncementResultStatusUpdate(HttpServletRequest request, Model model) {
		
		ParamMap paramMap = getParamMap(request);
		
		ProcessResultData processResultData = new ProcessResultData();
		
		String noticeStatus = paramMap.getString("noticeStatus");
		
		try {
			announcementMngService.updateSuccessBidStatus(paramMap);

			if("재입찰".equals(noticeStatus)){
				announcementMngService.updateSuccessBidStatusForMybox(paramMap);
			}
			
			processResultData.setResultCodeType(ResultCodeType.SUCCESS);
			
		} catch (ProcessResultException pre) {
			processResultData.setResultCodeType(pre.getResultCodeType());
			processResultData.setCallback(JavaScriptUtil.historyBack());
		}
		
		return processResultHelper.send(model, processResultData);
	}
	
	/**
	 * 개찰결과 삭제
	 * @param request
	 * @param model
	 * @return
	 */
	@RequestMapping("/status/delete")
	public String successBidAnnouncementResultStatusDelete(HttpServletRequest request, Model model) {
		
		ParamMap paramMap = getParamMap(request);
		
		ProcessResultData processResultData = new ProcessResultData();
		
		try {
			//공고 개찰결과 초기화
			announcementMngService.deleteNoticeBaseResult(paramMap);
			
			//개찰참가업체 삭제
			announcementMngService.deleteJoinCompany(paramMap);
			
			//최종결과 삭제
			announcementMngService.deleteFinalResult(paramMap);

			
			processResultData.setResultCodeType(ResultCodeType.SUCCESS);
			
		} catch (ProcessResultException pre) {
			processResultData.setResultCodeType(pre.getResultCodeType());
			processResultData.setCallback(JavaScriptUtil.historyBack());
		}
		
		return processResultHelper.send(model, processResultData);
	}
	
	/**
	 * 낙찰 결과 엑셀 파일 분석
	 * 
	 * @param request
	 * @param model
	 * @return
	 */
	@RequestMapping("/parsing/excel")
	public String successBidAnnouncementResultParsing(HttpServletRequest request
			, Model model
			, MultipartFileParamMap paramMap
			, HttpServletResponse response ) throws IOException {
		
/*		ProcessResultData processResultData = new ProcessResultData();
		
		try {
			
*/			String tempId = "/" + System.currentTimeMillis() + ".xls";
			String path = documentRoot + tempUploadPath + tempId;
			
			File dir = new File(documentRoot + tempUploadPath);
			
			if (!dir.exists()) {
				dir.mkdirs();
			}
			
			logger.debug("documentRoot : " + documentRoot);
			logger.debug("tempUploadPath : " + tempUploadPath);
			logger.debug("tempId : " + tempId);
			logger.debug("path : " + path);
			
			File destFile = new File(path);
			MultipartFile file = paramMap.getMultipartFile("excel");
			
			file.transferTo(destFile);
			
			ResultDataMap excelMap = excelParsingHelper.getSuccessBidInfo(destFile);
			//model.addAttribute("data", excelParsingHelper.getSuccessBidInfo(destFile));
			model.addAttribute("data", excelMap);
			
			// 파싱 후 업로드 파일 삭제
			destFile.delete();
			
			


			// 공고 기본 정보 조회
			ResultDataMap noticeBase = announcementService.getNoticeBaseInfo(paramMap);
			ResultDataMap excelNoticeBase = (ResultDataMap) excelMap.get("noticeBase");
			if(excelNoticeBase.containsKey("basePrice")){
				noticeBase.put("basePrice", StringUtils.trim( StringUtils.replace(excelNoticeBase.getString("basePrice"), "원", "")));
			}
			if(excelNoticeBase.containsKey("prePrice")){
				noticeBase.put("prePrice", StringUtils.trim( StringUtils.replace(excelNoticeBase.getString("prePrice"), "원", "")));
			}
			if(excelNoticeBase.containsKey("lowLimit")){
				noticeBase.put("lowLimit", StringUtils.trim( StringUtils.replace(excelNoticeBase.getString("lowLimit"), "%", "")));
			}
			if(excelNoticeBase.containsKey("organReal")){
				noticeBase.put("organReal", excelNoticeBase.getString("organReal"));
			}
			
			model.addAttribute("noticeBase",noticeBase);

			// 공고 번호 재설정
			paramMap.put("noticeNumber", noticeBase.getString("noticeNumber"));
			
			// 발주기관 번호 설정
			paramMap.put("organKey", noticeBase.getInteger("noticeOrgan"));
			
			// 발주기관 정보 조회
			model.addAttribute("noticeOrgan", organizationService.getNoticeOrgan(paramMap));
			
			// 복수예가 정보 조회
			//model.addAttribute("prePrice", announcementService.getPrePrice(paramMap));
			ResultDataList prePriceList = (ResultDataList) excelMap.get("prePriceList");
			ResultDataMap prePrice = new ResultDataMap();
			
			int count = 1;
			for(ResultDataMap preprice : prePriceList){
				prePrice.put("price"+count,  StringUtils.trim( StringUtils.replace( preprice.getString("prePrice"), "원", "")) );
				count++;
			}
			model.addAttribute("prePrice", prePrice);
			
			// 참여 업체 목록 조회
			//model.addAttribute("joinCompanyList", announcementService.getJoinCompanyList(paramMap));
			
			ResultDataList joinCompanyList = (ResultDataList)excelMap.get("joinCompanyList");
		
			//rankList 만들기
			List<String> rankList = new ArrayList<String>();
			
			SimpleDateFormat fommatter = new SimpleDateFormat("yyyy-MM-dd HH:mm");
			for (ResultDataMap rank : joinCompanyList) {
				
				List<String> companyInfoList = new ArrayList<String>();
				// [0] 등급
				companyInfoList.add(rank.getString("bidGrade"));
				// [1] 사업자 번호
				companyInfoList.add(rank.getString("bizNumber"));
				// [2] 업체명
				companyInfoList.add(rank.getString("companyName"));
				// [3] 대표자명
				companyInfoList.add(rank.getString("companyCeo"));
				// [4] 투찰금액
				companyInfoList.add(rank.getString("bidPrice"));
				// [5] 예가대비 투찰율
				companyInfoList.add(rank.getString("trateByYega"));
				// [6] 추첨 번호
				companyInfoList.add(rank.getString("rotNumber"));
				
				if (StringUtils.isNotEmpty(rank.getString("bidDateTime"))) {
					Date date = (Date) rank.get("bidDateTime");
					
					String bidDateTime =  fommatter.format(date);
					rank.put("bidDateTime",bidDateTime);

					String[] tempBidDateArr = StringUtils.split(bidDateTime, "-");
					
					// [7] 투찰 연도
					companyInfoList.add(tempBidDateArr.length > 0 ? tempBidDateArr[0] : "");
					// [8] 투찰 월
					companyInfoList.add(tempBidDateArr.length > 1 ? tempBidDateArr[1] : "");
					// [9] 투찰 일 시간
					companyInfoList.add(tempBidDateArr.length > 2 ? tempBidDateArr[2] :"");
					
					if(tempBidDateArr.length > 0) rank.put("bidYear",tempBidDateArr[0]);
					if(tempBidDateArr.length > 1) rank.put("bidMonth",tempBidDateArr[1]);
					if(tempBidDateArr.length > 2) rank.put("bidDayTime",tempBidDateArr[2]);
					
				} else {
					
					// 날짜가 없으면 임의로 3개를 list에 추가 한다.
					// 더러운 구분자 방식이라 나중에 list를 join 해줘야 하므로 어쩔 수 없다...
					companyInfoList.add("");
					companyInfoList.add("");
					companyInfoList.add("");
					
				}
				
				// [10] 비고
				companyInfoList.add(rank.getString("etc"));
				
				// RankList에 등록 한다.
				rankList.add(StringUtils.join(companyInfoList, "|"));
			}

			
			paramMap.put("rankList", StringUtils.join(rankList, "\t"));			// 파라미터맵 설정
			model.addAttribute("joinCompanyList", joinCompanyList);
			model.addAttribute("paramMap", paramMap);
			
			/************************************************************************************************
			 * 기본 데이터 설정
			 ************************************************************************************************/
			// 하한율 목록
			model.addAttribute("lowLimitList", CodeConstants.LOW_LIMIT_LIST);
			
			return processResultHelper.send(model, "/admin/announcement/successBidAnnouncementForm");
			
			
		 
/*			
			//response.setContentType("application/json");
			processResultData.setResultCodeType(ResultCodeType.SUCCESS);
			
		} catch (ProcessResultException pre) {
			processResultData.setResultCodeType(pre.getResultCodeType());
			processResultData.setCallback(JavaScriptUtil.historyBack());
		} catch (IOException ie) {
			throw ie;
		}
		
		return processResultHelper.send(model, processResultData);
*/	}
}
