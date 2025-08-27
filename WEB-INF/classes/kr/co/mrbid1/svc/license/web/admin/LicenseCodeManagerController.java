package kr.co.mrbid1.svc.license.web.admin;

import java.io.UnsupportedEncodingException;

import javax.annotation.Resource;
import javax.servlet.http.HttpServletRequest;

import org.apache.commons.lang.StringUtils;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.RequestMapping;











import egovframework.rte.ptl.mvc.tags.ui.pagination.PaginationInfo;
import anselm.core.collection.ParamMap;
import anselm.core.process.domain.ProcessResultData;
import anselm.core.process.exception.ProcessDataException;
import anselm.core.process.exception.ProcessResultException;
import anselm.core.process.type.ResultCodeType;
import anselm.core.util.JavaScriptUtil;
import kr.co.mrbid1.cmm.config.CodeConstants;
import kr.co.mrbid1.cmm.mvc.web.MrbidAbstarctController;
import kr.co.mrbid1.svc.announcement.service.AnnouncementService;
import kr.co.mrbid1.svc.license.service.LicenseCodeService;
import kr.co.mrbid1.svc.license.type.LicensePartType;

@Controller
@RequestMapping("/admin/code/license")
public class LicenseCodeManagerController extends MrbidAbstarctController {

	@Resource(name = "licenseCodeService")
	private LicenseCodeService licenseCodeService;
	
	/**
	 * 면허 관리 목록
	 * @param request
	 * @param model
	 * @param paramMap
	 * @return
	 */
	@RequestMapping("/list")
	public String getLicenseList(HttpServletRequest request, Model model ) {
		
		ParamMap paramMap = getParamMap(request);
		PaginationInfo paginationInfo = pageHelper.getPaginationInfo(paramMap);
		
		
		//구분 (시설, 용역, 구매)
		if(StringUtils.isBlank(paramMap.getString("searchPart"))){
			paramMap.put("searchPart", LicensePartType.facilities.getCode());
		}

		// 총 개수 설정
		paginationInfo.setTotalRecordCount(licenseCodeService.getLicenseListTotalCount(paramMap));

		model.addAttribute("resultList", licenseCodeService.getLicenseList(paramMap));
		// 페이지 정보
		model.addAttribute("paginationInfo", paginationInfo);
		// 페이지 사이즈 목록
		model.addAttribute("recordCountPerPageList", CodeConstants.RECORD_COUNT_PER_PAGE_LIST);
		
		// 파라미터맵 설정
		model.addAttribute("paramMap", paramMap);
		
		return processResultHelper.send(model, "/admin/code/licenseList");
	}
	
	@RequestMapping("/form")
	public String getLisense(HttpServletRequest request, Model model) {
		ParamMap paramMap = getParamMap(request);
		//구분 (시설, 용역, 구매)
		if(StringUtils.isBlank(paramMap.getString("searchPart"))){
			paramMap.put("searchPart", LicensePartType.facilities.getCode());
		}
		
		model.addAttribute("groupList", licenseCodeService.getLicenseGroupList(paramMap));
		if(StringUtils.isNotBlank(paramMap.getString("number"))){
			model.addAttribute("result", licenseCodeService.getLicense(paramMap));
		}
		// 파라미터맵 설정
		model.addAttribute("paramMap", paramMap);
		
		return processResultHelper.send(model, "/admin/code/ajax/licenseAjax");
	}
	
	@RequestMapping("/insert")
	public String insertLisense(HttpServletRequest request, Model model) {
		ParamMap paramMap = getParamMap(request);
	
		model.addAttribute("paramMap", paramMap);
		
		ProcessResultData processResultData = new ProcessResultData();
		
		try {
			licenseCodeService.insertLicense(paramMap);
			
			processResultData.setResultCodeType(ResultCodeType.SUCCESS);
			
		} catch (ProcessResultException pre) {
			processResultData.setResultCodeType(pre.getResultCodeType());
			processResultData.setCallback(JavaScriptUtil.historyBack());
		}
		
		return processResultHelper.send(model, processResultData);
		
	}
	@RequestMapping("/update")
	public String updateLisense(HttpServletRequest request, Model model) {
		ParamMap paramMap = getParamMap(request);
		
		model.addAttribute("paramMap", paramMap);
		
		ProcessResultData processResultData = new ProcessResultData();
		
		try {
			licenseCodeService.updateLisense(paramMap);
			
			processResultData.setResultCodeType(ResultCodeType.SUCCESS);
			
		} catch (ProcessResultException pre) {
			processResultData.setResultCodeType(pre.getResultCodeType());
			processResultData.setCallback(JavaScriptUtil.historyBack());
		}
		
		return processResultHelper.send(model, processResultData);
	}
	@RequestMapping("/delete")
	public String deleteLisense(HttpServletRequest request, Model model){
		
		ParamMap paramMap = getParamMap(request);
		model.addAttribute("paramMap", paramMap);
		
		ProcessResultData processResultData = new ProcessResultData();
		
		try {
			licenseCodeService.deleteLicense(paramMap);
			
			processResultData.setResultCodeType(ResultCodeType.SUCCESS);
			
		} catch (ProcessResultException pre) {
			processResultData.setResultCodeType(pre.getResultCodeType());
			processResultData.setCallback(JavaScriptUtil.historyBack());
		}
		
		return processResultHelper.send(model, processResultData);
	}

}
