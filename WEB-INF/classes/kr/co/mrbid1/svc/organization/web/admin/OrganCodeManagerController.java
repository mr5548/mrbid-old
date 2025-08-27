package kr.co.mrbid1.svc.organization.web.admin;

import javax.annotation.Resource;
import javax.servlet.http.HttpServletRequest;

import org.apache.commons.lang.StringUtils;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.RequestMapping;















import com.mysql.jdbc.exceptions.MySQLIntegrityConstraintViolationException;
import com.sun.net.ssl.internal.ssl.Debug;

import egovframework.rte.ptl.mvc.tags.ui.pagination.PaginationInfo;
import anselm.core.collection.ParamMap;
import anselm.core.process.domain.ProcessResultData;
import anselm.core.process.exception.ProcessDataDuplicateException;
import anselm.core.process.exception.ProcessDataException;
import anselm.core.process.exception.ProcessResultException;
import anselm.core.process.type.ResultCodeType;
import anselm.core.util.JavaScriptUtil;
import kr.co.mrbid1.cmm.config.CodeConstants;
import kr.co.mrbid1.cmm.mvc.web.MrbidAbstarctController;
import kr.co.mrbid1.svc.announcement.service.AnnouncementService;
import kr.co.mrbid1.svc.license.service.LicenseCodeService;
import kr.co.mrbid1.svc.license.type.LicensePartType;
import kr.co.mrbid1.svc.organization.service.OrganCodeService;

@Controller
@RequestMapping("/admin/code/organ")
public class OrganCodeManagerController extends MrbidAbstarctController {

	@Resource(name = "organCodeService")
	private OrganCodeService organCodeService;
	
	/**
	 * 발주처 관리 목록
	 * @param request
	 * @param model
	 * @param paramMap
	 * @return
	 */
	@RequestMapping("/list")
	public String getLicenseList(HttpServletRequest request, Model model ) {
		
		ParamMap paramMap = getParamMap(request);
	
		model.addAttribute("resultList", organCodeService.getOrganList(paramMap));
		
		// 파라미터맵 설정
		model.addAttribute("paramMap", paramMap);
		
		return processResultHelper.send(model, "/admin/code/organList");
	}
	
	@RequestMapping("/form")
	public String getLisense(HttpServletRequest request, Model model) {
		ParamMap paramMap = getParamMap(request);
		
		if(StringUtils.isNotBlank(paramMap.getString("idx"))){
			model.addAttribute("result", organCodeService.getOrgan(paramMap));
		}
		// 파라미터맵 설정
		model.addAttribute("paramMap", paramMap);
		
		return processResultHelper.send(model, "/admin/code/ajax/organAjax");
	}
	
	@RequestMapping("/insert")
	public String insertLisense(HttpServletRequest request, Model model) {
		ParamMap paramMap = getParamMap(request);
	
		model.addAttribute("paramMap", paramMap);
		
		ProcessResultData processResultData = new ProcessResultData();
		
		try {
			organCodeService.insertOrgan(paramMap);
			
			processResultData.setResultCodeType(ResultCodeType.SUCCESS);
			
		} catch (ProcessDataDuplicateException pre) {
			
			processResultData.setResultCodeType(pre.getResultCodeType());
			processResultData.setMessage(pre.getMessage());
			processResultData.setCallback(JavaScriptUtil.historyBack());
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
			organCodeService.updateOrgan(paramMap);
			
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
			organCodeService.deleteOrgan(paramMap);
			
			processResultData.setResultCodeType(ResultCodeType.SUCCESS);
			
		} catch (ProcessResultException pre) {
			processResultData.setResultCodeType(pre.getResultCodeType());
			processResultData.setCallback(JavaScriptUtil.historyBack());
		}
		
		return processResultHelper.send(model, processResultData);
	}

}
