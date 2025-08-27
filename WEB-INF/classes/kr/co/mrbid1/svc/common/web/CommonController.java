package kr.co.mrbid1.svc.common.web;

import javax.annotation.Resource;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import kr.co.mrbid1.cmm.mvc.web.MrbidAbstarctController;
import kr.co.mrbid1.svc.common.helper.SelectBoxHelper;
import kr.co.mrbid1.svc.license.service.LicenseService;
import kr.co.mrbid1.svc.util.FileUtil;

import org.apache.commons.lang.StringUtils;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;

import anselm.core.collection.ParamMap;
import anselm.core.process.type.ResultCodeType;

@Controller
@RequestMapping("/common")
public class CommonController extends MrbidAbstarctController {
    //private static final Logger LOG = LogManager.getLogger(CommonController.class);
	
	@Value("${system.documentRoot}")
	private String documentRoot;
	
	@Value("${global.path.upload}")
	private String baseDirectory;
	
	@Resource(name = "selectBoxHelper")
	private SelectBoxHelper selectBoxHelper;

	@Resource(name = "licenseService")
	private LicenseService licenseService; 
	
	/**
	 * 시도 목록 조회
	 * 
	 * @param request
	 * @param model
	 * @return
	 */
	@RequestMapping("/code/local/sido")
	public String getLocalSidoList(HttpServletRequest request, Model model) {
		
		model.addAttribute("sidoList", selectBoxHelper.getLocalSidoList());
		
		return processResultHelper.send(model, ResultCodeType.SUCCESS);
	}
    
    /**
     * 시군구 목록 조회
     * 
     * @param request
     * @param model
     * @return
     */
    @RequestMapping("/code/local/sigungu")
    public String getLocalSigunguList(HttpServletRequest request, Model model) {
    	
    	ParamMap paramMap = getParamMap(request);
    	
    	String sido = paramMap.getString("sido");
    	
    	model.addAttribute("sigunguList", selectBoxHelper.getLocalSigunguList(sido));
    	
    	return processResultHelper.send(model, ResultCodeType.SUCCESS);
    }
    
    /**
     * 시군구 목록 조회
     * 
     * @param request
     * @param model
     * @return
     */
    @RequestMapping("/code/local/sigungu2")
    public String getLocalSigunguList2(HttpServletRequest request, Model model) {
    	
    	ParamMap paramMap = getParamMap(request);
    	
    	String sido = paramMap.getString("sido");
    	
    	model.addAttribute("sigunguList", selectBoxHelper.getLocalSigunguList2(sido));
    	
    	return processResultHelper.send(model, ResultCodeType.SUCCESS);
    }
    
    /**
     * 지역 검색
     * 
     * @param request
     * @param model
     * @return
     */
    @RequestMapping("/code/local/search")
    public String getSearchLocalList(HttpServletRequest request, Model model) {
    	
    	ParamMap paramMap = getParamMap(request);
    	
    	String local = paramMap.getString("local");
    	
    	model.addAttribute("localList", selectBoxHelper.getLocal2SimpleList(local));
    	
    	return processResultHelper.send(model, ResultCodeType.SUCCESS);
    }
    
    /**
     * 지역 검색 입찰공고 버전
     * 
     * @param request
     * @param model
     * @return
     */
    @RequestMapping("/code/local/searchByBidding")
    public String getSearchLocalListByBidding(HttpServletRequest request, Model model) {
    	
    	ParamMap paramMap = getParamMap(request);
    	
    	String local = paramMap.getString("local");
    	
    	model.addAttribute("localList", selectBoxHelper.getLocal2SimpleListByBidding(local));
    	
    	return processResultHelper.send(model, ResultCodeType.SUCCESS);
    }
    
    
    /**
     * @param request
     * @param model
     * @return
     */
    @RequestMapping("/code/license/category")
    public String getLicenseCategoryList(HttpServletRequest request, Model model) {
    	
    	ParamMap paramMap = getParamMap(request);

    	model.addAttribute("licenseCategoryList", licenseService.getLicenseCategoryList(paramMap));
    	
    	return processResultHelper.send(model, ResultCodeType.SUCCESS);
    }
    

    /**
     * @param request
     * @param model
     * @return
     */
    @RequestMapping("/code/license/search")
    public String getSearchLicenseList(HttpServletRequest request, Model model) {
    	
    	ParamMap paramMap = getParamMap(request);

    	model.addAttribute("searchLicenseList", licenseService.getSearchLicenseList(paramMap));
    	
    	return processResultHelper.send(model, ResultCodeType.SUCCESS);
    }
    
    /**
     * @param request
     * @param model
     * @return
     */
    @RequestMapping("/code/license/detail")
    public String getLicenseListByCategory(HttpServletRequest request, Model model) {
    	
    	ParamMap paramMap = getParamMap(request);

    	model.addAttribute("licenseList", licenseService.getLicenseListByCategory(paramMap));
    	
    	return processResultHelper.send(model, ResultCodeType.SUCCESS);
    }
    
    @RequestMapping("/download")
    public String downloadFile(HttpServletRequest request
    		, HttpServletResponse response
    		, Model model
    		, @RequestParam String filePath
    		, @RequestParam String fileName) {

    	if (StringUtils.contains(filePath, "..")) {
        	return processResultHelper.send(model, ResultCodeType.ERROR_PERMISSION_ACCESS);
    	}
    	
    	String fullPath = documentRoot + filePath;
    	
    	logger.debug("[DOWNLOAD INFO]");
    	logger.debug("filePath : " + filePath);
    	logger.debug("fileName : " + fileName);
    	logger.debug("fullPath : " + fullPath);
    	
		try {
			FileUtil.downloadDelete(request, response, fullPath, fileName, false, "UTF-8");
		} catch (Exception e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
		
		return null;
    }
}
