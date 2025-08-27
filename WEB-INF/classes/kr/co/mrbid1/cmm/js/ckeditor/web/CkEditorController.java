package kr.co.mrbid1.cmm.js.ckeditor.web;

import java.awt.image.BufferedImage;
import java.io.File;

import javax.imageio.ImageIO;
import javax.servlet.http.HttpServletRequest;

import org.apache.commons.lang.StringUtils;
import org.apache.commons.lang.math.RandomUtils;
import org.apache.commons.lang.time.DateFormatUtils;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.multipart.MultipartFile;

import anselm.core.collection.ParamMap;
import anselm.core.process.exception.ProcessSystemException;
import anselm.spring.mvc.controller.BasicAbstractController;

@Controller
@RequestMapping("/webcmm/ckeditor")
public class CkEditorController extends BasicAbstractController {
	
	private final String SEPARATOR = "/";
	
	/**
	 * 허용 확장자
	 */
	@Value("${ckeditor.image.allow.ext}")
	private String allowExt;
	
	/**
	 * 최대 파일 크기
	 */
	@Value("${ckeditor.image.allow.maxSize}")
	private Integer maxSize;
	
	/**
	 * 최대 넓이
	 */
	@Value("${ckeditor.image.allow.maxWidth}")
	private Integer maxWidth;
	
	/**
	 * 최대 높이
	 */
	@Value("${ckeditor.image.allow.maxHeight}")
	private Integer maxHeight;
	
	/**
	 * 이미지 저장 컨테이너 경로
	 */
	@Value("${ckeditor.image.path.system}")
	private String imagePathSystem;
	
	/**
	 * 이미지 저장 경로
	 */
	@Value("${ckeditor.image.path.prefix}")
	private String imagePathPrefix;
	
	/**
	 * 이미지 서버 URL
	 */
	@Value("${ckeditor.image.path.url}")
	private String imagePathUrl;
	
	/**
	 * 성공시 메시지
	 */
	@Value("${ckeditor.message.success}")
	private String successMessage;

//	@PostConstruct
//	public void init() {
//		allowExt = configuration.getString("ckeditor.image.allow.ext");
//		
//		maxSize = configuration.getInteger("ckeditor.image.allow.maxSize", 0);
//		maxWidth = configuration.getInteger("ckeditor.image.allow.maxWidth", 0);
//		maxHeight = configuration.getInteger("ckeditor.image.allow.maxHeight", 0);
//		
//		imagePathSystem = configuration.getString("ckeditor.image.path.system");
//		imagePathPrefix = configuration.getString("ckeditor.image.path.prefix");
//		imagePathUrl = configuration.getString("ckeditor.image.path.url");
//		
//		successMessage = configuration.getString("ckeditor.message.success");
//	}
	
	@RequestMapping("/imageUpload")
	public String imageUpload(HttpServletRequest request
			, @RequestParam("upload") MultipartFile upload
			, Model model) throws Exception {
		
		ParamMap paramMap = new ParamMap(request);
		
		String orginalFilename = upload.getOriginalFilename();
		String orginalExt = StringUtils.substring(orginalFilename, StringUtils.lastIndexOf(orginalFilename, ".") + 1);
		
		/*******************************************************************
		 * 이미지 검증
		 *******************************************************************/
		// 1. 확장자 체크
		String[] allowExtArr = StringUtils.split(allowExt, '|');
		
		boolean isAllowExt = false;
		
		for (String checkExt : allowExtArr) {
			if (StringUtils.equalsIgnoreCase(orginalExt, checkExt)) {
				isAllowExt = true;
			}
		}

		if (!isAllowExt) {
			throw new ProcessSystemException("허용되지 않은 확장자 입니다. [" + orginalFilename + "]");
		}
		
		// 2. 이미지 사이즈 체크
		if (maxSize != null && maxSize > 0 && upload.getSize() > maxSize) {
			throw new ProcessSystemException("파일 사이즈가 지정된 사이즈보다 더 큽니다. [maxSize : " + maxSize + ", imageSize : " + upload.getSize() + "]");
		}
		
		// 3. 이미지 넓이 체크
		if ((maxWidth != null && maxWidth > 0) || (maxHeight != null && maxHeight > 0)) {
			
			BufferedImage image = ImageIO.read(upload.getInputStream());
			
			if (maxWidth != null && maxWidth > 0 && image.getWidth() > maxWidth) {
				throw new ProcessSystemException("파일 넓이가 지정된 사이즈보다 더 큽니다. [maxWidth : " + maxWidth + ", imageWidht : " + image.getWidth() + "]");
			}
			
			if (maxHeight != null && maxHeight > 0 && image.getHeight() > maxHeight) {
				throw new ProcessSystemException("파일 높이가 지정된 사이즈보다 더 큽니다. [maxHeight : " + maxHeight + ", imageHeight : " + image.getHeight() + "]");
			}
		}
		
		/*******************************************************************
		 * 폴더 및 파일 생성
		 *******************************************************************/
		// 년/월 경로 조회
		long currentTimeMillis = System.currentTimeMillis();
		
		String year = DateFormatUtils.format(currentTimeMillis, "yyyy");
		String month = DateFormatUtils.format(currentTimeMillis, "MM");
		
		String imagePath = imagePathPrefix + SEPARATOR + year + SEPARATOR + month;
		String imageFullPath = imagePathSystem + imagePath;
		String imageFileName = DateFormatUtils.format(currentTimeMillis, "yyyyMMddHHmmss") + RandomUtils.nextInt(1000) + "." + orginalExt;
		String imageUrl = imagePathUrl + imagePath + SEPARATOR + imageFileName;
		
		File imageFolder = new File(imageFullPath);
		
		// 폴더가 없는 경우 생성
		if (!imageFolder.exists()) {
			imageFolder.mkdirs();
		}
		
		File targetImage = new File(imageFullPath + SEPARATOR + imageFileName);
		
		upload.transferTo(targetImage);
		
		/*******************************************************************
		 * 결과 전송
		 *******************************************************************/
		
		logger.debug("targetImage : " + targetImage);
		logger.debug("CKEditorFuncNum : " + paramMap.getInteger("CKEditorFuncNum"));
		logger.debug("imageUrl : " + imageUrl);
		logger.debug("message : " + successMessage);
		
		model.addAttribute("CKEditorFuncNum", paramMap.getInteger("CKEditorFuncNum"));
		model.addAttribute("imageUrl", imageUrl);
		model.addAttribute("message", successMessage);
		
		return processResultHelper.send(model, "/webcmm/common/support/ckEditorImageUploadResult");
	}
	
}
