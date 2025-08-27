package kr.co.mrbid1.cmm.mvc.web;

import java.util.ArrayList;
import java.util.List;

import javax.annotation.Resource;
import javax.servlet.http.HttpServletRequest;

import kr.co.mrbid1.cmm.code.domain.CommonCode;
import kr.co.mrbid1.cmm.config.CodeConstants;
import kr.co.mrbid1.cmm.config.Constants;
import kr.co.mrbid1.svc.common.helper.SelectBoxHelper;
import kr.co.mrbid1.svc.license.type.LicensePartType;

import org.apache.commons.lang.StringUtils;
import org.springframework.ui.Model;

import anselm.core.collection.ParamMap;
import anselm.egov.mvc.paging.helper.PageHelper;
import anselm.spring.mvc.controller.BasicAbstractController;

public abstract class MrbidAbstarctController extends BasicAbstractController {

	@Resource(name = "pageHelper")
	protected PageHelper pageHelper;

	@Resource(name = "selectBoxHelper")
	protected SelectBoxHelper selectBoxHelper;
	
	/**
	 * ParamMap 생성시 초기값이나 타입 재정의를 하기 위한 기능
	 * 
	 * @param request
	 * @return
	 */
	protected ParamMap getParamMap(HttpServletRequest request) {
		ParamMap paramMap = new ParamMap(request);
		
		if (!paramMap.containsKey("pageIndex")) {
			paramMap.put("pageIndex", 1);
		}
		
		if (!paramMap.containsKey("recordCountPerPage")) {
			paramMap.put("recordCountPerPage", Constants.RECORD_COUNT_PER_PAGE_DEFAULT);
		}
		
		paramMap.put("countYN", ""); 
		
		return paramMap;
	}

	/**
	 * 공고와 관련된 검색 Combo 목록을 Model에 세팅 해준다.
	 * 
	 * @param paramMap
	 * @param model
	 */
	protected void setAnnouncementSearchComboList(ParamMap paramMap, Model model) {
		setAnnouncementSearchComboList(paramMap, model, "local1");
	}
	
	/**
	 * 공고와 관련된 검색 Combo 목록을 Model에 세팅 해준다.
	 * 
	 * - 페이지 사이즈 목록 : recordCountPerPageList
	 * - 발주처 목록 : organList
	 * - 종목 목록 : licenseList
	 * - 지역1 목록 : local1List
	 * - 지역2 목록 : local2List
	 * 
	 * @param paramMap
	 * @param model
	 */
	@SuppressWarnings("null")
	protected void setAnnouncementSearchComboList(ParamMap paramMap, Model model, String local1Key) {

		// 분석담당자 목록
		List<CommonCode> analysisManagerList = selectBoxHelper.getAnalysisManagerList();
		analysisManagerList.add(0, new CommonCode("", "전체"));
		model.addAttribute("analysisManagerList", analysisManagerList);
		
		// 영업담당자 목록
		List<CommonCode> businessManagerList = selectBoxHelper.getBusinessManagerList();
		businessManagerList.add(0, new CommonCode("", "전체"));
		model.addAttribute("businessManagerList", businessManagerList);
		
		// 페이지 사이즈 목록
		model.addAttribute("recordCountPerPageList", CodeConstants.RECORD_COUNT_PER_PAGE_LIST);
		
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
		if (StringUtils.isNotEmpty(paramMap.getString(local1Key))) {

			String sido = StringUtils.substring(paramMap.getString(local1Key), 0, 2);
			
			// 전국이 아닌 경우
			if (!StringUtils.equals(sido, "00")) {

				// 지역2 목록
				List<CommonCode> local2List = selectBoxHelper.getLocalSigunguList2(sido);
				local2List.add(0, new CommonCode("", "전체"));
				model.addAttribute("local2List", local2List);
			}
		}
		
		//전국-관내까지 검색
		List<CommonCode> localCodeList= new ArrayList<CommonCode>();
		localCodeList.add(0, new CommonCode("", "전체"));
		localCodeList.add(1, new CommonCode("1", "전국"));
		localCodeList.add(2, new CommonCode("2", "도내"));
		localCodeList.add(3, new CommonCode("3", "관내"));
		model.addAttribute("localCodeList", localCodeList);
		
	}
	
}
