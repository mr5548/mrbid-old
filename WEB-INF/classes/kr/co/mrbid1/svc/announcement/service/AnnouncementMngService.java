package kr.co.mrbid1.svc.announcement.service;

import java.io.File;
import java.sql.Timestamp;
import java.util.ArrayList;
import java.util.List;

import javax.annotation.Resource;

import kr.co.mrbid1.cmm.mvc.service.MrbidAbstractService;
import kr.co.mrbid1.cmm.security.helper.LoginUserHelper;
import kr.co.mrbid1.svc.announcement.helper.AnnouncementHelper;

import org.apache.commons.collections.CollectionUtils;
import org.apache.commons.lang.StringUtils;
import org.apache.commons.lang.math.NumberUtils;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Propagation;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.web.multipart.MultipartFile;

import anselm.core.collection.ParamMap;
import anselm.core.collection.ResultDataList;
import anselm.core.collection.ResultDataMap;
import anselm.core.process.exception.ProcessDataEmptyException;
import anselm.core.util.DateUtil;
import anselm.core.util.TypeUtil;
import anselm.spring.mvc.collection.MultipartFileParamMap;
import anselm.spring.mvc.file.domain.FileUploadResult;
import anselm.spring.mvc.file.domain.MultiFileUploadResult;
import anselm.spring.mvc.file.helper.FileUploadHelper;

@Service("announcementMngService")
public class AnnouncementMngService extends MrbidAbstractService {

	@Value("${system.documentRoot}")
	private String documentRoot;
	
	@Resource(name = "announcementHelper")
	private AnnouncementHelper announcementHelper;

	/**
	 * 파일 저장 경로
	 */
	@Value("${global.path.upload.announcement}")
	private String uploadPath;
	
	@Resource(name = "loginUserHelper")
	private LoginUserHelper loginUserHelper;
	
	@Resource(name = "fileUploadHelper")
	private FileUploadHelper fileUploadHelper;
	
	/**
	 * 공고 번호 중복 확인
	 * 
	 * @param paramMap
	 * @return
	 */
	public boolean isDuplicationNoticeNumber(ParamMap paramMap) {
		Integer cnt = mrbidSql.count("Announcement.getNoticeListTotalCountByNoticeNumber", paramMap); 
		
		return cnt != null && cnt > 0;
	}
	
	public int getNoticeChasu(ParamMap paramMap) {
		Integer chasu = mrbidSql.count("Announcement.getNoticeChasu", paramMap); 
		
		return chasu;
	}
	
	/**
	 * API 기초금액 변경된 경우 공고 기초금액 수정 확인
	 * @param paramMap
	 * @return
	 */
	public boolean isBasePriceUpdate(ParamMap paramMap) {
		Integer cnt = mrbidSql.count("Api.isBasePriceUpdate", paramMap); 
		
		return cnt != null && cnt > 0;
	}
	
	/**
	 * 최종낙찰정보 중복 확인
	 * @param paramMap
	 * @return
	 */
	public boolean isDuplicationNoticeFinal(ParamMap paramMap) {
		Integer cnt = mrbidSql.count("Announcement.isDuplicationNoticeFinal", paramMap); 
		
		return cnt != null && cnt > 0;
	}
	
	/**
	 * 공고 등록 번호 확인
	 * @param paramMap
	 * @return
	 */
	public String getNoticeNumber(ParamMap paramMap) {
		ResultDataMap noticeBase = mrbidSql.one("Announcement.getNoticeNumber", paramMap);
		return noticeBase.getString("number");
	}
	
	public ResultDataMap getNoticeInfo(ParamMap paramMap) {
		ResultDataMap noticeBase = mrbidSql.one("Announcement.getNoticeNumber", paramMap);
		return noticeBase;
	}
	
	/**
	 * 입찰 공고 정보 등록
	 * 
	 * @param paramMap
	 * @return
	 */
	@Transactional(propagation=Propagation.REQUIRED)
	public void insertBiddingInfo(ParamMap paramMap) {
		
		// 현재 시간 설정
		Long currentTimeSeconds = DateUtil.currentTimeSeconds();
		paramMap.put("inputTime", currentTimeSeconds);
		paramMap.put("updateTime", currentTimeSeconds);
		
		String noticeLowLimit = paramMap.getString("noticeLowLimit");
		Integer perLowLimit = paramMap.getInteger("perLowLimit");
		Integer perHighLimit = paramMap.getInteger("perHighLimit");
		Long basePrice = paramMap.getLong("basePrice");

		// 검수자명 설정
		ResultDataMap adminStaff = loginUserHelper.getAdminStaffInfo();
		paramMap.put("anaAdminName", adminStaff.getString("name"));
		
		/********************************************************
		 * 2. 공고 기본 정보 등록
		 ********************************************************/
		mrbidSql.insert("AnnouncementMng.insertNoticeBase", paramMap);

		Integer number = paramMap.getInteger("number");
		
		/********************************************************
		 * 1. 공고 이력 등록
		 ********************************************************/
		insertNoticeCheckHistory(number, noticeLowLimit, perLowLimit, perHighLimit, basePrice);
		
		// 공고 고유 번호 설정
		// - 연관 테이블들이 공고 일련번호를 keyBaseTable로 관리중
		paramMap.put("keyBaseTable", paramMap.getInteger("number"));

		/********************************************************
		 * 3. 복수 예가 등록
		 ********************************************************/
		// 복수예가를 입력한 경우 복수 예가 등록
		// - 현재는 기준을 1번 복수예가의 등록 여부로만 식별
		//   추후 상황에 따라 추가적인 validation 등록 필요
		if (StringUtils.isNotEmpty(paramMap.getString("price1"))) {
			mrbidSql.insert("AnnouncementMng.insertPrePrice", paramMap);
		}

		/********************************************************
		 * 4. 제한 면허 등록
		 ********************************************************/
		// 제한 면허를 설정한 경우에만 제한 면허 등록
		List<String> licenseCodeList = paramMap.getStringList("licenseCode");
		
		if (CollectionUtils.isNotEmpty(licenseCodeList)) {
			for (String licenseCode : licenseCodeList) {
				
				ParamMap licenseCodeMap = new ParamMap();
				
				licenseCodeMap.put("keyBaseTable", paramMap.getInteger("number"));
				licenseCodeMap.put("code", licenseCode);
				
				mrbidSql.insert("AnnouncementMng.insertNoticeLicense", licenseCodeMap);
			}
		}

		/********************************************************
		 * 5. 제한 지역 등록
		 ********************************************************/
		// 제한 지역을 설정한 경우에만 제한 지역 등록
		List<String> localCodeList = paramMap.getStringList("localCode");
		
		if (CollectionUtils.isNotEmpty(localCodeList)) {
			for (String localCode : localCodeList) {
				
				ParamMap localCodeMap = new ParamMap();
				
				localCodeMap.put("keyBaseTable", paramMap.getInteger("number"));
				localCodeMap.put("code1", StringUtils.substring(localCode, 0, 2));
				
				if (!StringUtils.endsWith(localCode, "00")) {
					localCodeMap.put("code2", StringUtils.substring(localCode, 2));
				}

				mrbidSql.insert("AnnouncementMng.insertNoticeLocal", localCodeMap);
			}
		}

		/********************************************************
		 * 6. 공고 원문 등록
		 ********************************************************/
		// 공고원문은 현재 사용하지 않은 (view만 가능)
//		if (StringUtils.isNotEmpty(paramMap.getString("contents"))) {
//			mrbidSql.insert("AnnouncementMng.insertNoticeDetailManual", paramMap);
//		}

		/********************************************************
		 * 7. 공고 원문 추가 등록
		 ********************************************************/
		if (StringUtils.isNotEmpty(paramMap.getString("originalText"))) {
			mrbidSql.insert("AnnouncementMng.insertNoticeOriginal", paramMap);
		}

		/********************************************************
		 * 8. 공고 파일 등록
		 ********************************************************/
		// 신규 파일이 있으면 신규 파일 등록 처리
		if (paramMap instanceof MultipartFileParamMap) {
			List<MultipartFile> files = ((MultipartFileParamMap)paramMap).getMultipartFileList("files");
			
			MultiFileUploadResult multiFileUploadResult = fileUploadHelper.upload(files, uploadPath);
			List<FileUploadResult> fileUploadResults = multiFileUploadResult.getFileUploadResults();
			
			if (fileUploadResults != null) {
				
				for (FileUploadResult fileUploadResult : fileUploadResults) {
					
//					if (fileUploadResult.isSuccess()) {
						ParamMap fileParamMap = new ParamMap();
						fileParamMap.put("keyBaseTable", number);
						fileParamMap.put("noticePart", "0");
						fileParamMap.put("filePath", fileUploadResult.getFilePath());
						fileParamMap.put("fileName", fileUploadResult.getOriginalFilename());
						
						mrbidSql.insert("AnnouncementMng.insertNoticeFile", fileParamMap);
//					}
					
				}
			}
		}
	}
	
	/**
	 * api > 최종낙찰 정보
	 * @param paramMap
	 */
	@Transactional(propagation=Propagation.REQUIRED)
	public int insertNoticeBaseFinal(ParamMap paramMap){
		int returnVal = mrbidSql.insert("AnnouncementMng.insertNoticeBaseFinal", paramMap);
		return returnVal;
	}

	/**
	 * 입찰 공고 정보 수정
	 * 
	 * @param paramMap
	 * @return
	 */
	@Transactional(propagation=Propagation.REQUIRED)
	public void updateBiddingInfo(ParamMap paramMap) {

		Integer number = paramMap.getInteger("number");
		String noticeLowLimit = paramMap.getString("noticeLowLimit");
		Integer perLowLimit = paramMap.getInteger("perLowLimit");
		Integer perHighLimit = paramMap.getInteger("perHighLimit");
		Long basePrice = paramMap.getLong("basePrice");

		logger.debug("paramMap : " + paramMap);
		logger.debug("perLowLimit : " + perLowLimit);
		logger.debug("perLowLimit I : " + paramMap.getInteger("perLowLimit"));
		logger.debug("perLowLimit S : " + paramMap.getString("perLowLimit"));
		logger.debug("basePrice : " + basePrice);
		
		// 공고 고유 번호 설정
		// - 연관 테이블들이 공고 일련번호를 keyBaseTable로 관리중
		paramMap.put("keyBaseTable", paramMap.getInteger("number"));

		// 검수자명 설정
		ResultDataMap adminStaff = loginUserHelper.getAdminStaffInfo();
		if((paramMap.getString("anaAdminName")).equals("server")){
			//서버에서 등록된 정보는 검수자 변경 못하게 할것. 구분이 필요함
			paramMap.put("anaAdminName", "server");
		}else{
			paramMap.put("anaAdminName", adminStaff.getString("name"));
		}
		
		
		/********************************************************
		 * 1. 공고 이력 등록
		 ********************************************************/
		insertNoticeCheckHistory(number, noticeLowLimit, perLowLimit, perHighLimit, basePrice);
		
		/********************************************************
		 * 2. 공고 기본 정보 수정
		 ********************************************************/
		mrbidSql.update("AnnouncementMng.updateNoticeBase", paramMap);

		/********************************************************
		 * 3. 복수 예가 수정
		 ********************************************************/
		// 복수예가를 입력한 경우 복수 예가 등록
		// - 현재는 기준을 1번 복수예가의 등록 여부로만 식별
		//   추후 상황에 따라 추가적인 validation 등록 필요
		if (StringUtils.isNotEmpty(paramMap.getString("price1"))) {
			// 기존에 등록한 복수 예가가 있으면 업데이트
			if (mrbidSql.count("Announcement.getPrePriceTotalCountByNoticeNumber", paramMap) > 0) {
				mrbidSql.update("AnnouncementMng.updatePrePrice", paramMap);
			} else {
				mrbidSql.update("AnnouncementMng.insertPrePrice", paramMap);
			}
		} else {
			mrbidSql.delete("AnnouncementMng.deletePrePrice", paramMap);
		}

		/********************************************************
		 * 4. 제한 면허 수정
		 ********************************************************/
		// 기존 제한 면허 정보 삭제
		mrbidSql.delete("AnnouncementMng.deleteNoticeLicense", paramMap);

		// 제한 면허를 설정한 경우에만 제한 면허 등록
		List<String> licenseCodeList = paramMap.getStringList("licenseCode");
		if (CollectionUtils.isNotEmpty(licenseCodeList)) {
			for (String licenseCode : licenseCodeList) {
				
				ParamMap licenseCodeMap = new ParamMap();
				
				licenseCodeMap.put("keyBaseTable", paramMap.getInteger("number"));
				licenseCodeMap.put("code", licenseCode);
				
				mrbidSql.insert("AnnouncementMng.insertNoticeLicense", licenseCodeMap);
			}
		}

		/********************************************************
		 * 5. 제한 지역 수정
		 ********************************************************/
		// 기존 제한 지역 정보 삭제
		mrbidSql.delete("AnnouncementMng.deleteNoticeLocal", paramMap);

		// 제한 지역을 설정한 경우에만 제한 지역 등록
		List<String> localCodeList = paramMap.getStringList("localCode");
		if (CollectionUtils.isNotEmpty(localCodeList)) {
			for (String localCode : localCodeList) {
				logger.debug("localCode = "+localCode);
				
				ParamMap localCodeMap = new ParamMap();
				localCode = StringUtils.leftPad(localCode, 4, "0");
				logger.debug("localCode leftPad= "+localCode);
				
				localCodeMap.put("keyBaseTable", paramMap.getInteger("number"));
				localCodeMap.put("code1", StringUtils.substring(localCode, 0, 2));
				
				if (!StringUtils.endsWith(localCode, "00")) {
					localCodeMap.put("code2", StringUtils.substring(localCode, 2));
				}

				mrbidSql.insert("AnnouncementMng.insertNoticeLocal", localCodeMap);
			}
		}

		/********************************************************
		 * 6. 공고 원문 수정
		 ********************************************************/
		// 공고원문은 현재 사용하지 않은 (view만 가능)
//		ResultDataMap noticeOriginal = mrbidSql.one("Announcement.getNoticeOriginal", paramMap);
//		
//		if (noticeOriginal == null) {
//			mrbidSql.update("AnnouncementMng.updateNoticeDetailManual", paramMap);
//		}

		/********************************************************
		 * 7. 공고 원문 추가 수정
		 ********************************************************/
		ResultDataMap noticeOriginal = mrbidSql.one("Announcement.getNoticeOriginal", paramMap);
		
		if (noticeOriginal == null) {
			if (StringUtils.isNotEmpty(paramMap.getString("originalText"))) {
				mrbidSql.insert("AnnouncementMng.insertNoticeOriginal", paramMap);
			}
		} else {
			mrbidSql.insert("AnnouncementMng.updateNoticeOriginal", paramMap);
		}

		/********************************************************
		 * 8. 공고 파일 수정
		 ********************************************************/
		// 기존 파일 삭제건이 있으면 파일 삭제 처리
		List<String> delFilePathList = paramMap.getStringList("delFilePath");
		
		if (delFilePathList != null && delFilePathList.size() > 0) {

			paramMap.setParameter("filePathList", delFilePathList);
			ResultDataList fileList = mrbidSql.list("Announcement.getNoticeFileList", paramMap);
			
			if (fileList != null && fileList.size() > 0) {
				
				// 시스템 파일 삭제
				for (ResultDataMap fileInfo : fileList) {
					
					String delFilePath = documentRoot + uploadPath + fileInfo.getString("filePath");
					
					logger.debug("delFilePath : " + delFilePath);
					
					File file = new File(delFilePath);
					if (file.exists()) {
						file.delete();
					}
				}
				
				paramMap.setParameter("delFilePathList", delFilePathList);
				
				mrbidSql.delete("AnnouncementMng.deleteNoticeFileByFilePathList", paramMap);
			}
			
		}
		
		// 신규 파일이 있으면 신규 파일 등록 처리
		if (paramMap instanceof MultipartFileParamMap) {
			List<MultipartFile> files = ((MultipartFileParamMap)paramMap).getMultipartFileList("files");
			
			MultiFileUploadResult multiFileUploadResult = fileUploadHelper.upload(files, uploadPath);
			List<FileUploadResult> fileUploadResults = multiFileUploadResult.getFileUploadResults();
			
			if (fileUploadResults != null) {
				
				for (FileUploadResult fileUploadResult : fileUploadResults) {
					
//					if (fileUploadResult.isSuccess()) {
						ParamMap fileParamMap = new ParamMap();
						fileParamMap.put("keyBaseTable", number);
						fileParamMap.put("noticePart", "0");
						fileParamMap.put("filePath", fileUploadResult.getFilePath());
						fileParamMap.put("fileName", fileUploadResult.getOriginalFilename());
						
						mrbidSql.insert("AnnouncementMng.insertNoticeFile", fileParamMap);
//					}
					
				}
			}
		}

		/********************************************************
		 * 9. 기본 공고 수정
		 ********************************************************/
		String noticeNumber = paramMap.getString("noticeNumber");
		Integer defaultNotice = paramMap.getInteger("defaultNotice");
		
		if (defaultNotice != null) {
			
			ParamMap isCurrentParamMap = new ParamMap();
			isCurrentParamMap.put("noticeNumber", noticeNumber);
			isCurrentParamMap.put("number", defaultNotice);
			
			mrbidSql.update("AnnouncementMng.updateIsCurrent", isCurrentParamMap);
		}
		
	}
	
	/**
	 * 취소공고일때 입찰 공고 정보 수정 API
	 * 
	 * @param paramMap
	 * @return
	 */
	@Transactional(propagation=Propagation.REQUIRED)
	public void updateBiddingInfoAPI(ParamMap paramMap) {
		// 검수자명 설정
		paramMap.put("anaAdminName", "server");
		
		// 수정 대상 공고 정보 조회
		ResultDataMap noticeBase = mrbidSql.one("Announcement.getNoticeNumber", paramMap);

		if (noticeBase.getInteger("number") != null) {
			paramMap.setParameter("number",noticeBase.getInteger("number"));
			/********************************************************
			 * 공고 기본 정보 수정
			 ********************************************************/
			mrbidSql.update("AnnouncementMng.updateNoticeBaseNoticeType", paramMap);
			
			//국방부 공고 원데이터 이관 완료 처리
			paramMap.setParameter("webYN","Y");
			updateBidPblancInfoServiceWeb(paramMap);
		}
	}

	/**
	 * 입찰 공고 정보 삭제
	 * 
	 * @param paramMap
	 * @return
	 */
	@Transactional(propagation=Propagation.REQUIRED)
	public void deleteBiddingInfo(ParamMap paramMap) {

		logger.debug("delete bidding info");
		
		// 삭제 대상 공고 정보 조회
		ResultDataMap noticeBase = mrbidSql.one("Announcement.getNoticeBase", paramMap);

		if (noticeBase.getInteger("number") == null) {
			throw new ProcessDataEmptyException("선택된 공고가 없습니다.");
		}
		
		logger.debug("noticeBase : " + noticeBase);

		Integer number = noticeBase.getInteger("number");
		Integer perLowLimit = noticeBase.getInteger("perLowLimit");
		Integer perHighLimit = noticeBase.getInteger("perHighLimit");
		Long basePrice = noticeBase.getLong("basePrice");

		logger.debug("perLowLimit : " + perLowLimit);
		logger.debug("perLowLimit : " + noticeBase.getString("perLowLimit"));
		logger.debug("perHighLimit : " + perHighLimit);
		logger.debug("perHighLimit : " + noticeBase.getString("perHighLimit"));
		
		paramMap.setParameter("keyBaseTable", number);
		
		/********************************************************
		 * 1. 공고 이력 삭제
		 ********************************************************/
		logger.debug("insertNoticeCheckHistory");
		insertNoticeCheckHistory(number, "삭제", perLowLimit, perHighLimit, basePrice);
		
		/********************************************************
		 * 2. 공고 기본 정보 삭제
		 ********************************************************/
		mrbidSql.delete("AnnouncementMng.deleteNoticeBase", paramMap);

		/********************************************************
		 * 3. 복수 예가 삭제
		 ********************************************************/
		mrbidSql.delete("AnnouncementMng.deletePrePrice", paramMap);

		/********************************************************
		 * 4. 제한 면허 삭제
		 ********************************************************/
		mrbidSql.delete("AnnouncementMng.deleteNoticeLicense", paramMap);

		/********************************************************
		 * 5. 제한 지역 삭제
		 ********************************************************/
		mrbidSql.delete("AnnouncementMng.deleteNoticeLocal", paramMap);

		/********************************************************
		 * 6. 공고 원문 삭제
		 ********************************************************/
		mrbidSql.delete("AnnouncementMng.deleteNoticeDetailManual", paramMap);

		/********************************************************
		 * 7. 공고 원문 추가 삭제
		 ********************************************************/
		mrbidSql.delete("AnnouncementMng.deleteNoticeOriginal", paramMap);

		/********************************************************
		 * 8. 공고 파일 삭제
		 ********************************************************/
		ResultDataList fileList = mrbidSql.list("Announcement.getNoticeFileList", paramMap);
		
		if (fileList != null && fileList.size() > 0) {
			
			for (ResultDataMap fileMap : fileList) {
				
				File file = new File(fileMap.getString("filePath"));
				
				if (file.exists()) {
					file.delete();
				}
			}
			
			mrbidSql.delete("AnnouncementMng.deleteNoticeFileAll", paramMap);
		}
		
	}

	/**
	 * 입찰 공고 정보 수정
	 * 
	 * @param paramMap
	 * @return
	 */
	@Transactional(propagation=Propagation.REQUIRED)
	public void updateSuccessBidInfo(ParamMap paramMap) {

		/********************************************************
		 * 1. 공고 기본 정보 조회
		 ********************************************************/
		ResultDataMap noticeBase = mrbidSql.one("Announcement.getNoticeBase", paramMap);
		
		String noticeNumber = noticeBase.getString("noticeNumber");
		noticeBase.put("prePrice", paramMap.get("prePrice"));
		noticeBase.put("basePrice", paramMap.get("basePrice"));
		
		//한국도로공사 기초금액 재설정
		if("한국도로공사".equals(paramMap.get("orderName")) && StringUtils.isNotEmpty(paramMap.getString("BasePrice"))){
			paramMap.setParameter("prePrice",paramMap.get("PrePrice"));
			paramMap.setParameter("basePrice",paramMap.get("BasePrice"));
			noticeBase.put("basePrice", paramMap.get("BasePrice"));
		}
		
		// 입찰 공고 번호 세팅
		paramMap.put("noticeNumber", noticeNumber);
		
		// 결과 완료
		paramMap.put("isResult", "Y");
		
		if(StringUtils.isEmpty(paramMap.getString("anaAdminName"))){
			// 검수자명 설정
			ResultDataMap adminStaff = loginUserHelper.getAdminStaffInfo();
			paramMap.put("anaAdminName", adminStaff.getString("name"));
		}
		
		logger.debug("noticeNumber : " + noticeNumber);
		
		//유찰,재입찰 처리
		String noticeStatus = paramMap.getString("resultKey");
    	if("유찰".equals(noticeStatus)||"재입찰".equals(noticeStatus)){
    		if(!"Y".equals(paramMap.getParameter("debug"))){
    			paramMap.setParameter("noticeStatus",noticeStatus);
        		updateSuccessBidStatus(paramMap);
        		if("재입찰".equals(noticeStatus)){
    				updateSuccessBidStatusForMybox(paramMap);
    			}
    		}
    	}else{
			/********************************************************
			 * 2. 참여 업체 파싱
			 ********************************************************/
			
			List<ParamMap> tCompanyNumberPosition = new ArrayList<ParamMap>();
			String companyName = null; // 1순위 업체 회사명
			String resultPrice = null; // 1순위 업체 투찰가
			String companyNumber = null; // 1순위 업체 사업자 번호
			String bossName = null; // 1순위 업체 사장 이름
			Integer totalJoiner = null;
			
			if(StringUtils.isNotBlank(paramMap.getString("rankList"))){
				
				ResultDataList joinCompany = announcementHelper.decodeRankList(noticeBase, paramMap.getString("rankList"));	
				totalJoiner = joinCompany.size();
				paramMap.put("totalJoiner", totalJoiner); // 참여업체수
				for( ResultDataMap rank: joinCompany){
					if(NumberUtils.isNumber(rank.getString("bidGrade"))){
						int position = rank.getInteger("bidGrade");
						if(position>0 && position< 6){
							//5순위까지 TCompany_Number_positon에 저장하기 위해
							if(StringUtils.isBlank(rank.getString("bizNumber")) || !NumberUtils.isNumber(rank.getString("bizNumber"))){
								if(StringUtils.isNotBlank(rank.getString("companyName")) && StringUtils.isNotBlank(rank.getString("companyCeo"))){
									//사업자 번호가 없을 경우 회원사 table에 업체명 & 대표자명 같은 업체 있는지 확인
									ResultDataMap checkMyCompany = mrbidSql.one("Member.checkMyCompany", rank);
									if(checkMyCompany != null && StringUtils.isNotBlank(checkMyCompany.getString("mpBusyNum"))){
										rank.put("bizNumber", checkMyCompany.getString("mpBusyNum"));
									}
								}
							}
	
							if(StringUtils.isNotBlank(rank.getString("bizNumber")) && NumberUtils.isNumber(rank.getString("bizNumber"))){
								ParamMap positionMap = new ParamMap();
								
								positionMap.put("Company_Number", StringUtils.trim(rank.getString("bizNumber")));
								positionMap.put("Notice_Number", noticeNumber);
								positionMap.put("OpenBidTime",  noticeBase.get("openBidTime"));
								positionMap.put("WritePrice",  StringUtils.isNotBlank(rank.getString("bidPrice")) ?  StringUtils.trim(rank.getString("bidPrice")) : 0 );
								positionMap.put("Position", position);
								positionMap.put("Etc", rank.getString("etc"));
								positionMap.put("Type", "0");
								positionMap.put("Choice_Number", StringUtils.trim(rank.getString("rotNumber")));
								
								tCompanyNumberPosition.add(positionMap);
								
							}
							
							//1순위 정보 저장
							if(position ==1){
								companyName = rank.getString("companyName"); // 1순위 업체 회사명
								resultPrice = StringUtils.isNotBlank(rank.getString("bidPrice")) ?  StringUtils.trim(rank.getString("bidPrice")) : "0" ; // 1순위 업체 투찰가
								if(NumberUtils.isNumber(rank.getString("bizNumber"))){
									companyNumber = StringUtils.trim(rank.getString("bizNumber")); // 1순위 업체 사업자 번호
								}
								bossName = rank.getString("companyCeo"); // 1순위 업체 사장 이름
							}
						}
					}
				}
				
			}
			//화면에서 직접 업체 목록을 입력하여 등록하는 경우
			/*
			else{
				
				// 참여 업체 정보 세팅 - Rank_List
				String[] bidGradeArr = paramMap.getParameterValues("bidGrade");
				String[] bizNumberArr = paramMap.getParameterValues("bizNumber");
				String[] companyNameArr = paramMap.getParameterValues("companyName");
				String[] companyCeoArr = paramMap.getParameterValues("companyCeo");
				String[] bidPriceArr = paramMap.getParameterValues("bidPrice");
				String[] trateByYegaArr = paramMap.getParameterValues("trateByYega");
				String[] rotNumberArr = paramMap.getParameterValues("rotNumber");
				String[] bidDateArr = paramMap.getParameterValues("bidDate");
				String[] bidTimeArr = paramMap.getParameterValues("bidTime");
				String[] etcArr = paramMap.getParameterValues("etc");
		
				Integer bidGrade = null; // 등급
				
				// 등급 기준으로 RankList를 세팅할 것이다.
				// 이건 정말 쓰레기짓이다.....
				// 왜 쓸데없는 구분자 때문에 불필요한 짓을 해야만 하는가...
				// 휴.....
				if (bidGradeArr != null && bidGradeArr.length > 0) {
					
					List<String> rankList = new ArrayList<String>();
					
					for (int i = 0; i < bidGradeArr.length; i++) {
						List<String> companyInfoList = new ArrayList<String>();
		
		//				if (bidGrade == null || TypeUtil.objectToInteger(bidGradeArr[i]) < bidGrade) {
		//					
		//				}
						if("1".equals(bidGradeArr[i])){
							companyName = companyNameArr[i]; // 1순위 업체 회사명
							resultPrice = bidPriceArr[i]; // 1순위 업체 투찰가
							companyNumber = bizNumberArr[i]; // 1순위 업체 사업자 번호
							bossName = companyCeoArr[i]; // 1순위 업체 사장 이름
						}
						
						
						// [0] 등급
						companyInfoList.add(bidGradeArr[i]);
						// [1] 사업자 번호
						companyInfoList.add(bizNumberArr[i]);
						// [2] 업체명
						companyInfoList.add(companyNameArr[i]);
						// [3] 대표자명
						companyInfoList.add(companyCeoArr[i]);
						// [4] 투찰금액
						companyInfoList.add(bidPriceArr[i]);
						// [5] 예가대비 투찰율
						companyInfoList.add(trateByYegaArr[i]);
						// [6] 추첨 번호
						companyInfoList.add(rotNumberArr[i]);
						
						if (StringUtils.isNotEmpty(bidDateArr[i])) {
		
							String[] tempBidDateArr = StringUtils.split(bidDateArr[i], ".");
							
							// [7] 투찰 연도
							companyInfoList.add(tempBidDateArr.length > 0 ? tempBidDateArr[0] : "");
							// [8] 투찰 월
							companyInfoList.add(tempBidDateArr.length > 1 ? tempBidDateArr[1] : "");
							// [9] 투찰 일 시간
							companyInfoList.add(tempBidDateArr.length > 2 ? tempBidDateArr[2] + " " + bidTimeArr[i] : "");
							
						} else {
							
							// 날짜가 없으면 임의로 3개를 list에 추가 한다.
							// 더러운 구분자 방식이라 나중에 list를 join 해줘야 하므로 어쩔 수 없다...
							companyInfoList.add("");
							companyInfoList.add("");
							companyInfoList.add("");
							
						}
						
						// [10] 비고
						companyInfoList.add(etcArr[i]);
						
						// RankList에 등록 한다.
						rankList.add(StringUtils.join(companyInfoList, "|"));
						
						if(NumberUtils.isNumber((bidGradeArr[i]))){
							int position = Integer.parseInt(bidGradeArr[i]);
							if(position < 6){
								if(StringUtils.isNotBlank(bizNumberArr[i])){
								ParamMap positionMap = new ParamMap();
									positionMap.put("Company_Number", StringUtils.trim(bizNumberArr[i]));
									positionMap.put("Notice_Number", noticeNumber);
									positionMap.put("OpenBidTime",  noticeBase.get("openBidTime"));
									positionMap.put("WritePrice",  StringUtils.isNotBlank(StringUtils.trim(bidPriceArr[i])) ?  StringUtils.trim(bidPriceArr[i]) : 0 );
									positionMap.put("Position", position);
									positionMap.put("Etc", StringUtils.trim(etcArr[i]));
									positionMap.put("Type", "0");
									positionMap.put("Choice_Number", StringUtils.trim(rotNumberArr[i]));
									
									tCompanyNumberPosition.add(positionMap);
								}
							}
							
						}
					}
					
					// RankList를 설정한다.
					paramMap.put("rankList", StringUtils.join(rankList, "\t\n"));
				}
			}
			*/
			
			// 1순위 업체 등록
			paramMap.put("companyName", companyName); // 1순위 업체 회사명
			paramMap.put("resultPrice", resultPrice); // 1순위 업체 투찰가
			paramMap.put("companyNumber", companyNumber); // 1순위 업체 사업자 번호
			paramMap.put("bossName", bossName); // 1순위 업체 사장 이름
	
			logger.debug("companyName : " + companyName);
			logger.debug("resultPrice : " + resultPrice);
			logger.debug("companyNumber : " + companyNumber);
			logger.debug("bossName : " + bossName);
			logger.debug("rankList : " + paramMap.getString("rankList"));
			
			if(!"Y".equals(paramMap.getParameter("debug"))){
				/********************************************************
				 * 3. 공고 기초 데이터 결과 수정
				 ********************************************************/
				if(!"Y".equals(paramMap.getParameter("debug"))){
					mrbidSql.update("AnnouncementMng.updateNoticeBaseResult", paramMap);
				}
		
				/********************************************************
				 * 4. 복수 예가 설정
				 ********************************************************/
				// 기존에 등록한 복수 예가가 있으면 업데이트
				if (mrbidSql.count("Announcement.getPrePriceTotalCountByNoticeNumber", paramMap) > 0) {
					mrbidSql.update("AnnouncementMng.updatePrePrice", paramMap);
				} else {
					mrbidSql.update("AnnouncementMng.insertPrePrice", paramMap);
				}
		
				/********************************************************
				 * 5. 참여 업체 설정
				 ********************************************************/
				// 기존에 등록한 참여 업체가 있으면 업데이트
				if (mrbidSql.count("Announcement.getJoinCompanyTotalCountByNoticeNumber", paramMap) > 0) {
					logger.debug("참여 업체 등록");
					mrbidSql.update("AnnouncementMng.updateJoinCompany", paramMap);
				} else {
					logger.debug("참여 업체 수정");
					mrbidSql.update("AnnouncementMng.insertJoinCompany", paramMap);
				}
				/********************************************************
				 * 6. 참여 업체 5순위까지 저장
				 ********************************************************/
				if(tCompanyNumberPosition.size() > 0){
					mrbidSql.delete("AnnouncementMng.deleteTCompanyNumberPosition", tCompanyNumberPosition.get(0));
					
					for(ParamMap insertPosition:tCompanyNumberPosition){
						mrbidSql.insert("AnnouncementMng.insertTCompanyNumberPosition", insertPosition);
					}
				}
				
				//개찰1순위 등록, 2021-01-28
				updateNoticePriceList(paramMap);
			}
		}
    	
    	if(!"Y".equals(paramMap.getParameter("debug"))){
			//서버에서 등록된경우만 hst남김
			if(paramMap.getString("anaAdminName").equals("server")){
				mrbidSql.update("AnnouncementMng.insertTResultHst", paramMap);
				
				paramMap.setParameter("resultYN","Y");
				updateBidPblancInfoServiceResult(paramMap);
	//			logger.info("국방부 공고 원데이터 개찰 완료 처리 : " + number);
			}
    	}
	}
	
	/**
	 * 2019-05-30 나라장터 낙찰정보 openAPI
	 * @param paramMap
	 */
	@Transactional(propagation=Propagation.REQUIRED)
	public boolean updateSuccessBidInfoAPINew(ParamMap paramMap) {
		boolean returnVal = false;
		try {
			/********************************************************
			 * 1. 공고 기본 정보 조회
			 ********************************************************/
			ResultDataMap noticeBase = mrbidSql.one("Announcement.getNoticeBase", paramMap);
			
			String noticeNumber = noticeBase.getString("noticeNumber");
			noticeBase.put("prePrice", paramMap.get("prePrice"));
			noticeBase.put("basePrice", paramMap.get("basePrice"));
			
			paramMap.put("lowLimit", noticeBase.get("noticeLowLimit"));
			// 입찰 공고 번호 세팅
			paramMap.put("noticeNumber", noticeNumber);
			
			// 결과 완료
			paramMap.put("isResult", "Y");
			
			if(StringUtils.isEmpty(paramMap.getString("anaAdminName"))){
				// 검수자명 설정
				ResultDataMap adminStaff = loginUserHelper.getAdminStaffInfo();
				paramMap.put("anaAdminName", adminStaff.getString("name"));
			}
			
			logger.debug("noticeNumber : " + noticeNumber);
			
			//유찰,재입찰 처리
			String noticeStatus = paramMap.getString("resultKey");
	    	if("유찰".equals(noticeStatus)||"재입찰".equals(noticeStatus)){
	    		if(!"Y".equals(paramMap.getParameter("debug"))){
	    			paramMap.setParameter("noticeStatus",noticeStatus);
	        		updateSuccessBidStatus(paramMap);
	        		//2019-8-16 분석팀 요청으로 삭제
	        		/*if("재입찰".equals(noticeStatus)){
	    				updateSuccessBidStatusForMybox(paramMap);
	    			}*/
	    		}
	    	}else{
				/********************************************************
				 * 2. 참여 업체 파싱
				 ********************************************************/
				
				List<ParamMap> tCompanyNumberPosition = new ArrayList<ParamMap>();
				String companyName = null; // 1순위 업체 회사명
				String resultPrice = null; // 1순위 업체 투찰가
				String companyNumber = null; // 1순위 업체 사업자 번호
				String bossName = null; // 1순위 업체 사장 이름
				Integer totalJoiner = null;
				
				if(StringUtils.isNotBlank(paramMap.getString("rankList"))){
					
					ResultDataList joinCompany = announcementHelper.decodeRankList(noticeBase, paramMap.getString("rankList"));	
					totalJoiner = joinCompany.size();
					paramMap.put("totalJoiner", totalJoiner); // 참여업체수
					for( ResultDataMap rank: joinCompany){
						if(NumberUtils.isNumber(rank.getString("bidGrade"))){
							int position = rank.getInteger("bidGrade");
							if(position < 6){
								//5순위까지 TCompany_Number_positon에 저장하기 위해
								if(StringUtils.isBlank(rank.getString("bizNumber")) || !NumberUtils.isNumber(rank.getString("bizNumber"))){
									if(StringUtils.isNotBlank(rank.getString("companyName")) && StringUtils.isNotBlank(rank.getString("companyCeo"))){
										//사업자 번호가 없을 경우 회원사 table에 업체명 & 대표자명 같은 업체 있는지 확인
										ResultDataMap checkMyCompany = mrbidSql.one("Member.checkMyCompany", rank);
										if(checkMyCompany != null && StringUtils.isNotBlank(checkMyCompany.getString("mpBusyNum"))){
											rank.put("bizNumber", checkMyCompany.getString("mpBusyNum"));
										}
									}
								}
		
								if(StringUtils.isNotBlank(rank.getString("bizNumber")) && NumberUtils.isNumber(rank.getString("bizNumber"))){
									ParamMap positionMap = new ParamMap();
									
									positionMap.put("Company_Number", StringUtils.trim(rank.getString("bizNumber")));
									positionMap.put("Notice_Number", noticeNumber);
									positionMap.put("OpenBidTime",  noticeBase.get("openBidTime"));
									positionMap.put("WritePrice",  StringUtils.isNotBlank(rank.getString("bidPrice")) ?  StringUtils.trim(rank.getString("bidPrice")) : 0 );
									positionMap.put("Position", position);
									positionMap.put("Etc", rank.getString("etc"));
									positionMap.put("Type", "0");
									positionMap.put("Choice_Number", StringUtils.trim(rank.getString("rotNumber")));
									
									tCompanyNumberPosition.add(positionMap);
									
								}
								
								//1순위 정보 저장
								if(position ==1){
									companyName = rank.getString("companyName"); // 1순위 업체 회사명
									resultPrice = StringUtils.isNotBlank(rank.getString("bidPrice")) ?  StringUtils.trim(rank.getString("bidPrice")) : "0" ; // 1순위 업체 투찰가
									if(NumberUtils.isNumber(rank.getString("bizNumber"))){
										companyNumber = StringUtils.trim(rank.getString("bizNumber")); // 1순위 업체 사업자 번호
									}
									bossName = rank.getString("companyCeo"); // 1순위 업체 사장 이름
								}
								
							}
						}
					}
					
				}
				
				// 1순위 업체 등록
				paramMap.put("companyName", companyName); // 1순위 업체 회사명
				paramMap.put("resultPrice", resultPrice); // 1순위 업체 투찰가
				paramMap.put("companyNumber", companyNumber); // 1순위 업체 사업자 번호
				paramMap.put("bossName", bossName); // 1순위 업체 사장 이름
		
				logger.debug("companyName : " + companyName);
				logger.debug("resultPrice : " + resultPrice);
				logger.debug("companyNumber : " + companyNumber);
				logger.debug("bossName : " + bossName);
				logger.debug("rankList : " + paramMap.getString("rankList"));
				
				if(!"Y".equals(paramMap.getParameter("debug"))){
					/********************************************************
					 * 3. 공고 기초 데이터 결과 수정
					 ********************************************************/
					if(!"Y".equals(paramMap.getParameter("debug"))){
						mrbidSql.update("AnnouncementMng.updateNoticeBaseResult", paramMap);
					}
			
					/********************************************************
					 * 4. 복수 예가 설정
					 ********************************************************/
					// 기존에 등록한 복수 예가가 있으면 업데이트
					if (mrbidSql.count("Announcement.getPrePriceTotalCountByNoticeNumber", paramMap) > 0) {
						mrbidSql.update("AnnouncementMng.updatePrePrice", paramMap);
					} else {
						mrbidSql.update("AnnouncementMng.insertPrePrice", paramMap);
					}
			
					/********************************************************
					 * 5. 참여 업체 설정
					 ********************************************************/
					// 기존에 등록한 참여 업체가 있으면 업데이트
					if (mrbidSql.count("Announcement.getJoinCompanyTotalCountByNoticeNumber", paramMap) > 0) {
						logger.debug("참여 업체 등록");
						mrbidSql.update("AnnouncementMng.updateJoinCompany", paramMap);
					} else {
						logger.debug("참여 업체 수정");
						mrbidSql.update("AnnouncementMng.insertJoinCompany", paramMap);
					}
					/********************************************************
					 * 6. 참여 업체 5순위까지 저장
					 ********************************************************/
					if(tCompanyNumberPosition.size() > 0){
						mrbidSql.delete("AnnouncementMng.deleteTCompanyNumberPosition", tCompanyNumberPosition.get(0));
						
						for(ParamMap insertPosition:tCompanyNumberPosition){
							mrbidSql.insert("AnnouncementMng.insertTCompanyNumberPosition", insertPosition);
						}
					}
					
					//개찰1순위 등록, 2021-01-28
					updateNoticePriceList(paramMap);
				}
			}
	    	
	    	if(!"Y".equals(paramMap.getParameter("debug"))){
	    		mrbidSql.update("AnnouncementMng.insertTResultHst", paramMap);
				
				//나라장터 API 통해서 등록
				updateBidPblancInfoWeb(paramMap);
				returnVal = true;
	    	}
			
	    	return returnVal;
		} catch (Exception e) {
			// TODO: handle exception
			return false;
		} 
	}
	
	/**
	 * 공고별 개찰 1순위 등록
	 * @param paramMap
	 */
	@Transactional(propagation=Propagation.REQUIRED)
	public void updateNoticePriceList(ParamMap paramMap) {
		//paramMap.setParameter("noticeNumber",num);
		//paramMap.setParameter("NoticeOrgan","1");
//		paramMap.setParameter("startDt","20201001");
//		paramMap.setParameter("endDt","20201030");
		ResultDataList announcementList = getNoticePriceList(paramMap); 
		
		for(ResultDataMap tempNotice : announcementList){
			try {
				Double costPrice = tempNotice.getDouble("costPrice");
				Double prePrice = tempNotice.getDouble("prePrice");
				Double basePrice = tempNotice.getDouble("basePrice");
				Double noticeLowLimit = tempNotice.getDouble("noticeLowLimit");
				Long aPrice = tempNotice.getLong("aPrice");
				Long resultPrice = tempNotice.getLong("resultPrice");
				
				Double costLimit = (double) 0;
				Double aPriceLimit = (double) 0;
				Double costRate = (double) 0;
				Double aPriceRate = (double) 0;
				String resultStr = "";
				Double resultLimit = (double) 0;
				Double resultRate = (double) 0;
				
				if(noticeLowLimit==0){
					continue;
				}
										
				if(costPrice>0){
					costLimit = Math.ceil((costPrice*0.98)*(prePrice/basePrice)); //순공사 하한가;
					costRate =  (((resultPrice/costPrice)/0.98)*100); //순공사 사정율
				}
				
				if(aPrice>0){
					aPriceLimit = Math.ceil((((prePrice-aPrice) * noticeLowLimit) / 100)+aPrice); //a값 하한가
					aPriceRate = (((((resultPrice-aPrice)/(noticeLowLimit*0.01))+aPrice)/basePrice)*100); //a값 사정율
				}
				
				Double bidPriceLimit = Math.ceil((prePrice * noticeLowLimit) / 100); //하한가
				Double bidPriceRate = (resultPrice / basePrice) / (noticeLowLimit / 100) * 100; //일반 사정율
				
				tempNotice.put("costLimit", costLimit);
				tempNotice.put("aPriceLimit", aPriceLimit);
				tempNotice.put("bidPriceLimit", bidPriceLimit);
				tempNotice.put("costRate", costRate);
				tempNotice.put("aPriceRate", aPriceRate);
				tempNotice.put("bidPriceRate", bidPriceRate);
							
				if(costLimit<aPriceLimit){
					if(aPriceLimit<bidPriceLimit) {
						resultStr = "bidPriceLimit";
						resultLimit = bidPriceLimit;
						resultRate = bidPriceRate;
					}else {
						resultStr = "aPriceLimit";
						resultLimit = aPriceLimit;
						resultRate = aPriceRate;
					}
				}else if(costLimit<bidPriceLimit) {
					resultStr = "bidPriceLimit";
					resultLimit = bidPriceLimit;
					resultRate = bidPriceRate;
				}else {
					resultStr = "costLimit";
					resultLimit = costLimit;
					resultRate = costRate;
				}
				
				tempNotice.put("resultStr", resultStr);
				tempNotice.put("resultLimit", resultLimit);
				tempNotice.put("resultRate", resultRate);
				
				//개찰결과 등록확인
				ParamMap searchMap = new ParamMap();
				searchMap.setParameter("noticeNumber",tempNotice.getString("noticeNumber"));
		        Boolean isDuplication = isDuplicationResult(searchMap);
		        
		        if(!isDuplication){
		        	mrbidSql.insert("AnalysisMng.insertTNoticeBaseResult", tempNotice);
		        }
		        
			} catch (Exception e) {
				System.out.println(e.getMessage());
				System.out.println("Error====>"+tempNotice);
				logger.error("공고 1순위 Error : " + tempNotice);
			}
		}
	}
	
	/**
	 * 개찰결과 가격정보 확인
	 * @param paramMap
	 * @return
	 */
	public ResultDataList getNoticePriceList(ParamMap paramMap) {
		return mrbidSql.list("AnalysisMng.getNoticePriceList", paramMap);
	}
	
	public boolean isDuplicationResult(ParamMap paramMap) {
		Integer cnt = mrbidSql.count("AnalysisMng.isDuplicationResult", paramMap); 
		
		return cnt != null && cnt > 0;
	}
	
	/**
	 * api 개찰정보 등록
	 * @param paramMap
	 */
	@Transactional(propagation=Propagation.REQUIRED)
	public void updateSuccessBidInfoAPI(ParamMap paramMap) {

		/********************************************************
		 * 1. 공고 기본 정보 조회
		 ********************************************************/
		ResultDataMap noticeBase = mrbidSql.one("Announcement.getNoticeBase", paramMap);
		
		String noticeNumber = noticeBase.getString("noticeNumber");
		noticeBase.put("prePrice", paramMap.get("prePrice"));
		noticeBase.put("basePrice", paramMap.get("basePrice"));
		
		// 입찰 공고 번호 세팅
		paramMap.put("noticeNumber", noticeNumber);
		
		// 결과 완료
		paramMap.put("isResult", "Y");

		// 검수자명 설정
		paramMap.put("anaAdminName", "server");
		
		logger.debug("noticeNumber : " + noticeNumber);
		
		/********************************************************
		 * 2. 참여 업체 파싱
		 ********************************************************/
		
		List<ParamMap> tCompanyNumberPosition = new ArrayList<ParamMap>();
		String companyName = null; // 1순위 업체 회사명
		String resultPrice = null; // 1순위 업체 투찰가
		String companyNumber = null; // 1순위 업체 사업자 번호
		String bossName = null; // 1순위 업체 사장 이름
		Integer totalJoiner = null;
		
		if(StringUtils.isNotBlank(paramMap.getString("rankList"))){
			
			ResultDataList joinCompany = announcementHelper.decodeRankList(noticeBase, paramMap.getString("rankList"));	
			totalJoiner = joinCompany.size();
			paramMap.put("totalJoiner", totalJoiner); // 참여업체수
			for( ResultDataMap rank: joinCompany){
				if(NumberUtils.isNumber(rank.getString("bidGrade"))){
					int position = rank.getInteger("bidGrade");
					if(position < 6){
						//5순위까지 TCompany_Number_positon에 저장하기 위해
						if(StringUtils.isBlank(rank.getString("bizNumber")) || !NumberUtils.isNumber(rank.getString("bizNumber"))){
							if(StringUtils.isNotBlank(rank.getString("companyName")) && StringUtils.isNotBlank(rank.getString("companyCeo"))){
								//사업자 번호가 없을 경우 회원사 table에 업체명 & 대표자명 같은 업체 있는지 확인
								ResultDataMap checkMyCompany = mrbidSql.one("Member.checkMyCompany", rank);
								if(checkMyCompany != null && StringUtils.isNotBlank(checkMyCompany.getString("mpBusyNum"))){
									rank.put("bizNumber", checkMyCompany.getString("mpBusyNum"));
								}
							}
						}

						if(StringUtils.isNotBlank(rank.getString("bizNumber")) && NumberUtils.isNumber(rank.getString("bizNumber"))){
							ParamMap positionMap = new ParamMap();
							
							positionMap.put("Company_Number", StringUtils.trim(rank.getString("bizNumber")));
							positionMap.put("Notice_Number", noticeNumber);
							positionMap.put("OpenBidTime",  noticeBase.get("openBidTime"));
							positionMap.put("WritePrice",  StringUtils.isNotBlank(rank.getString("bidPrice")) ?  StringUtils.trim(rank.getString("bidPrice")) : 0 );
							positionMap.put("Position", position);
							positionMap.put("Etc", rank.getString("etc"));
							positionMap.put("Type", "0");
							positionMap.put("Choice_Number", StringUtils.trim(rank.getString("rotNumber")));
							
							tCompanyNumberPosition.add(positionMap);
							
						}
						
						//1순위 정보 저장
						if(position ==1){
							companyName = rank.getString("companyName"); // 1순위 업체 회사명
							resultPrice = StringUtils.isNotBlank(rank.getString("bidPrice")) ?  StringUtils.trim(rank.getString("bidPrice")) : "0" ; // 1순위 업체 투찰가
							if(NumberUtils.isNumber(rank.getString("bizNumber"))){
								companyNumber = StringUtils.trim(rank.getString("bizNumber")); // 1순위 업체 사업자 번호
							}
							bossName = rank.getString("companyCeo"); // 1순위 업체 사장 이름
						}
						
					}
				}
			}
			
		}
		
		// 1순위 업체 등록
		paramMap.put("companyName", companyName); // 1순위 업체 회사명
		paramMap.put("resultPrice", resultPrice); // 1순위 업체 투찰가
		paramMap.put("companyNumber", companyNumber); // 1순위 업체 사업자 번호
		paramMap.put("bossName", bossName); // 1순위 업체 사장 이름

		logger.debug("companyName : " + companyName);
		logger.debug("resultPrice : " + resultPrice);
		logger.debug("companyNumber : " + companyNumber);
		logger.debug("bossName : " + bossName);
		logger.debug("rankList : " + paramMap.getString("rankList"));
		
		/********************************************************
		 * 3. 공고 기초 데이터 결과 수정
		 ********************************************************/
		mrbidSql.update("AnnouncementMng.updateNoticeBaseResult", paramMap);

		/********************************************************
		 * 4. 복수 예가 설정
		 ********************************************************/
		// 기존에 등록한 복수 예가가 있으면 업데이트
		if (mrbidSql.count("Announcement.getPrePriceTotalCountByNoticeNumber", paramMap) > 0) {
			mrbidSql.update("AnnouncementMng.updatePrePrice", paramMap);
		} else {
			mrbidSql.update("AnnouncementMng.insertPrePrice", paramMap);
		}

		/********************************************************
		 * 5. 참여 업체 설정
		 ********************************************************/
		// 기존에 등록한 참여 업체가 있으면 업데이트
		if (mrbidSql.count("Announcement.getJoinCompanyTotalCountByNoticeNumber", paramMap) > 0) {
			logger.debug("참여 업체 등록");
			mrbidSql.update("AnnouncementMng.updateJoinCompany", paramMap);
		} else {
			logger.debug("참여 업체 수정");
			mrbidSql.update("AnnouncementMng.insertJoinCompany", paramMap);
		}
		/********************************************************
		 * 6. 참여 업체 5순위까지 저장
		 ********************************************************/
		if(tCompanyNumberPosition.size() > 0){
			mrbidSql.delete("AnnouncementMng.deleteTCompanyNumberPosition", tCompanyNumberPosition.get(0));
			
			for(ParamMap insertPosition:tCompanyNumberPosition){
				mrbidSql.insert("AnnouncementMng.insertTCompanyNumberPosition", insertPosition);
			}
		}
		
	}

	/**
	 * 입찰 공고 정보 수정
	 * 
	 * @param paramMap
	 * @return
	 */
	@Transactional(propagation=Propagation.REQUIRED)
	public void updateSuccessBidStatus(ParamMap paramMap) {
		mrbidSql.update("AnnouncementMng.updateNoticeBaseSuccessBidStatus", paramMap);
	}
	
	/**
	 * 입찰 공고 정보 수정이 재입찰일 경우 mybox 수정
	 * 
	 * @param paramMap
	 * @return
	 */
	@Transactional(propagation=Propagation.REQUIRED)
	public void updateSuccessBidStatusForMybox(ParamMap paramMap){
		mrbidSql.update("AnnouncementMng.updateNoticeBaseSuccessBidStatusForMybox", paramMap);
	}
	
	/**
	 * 공고 개찰결과 초기화
	 * @param paramMap
	 */
	@Transactional(propagation=Propagation.REQUIRED)
	public void deleteNoticeBaseResult(ParamMap paramMap) {
		mrbidSql.update("AnnouncementMng.deleteNoticeBaseResult", paramMap);
	}
	
	/**
	 * 개찰 참가업체 삭제
	 * @param paramMap
	 */
	@Transactional(propagation=Propagation.REQUIRED)
	public void deleteJoinCompany(ParamMap paramMap) {
		mrbidSql.update("AnnouncementMng.deleteJoinCompany", paramMap);
	}
	
	/**
	 * 최종 개찰 정보 삭제
	 * @param paramMap
	 */
	@Transactional(propagation=Propagation.REQUIRED)
	public void deleteFinalResult(ParamMap paramMap) {
		mrbidSql.update("AnnouncementMng.deleteFinalResult", paramMap);
	}
	
	/**
	 * 공고수정히스토리 등록
	 * 
	 * @param paramMap
	 * @return
	 */
	@Transactional(propagation=Propagation.REQUIRED)
	private int insertNoticeCheckHistory(Integer number, String lowlim, Integer per1, Integer per2, Long baseprice) {

		ParamMap paramMapHistory = new ParamMap();
		
		logger.info("loginUserHelper : " + loginUserHelper);

		ResultDataMap adminStaff = loginUserHelper.getAdminStaffInfo();
		
		logger.info("insertNoticeCheckHistory : " + adminStaff);
		
		paramMapHistory.put("number", number); // 공고 고유번호
		
		if(adminStaff==null){
			paramMapHistory.put("admin", "server"); // 관리자 이름
		}else{
			paramMapHistory.put("admin", adminStaff.getString("name")); // 관리자 이름
		}
		
		paramMapHistory.put("regdate", ""); // 수정일자
		paramMapHistory.put("gubun", "검수팀"); // 관리자 소속 (검수팀, 분석팀)
		paramMapHistory.put("part", "0"); // 0 : 시설, 1 : 용역, 2 : 구매
		paramMapHistory.put("lowlim", lowlim); // 낙찰하한율
		paramMapHistory.put("per1", per1); // 사정율 최저
		paramMapHistory.put("per2", per2); // 사정율 최고
		paramMapHistory.put("basePrice", baseprice); // 기초 금액
		
		return insertNoticeCheckHistory(paramMapHistory);
	}
	
	/**
	 * 공고수정히스토리 등록(server)
	 * 
	 * @param paramMap
	 * @return
	 */
	@Transactional(propagation=Propagation.REQUIRED)
	private int insertNoticeCheckHistoryAPI(Integer number, String lowlim, Integer per1, Integer per2, Long baseprice) {

		ParamMap paramMapHistory = new ParamMap();
		paramMapHistory.put("number", number); // 공고 고유번호
		paramMapHistory.put("admin", "server"); // 관리자 이름
		
		paramMapHistory.put("regdate", ""); // 수정일자
		paramMapHistory.put("gubun", "검수팀"); // 관리자 소속 (검수팀, 분석팀)
		paramMapHistory.put("part", "0"); // 0 : 시설, 1 : 용역, 2 : 구매
		paramMapHistory.put("lowlim", lowlim); // 낙찰하한율
		paramMapHistory.put("per1", per1); // 사정율 최저
		paramMapHistory.put("per2", per2); // 사정율 최고
		paramMapHistory.put("basePrice", baseprice); // 기초 금액
		
		return insertNoticeCheckHistory(paramMapHistory);
	}
	
	/**
	 * 공고수정히스토리 등록(나라장터API)
	 * @param number
	 * @param lowlim
	 * @param per1
	 * @param per2
	 * @param baseprice
	 * @return
	 */
	@Transactional(propagation=Propagation.REQUIRED)
	private int insertNoticeCheckHistoryAPI2(Integer number, String lowlim, Integer per1, Integer per2, Long baseprice) {

		ParamMap paramMapHistory = new ParamMap();
		paramMapHistory.put("number", number); // 공고 고유번호
		paramMapHistory.put("admin", "API"); // 관리자 이름
		
		paramMapHistory.put("regdate", ""); // 수정일자
		paramMapHistory.put("gubun", "검수팀"); // 관리자 소속 (검수팀, 분석팀)
		paramMapHistory.put("part", "0"); // 0 : 시설, 1 : 용역, 2 : 구매
		paramMapHistory.put("lowlim", lowlim); // 낙찰하한율
		paramMapHistory.put("per1", per1); // 사정율 최저
		paramMapHistory.put("per2", per2); // 사정율 최고
		paramMapHistory.put("basePrice", baseprice); // 기초 금액
		
		return insertNoticeCheckHistory(paramMapHistory);
	}
	
	/**
	 * 공고수정히스토리 등록
	 * 
	 * @param paramMap
	 * @return
	 */
	@Transactional(propagation=Propagation.REQUIRED)
	private int insertNoticeCheckHistory(ParamMap paramMap) {
		
		if (StringUtils.isEmpty(paramMap.getString("admin"))) {
			ResultDataMap adminStaff = loginUserHelper.getAdminStaffInfo();
			paramMap.put("admin", adminStaff.getString("name")); // 관리자 이름
		}
		
		return mrbidSql.insert("AnnouncementMng.insertNoticeCheckHistory", paramMap);
	}
	
	/**
	 * 중요 공고 수정
	 * 
	 * @param paramMap
	 * @return
	 */
	@Transactional(propagation=Propagation.REQUIRED)
	public void updateIsImportance(ParamMap paramMap) {
		mrbidSql.insert("AnnouncementMng.updateIsImportance", paramMap);
	}
	
	/**
	 * 국방부 공고 원데이터 이관 완료 처리
	 * @param paramMap
	 */
	@Transactional(propagation=Propagation.REQUIRED)
	public void updateBidPblancInfoServiceWeb(ParamMap paramMap) {
		mrbidSql.update("Api.updateBidPblancInfoServiceWeb", paramMap);
	}
	
	/**
	 * 나라장터 공고 원데이터 이관 완료 처리
	 * @param paramMap
	 */
	@Transactional(propagation=Propagation.REQUIRED)
	public void updateBidPblancInfoWeb(ParamMap paramMap) {
		mrbidSql.update("Api.updateBidPblancInfoWeb", paramMap);
	}
	
	/**
	 * 국방부 공고 개찰 이관 완료 처리
	 * @param paramMap
	 */
	@Transactional(propagation=Propagation.REQUIRED)
	public void updateBidPblancInfoServiceResult(ParamMap paramMap) {
		mrbidSql.update("Api.updateBidPblancInfoServiceResult", paramMap);
	}
	
	/**
	 * 국방부 API 활용 입찰공고 insert
	 * @param paramMap
	 */
	@Transactional(propagation=Propagation.REQUIRED)
	public void insertServerAPI(ParamMap paramMap) {
		// 현재 시간 설정
		Long currentTimeSeconds = DateUtil.currentTimeSeconds();
		paramMap.put("inputTime", currentTimeSeconds);
		paramMap.put("updateTime", currentTimeSeconds);
		
		String debug = paramMap.getString("debug");//테스트용
		String docTest = paramMap.getString("docTest");//테스트용 첨부파일 등록
		String noticeLowLimit = paramMap.getString("noticeLowLimit");
		Integer perLowLimit = paramMap.getInteger("perLowLimit");
		Integer perHighLimit = paramMap.getInteger("perHighLimit");
		Long basePrice = paramMap.getLong("basePrice");
		if(basePrice==null) {
			basePrice=0L;
			paramMap.setParameter("basePrice",basePrice);
		}

		// 검수자명 설정
		paramMap.put("anaAdminName", "server");
		Integer number = 0;
		
		if(docTest.equals("Y")){
			mrbidSql.update("AnnouncementMng.updateNoticeBaseDocument", paramMap);
		}
		
		if(!debug.equals("Y")){
			/********************************************************
			 * 2. 공고 기본 정보 등록
			 ********************************************************/
			mrbidSql.insert("AnnouncementMng.insertNoticeBase", paramMap);
	
			number = paramMap.getInteger("number");
			
			logger.info("공고 기본 정보 등록 : " + number);
			/********************************************************
			 * 1. 공고 이력 등록
			 ********************************************************/
			insertNoticeCheckHistoryAPI(number, noticeLowLimit, perLowLimit, perHighLimit, basePrice);
			
			// 공고 고유 번호 설정
			// - 연관 테이블들이 공고 일련번호를 keyBaseTable로 관리중
			paramMap.put("keyBaseTable", paramMap.getInteger("number"));
	
			/********************************************************
			 * 3. 복수 예가 등록
			 ********************************************************/
			// 복수예가를 입력한 경우 복수 예가 등록
			// - 현재는 기준을 1번 복수예가의 등록 여부로만 식별
			//   추후 상황에 따라 추가적인 validation 등록 필요
			if (StringUtils.isNotEmpty(paramMap.getString("price1"))) {
				try {
					mrbidSql.insert("AnnouncementMng.insertPrePrice", paramMap);
				} catch (Exception ex) {
					// TODO: handle exception
					System.out.println(ex);
				}
			}
		}//테스트구분
		
		/********************************************************
		 * 4. 제한 면허 등록
		 ********************************************************/
		String lcnsLmttList = paramMap.getString("lcnsLmttList");
		if(lcnsLmttList.length()>0){
			String[] lcnsArray = lcnsLmttList.split("\\^");
			for(int i=0; i<lcnsArray.length; i++){
				String licenseCode = "";
				if(lcnsArray[i].indexOf("]")!=-1){
					licenseCode = StringUtils.trim(lcnsArray[i].substring(1,lcnsArray[i].indexOf("]")));
				}else licenseCode = lcnsArray[i];
				
				ParamMap licenseCodeMap = new ParamMap();
				
				if(!debug.equals("Y")){
					licenseCodeMap.put("keyBaseTable", number);
					licenseCodeMap.put("code", licenseCode);
					
					mrbidSql.insert("AnnouncementMng.insertNoticeLicense", licenseCodeMap);
				}
			}
		}
		
		logger.info("제한 면허 등록 : " + number);
		/********************************************************
		 * 5. 제한 지역 등록
		 ********************************************************/
		String areaLmttList = paramMap.getString("areaLmttList");
		if(areaLmttList.length()>0){
			String[] localArray = areaLmttList.split("\\^");
			for(int i=0; i<localArray.length; i++){
				String local1 = StringUtils.trim(localArray[i].substring(localArray[i].indexOf("]")+1,localArray[i].length()));
				String local2 = "";
				if(local1.split(" ").length==2) local2 = local1.split(" ")[1];
				local1 = local1.split(" ")[0];
				
				if(local1.equals("경상남도")) local1 = "경남";
				else if(local1.equals("경상북도")) local1 = "경북";
				else if(local1.equals("충청북도")) local1 = "충북";
				else if(local1.equals("충청남도")) local1 = "충남";
				else if(local1.equals("전라북도")) local1 = "전북";
				else if(local1.equals("전라남도")) local1 = "전남";
				else if(local1.equals("세종특별자치시")) local1 = "세종";
				else if(local1.equals("강원도")) local1 = "강원";
				else if(local1.equals("경기도")) local1 = "경기";
				else if(local1.equals("서울특별시")) local1 = "서울";
				else if(local1.equals("인천광역시")) local1 = "인천";
				else if(local1.equals("대구광역시")) local1 = "대구";
				else if(local1.equals("부산광역시")) local1 = "부산";
				else if(local1.equals("광주광역시")) local1 = "광주";
				else if(local1.equals("대전광역시")) local1 = "대전";
				else if(local1.equals("울산광역시")) local1 = "울산";
				else if(local1.equals("제주특별자치도")) local1 = "제주";
				else local1 = local1.substring(0,2);
				ParamMap localMap = new ParamMap();
				localMap.addParameter("local1", local1);
				localMap.addParameter("local2", local2);
				
				ResultDataMap resultMap = mrbidSql.one("Api.getLocalInfo", localMap);
				String localCode = resultMap.getString("Code");
				
				ParamMap localCodeMap = new ParamMap();
				localCodeMap.put("keyBaseTable", number);
				localCodeMap.put("code1", StringUtils.substring(localCode, 0, 2));
				
				if (!StringUtils.endsWith(localCode, "00")) {
					localCodeMap.put("code2", StringUtils.substring(localCode, 2));
				}
				
				if(!debug.equals("Y")){
					mrbidSql.insert("AnnouncementMng.insertNoticeLocal", localCodeMap);
				}
			}
		}
		logger.info("제한 지역 등록 : " + number);
		
		if(!debug.equals("Y")){
			//국방부 공고 원데이터 이관 완료 처리
			paramMap.setParameter("webYN","Y");
			updateBidPblancInfoServiceWeb(paramMap);
			logger.info("국방부 공고 원데이터 이관 완료 처리 : " + number);
			
			/********************************************************
			 * 7. 공고 원문 추가 등록
			 ********************************************************/
			if (StringUtils.isNotEmpty(paramMap.getString("originalText"))) {
				mrbidSql.insert("AnnouncementMng.insertNoticeOriginal", paramMap);
			}
		}
	}
	
	/**
	 * 나라장터 공고 기본정보 등록
	 * 2019-03-25
	 * @param paramMap
	 */
	@Transactional(propagation=Propagation.REQUIRED)
	public boolean insertBidPblancInfoAPI(ParamMap paramMap) {
		// 현재 시간 설정
		Long currentTimeSeconds = DateUtil.currentTimeSeconds();
		paramMap.put("inputTime", currentTimeSeconds);
		paramMap.put("updateTime", currentTimeSeconds);
		
		String debug = paramMap.getString("debug");//테스트용
		String noticeLowLimit = paramMap.getString("noticeLowLimit");
		Integer perLowLimit = paramMap.getInteger("perLowLimit");
		Integer perHighLimit = paramMap.getInteger("perHighLimit");
		Long basePrice = paramMap.getLong("basePrice");
		if(basePrice==null) {
			basePrice=0L;
			paramMap.setParameter("basePrice",basePrice);
		}
		
		Long assumPrice = paramMap.getLong("assumPrice");
		if(assumPrice==null) {
			assumPrice=0L;
			paramMap.setParameter("assumPrice",assumPrice);
		}

		paramMap.put("anaAdminName", "API"); // 검수자명 설정
		Integer number = 0;
		
		if(!debug.equals("Y")){
			/********************************************************
			 * 2. 공고 기본 정보 등록
			 ********************************************************/
			try {
				mrbidSql.insert("AnnouncementMng.insertNoticeBase", paramMap);
				
				number = paramMap.getInteger("number");
				
				if ("".equals(paramMap.getString("testTable"))){
					//공고 이력 등록
					insertNoticeCheckHistoryAPI2(number, noticeLowLimit, perLowLimit, perHighLimit, basePrice);
				}
				
				logger.info("공고 기본 정보 등록 : " + number);
				
				// 공고 고유 번호 설정
				// - 연관 테이블들이 공고 일련번호를 keyBaseTable로 관리중
				paramMap.put("keyBaseTable", paramMap.getInteger("number"));
		
				/********************************************************
				 * 3. 복수 예가 등록
				 ********************************************************/
				// 복수예가를 입력한 경우 복수 예가 등록
				// - 현재는 기준을 1번 복수예가의 등록 여부로만 식별
				//   추후 상황에 따라 추가적인 validation 등록 필요
				/*if (StringUtils.isNotEmpty(paramMap.getString("price1"))) {
					mrbidSql.insert("AnnouncementMng.insertPrePrice", paramMap);
				}
				*/
				if (StringUtils.isNotEmpty(paramMap.getString("NoticeDocument"))) {
					mrbidSql.update("AnnouncementMng.updateNoticeBaseDocument", paramMap);
				}
				
				//나라장터 원데이터 이관 완료 처리
				ParamMap isMap = new ParamMap();
				isMap.setParameter("webYN","Y");
				isMap.setParameter("bidNtceNo",paramMap.getString("noticeNumber"));
				isMap.setParameter("bidNtceOrd",paramMap.getString("noticeChasu"));
				
				try {
					updateBidPblancInfoWeb(isMap);
					logger.info("나라장터 공고 원데이터 이관 완료 처리 : " + number);
				} catch (Exception e) {
					// TODO: handle exception
				}
				
				
				/********************************************************
				 * 7. 공고 원문 추가 등록
				 ********************************************************/
//				if (StringUtils.isNotEmpty(paramMap.getString("originalText"))) {
//					mrbidSql.insert("AnnouncementMng.insertNoticeOriginal", paramMap);
//				}
				return true;
			} catch (Exception e) {
				// TODO: handle exception
				return false;
			} 
		}
		return true;
	}
	
	/**
	 * 나라장터 입찰공고 update
	 * @param paramMap
	 */
	@Transactional(propagation=Propagation.REQUIRED)
	public boolean updateBidPblancInfoAPI(ParamMap paramMap) {
		String runCode = paramMap.getString("runCode");
		Integer number = paramMap.getInteger("number");
		paramMap.put("keyBaseTable", number);
		
		// 현재 시간 설정
		Long currentTimeSeconds = DateUtil.currentTimeSeconds();
		paramMap.put("inputTime", currentTimeSeconds);
		paramMap.put("updateTime", currentTimeSeconds);
		
		String debug = paramMap.getString("debug");//테스트용
		
		if(runCode.equals("Amount")){
			String noticeLowLimit = paramMap.getString("noticeLowLimit");
			Integer perLowLimit = paramMap.getInteger("perLowLimit");
			Integer perHighLimit = paramMap.getInteger("perHighLimit");
			Long basePrice = paramMap.getLong("basePrice");
			if(basePrice==null) {
				basePrice=0L;
				paramMap.setParameter("basePrice",basePrice);
			}

			if(!debug.equals("Y")){
				try {
					//기초금액 수정
					mrbidSql.update("AnnouncementMng.updateNoticeBaseAmount", paramMap);
					
					if ("".equals(paramMap.getString("testTable"))){
						//공고 이력 등록
						insertNoticeCheckHistoryAPI2(number, noticeLowLimit, perLowLimit, perHighLimit, basePrice);
					}
					
				
					//나라장터 공고 원데이터 이관 완료 처리
					ParamMap isMap = new ParamMap();
					isMap.setParameter("AmountYN","Y");
					isMap.setParameter("bidNtceNo",paramMap.getString("noticeNumber"));
					isMap.setParameter("bidNtceOrd",paramMap.getString("noticeChasu"));
				
					updateBidPblancInfoWeb(isMap);
					logger.info("나라장터 공고 원데이터 이관 완료 처리 : " + number);
				} catch (Exception e) {
					// TODO: handle exception
					return false;
				}
			}
		}else if(runCode.equals("licenseLimit")){
			/********************************************************
			 * 4. 제한 면허 등록
			 ********************************************************/
			String lcnsLmttList = paramMap.getString("lcnsLmttList");
			if(lcnsLmttList.length()>0){
				// 기존 제한 면허 정보 삭제
				mrbidSql.delete("AnnouncementMng.deleteNoticeLicense", paramMap);
				
				ArrayList<String> lcnsArrayTemp = new ArrayList<String>();
				String[] lcnsArray = lcnsLmttList.split("\\^");
				for(int i=0; i<lcnsArray.length; i++){
					String[] lcnsArraySub = lcnsArray[i].split("\\,");
					for(int j=0; j<lcnsArraySub.length; j++){
						System.out.println(lcnsArraySub[j]);
						lcnsArrayTemp.add(lcnsArraySub[j]);
					}
				}
				
				for(int i=0; i<lcnsArrayTemp.size(); i++){
					String licenseCode = "";
					String[] lcnsArraySub = lcnsArrayTemp.get(i).split("\\/");
					if(lcnsArraySub.length>=2){
						licenseCode = lcnsArraySub[1];
					}
					
					ParamMap licenseCodeMap = new ParamMap();
					
					if(!debug.equals("Y")){
						licenseCodeMap.put("keyBaseTable", number);
						licenseCodeMap.put("code", licenseCode);
						licenseCodeMap.put("testTable", paramMap.getString("testTable"));
						
						try {
							mrbidSql.insert("AnnouncementMng.insertNoticeLicense", licenseCodeMap);
						} catch (Exception e) {
							// TODO: handle exception
							continue;
						}
					}
				}//end for
				
				if(!debug.equals("Y")){
					//나라장터 공고 원데이터 이관 완료 처리
					ParamMap isMap = new ParamMap();
					isMap.setParameter("licenseLimitYN","Y");
					isMap.setParameter("bidNtceNo",paramMap.getString("noticeNumber"));
					isMap.setParameter("bidNtceOrd",paramMap.getString("noticeChasu"));
					
					try {
						updateBidPblancInfoWeb(isMap);
						logger.info("면허 웹이관 완료 처리 : " + number);
					} catch (Exception e) {
						// TODO: handle exception
						return false;
					}
				}
			}
			
			logger.info("제한 면허 등록 : " + number);
		}else if(runCode.equals("prtcptPsblRgnNm")){
			/********************************************************
			 * 5. 제한 지역 등록
			 ********************************************************/
			String areaLmttList = paramMap.getString("prtcptPsblRgnNm");
			if(areaLmttList.length()>0){
				String[] localArray = areaLmttList.split("\\^");
				
				String prtcptPsblRgnNmYN = "Y";
				
				// 기존 제한 지역 정보 삭제
				mrbidSql.delete("AnnouncementMng.deleteNoticeLocal", paramMap);
				
				for(int i=0; i<localArray.length; i++){
					//String local1 = StringUtils.trim(localArray[i].substring(localArray[i].indexOf("]")+1,localArray[i].length()));
					String local1 = localArray[i];
					String local2 = "";
					if(local1.split(" ").length==2) local2 = local1.split(" ")[1];
					local1 = local1.split(" ")[0];
					
					if(local1.equals("경상남도")) local1 = "경남";
					else if(local1.equals("경상북도")) local1 = "경북";
					else if(local1.equals("충청북도")) local1 = "충북";
					else if(local1.equals("충청남도")) local1 = "충남";
					else if(local1.equals("전라북도")) local1 = "전북";
					else if(local1.equals("전라남도")) local1 = "전남";
					else if(local1.equals("세종특별자치시")) local1 = "세종";
					else if(local1.equals("강원도")) local1 = "강원";
					else if(local1.equals("경기도")) local1 = "경기";
					else if(local1.equals("서울특별시")) local1 = "서울";
					else if(local1.equals("인천광역시")) local1 = "인천";
					else if(local1.equals("대구광역시")) local1 = "대구";
					else if(local1.equals("부산광역시")) local1 = "부산";
					else if(local1.equals("광주광역시")) local1 = "광주";
					else if(local1.equals("대전광역시")) local1 = "대전";
					else if(local1.equals("울산광역시")) local1 = "울산";
					else if(local1.equals("제주특별자치도")) local1 = "제주";
					else local1 = local1.substring(0,2);
					ParamMap localMap = new ParamMap();
					localMap.addParameter("local1", local1);
					localMap.addParameter("local2", local2);
					
					try {
						String localCode = "";
						/*if(local1.equals("전국")){ //db 전국 코드가...2개 어떤걸 지워야 할지 모름...하드코딩함.
							localCode = "0000";
							prtcptPsblRgnNmYN = "N"; //전국이 등록되는 경우는 api에서 지역값 다시 등록함.
						}else{
							ResultDataMap resultMap = mrbidSql.one("Api.getLocalInfo", localMap);
							localCode = resultMap.getString("Code");
						}*/
						
						ResultDataMap resultMap = mrbidSql.one("Api.getLocalInfo", localMap);
						localCode = resultMap.getString("Code");
						
						ParamMap localCodeMap = new ParamMap();
						localCodeMap.put("keyBaseTable", number);
						localCodeMap.put("code1", StringUtils.substring(localCode, 0, 2));
						
						if (!StringUtils.endsWith(localCode, "00")) {
							localCodeMap.put("code2", StringUtils.substring(localCode, 2));
						}
						
						if(!debug.equals("Y")){
							localCodeMap.put("testTable", paramMap.getString("testTable"));
							mrbidSql.insert("AnnouncementMng.insertNoticeLocal", localCodeMap);
						}
					} catch (Exception e) {
						// TODO: handle exception
						return false;
					}
				}//end for
				
				if(!debug.equals("Y")){
					//나라장터 공고 원데이터 이관 완료 처리
					ParamMap isMap = new ParamMap();
					isMap.setParameter("prtcptPsblRgnNmYN",prtcptPsblRgnNmYN);
					isMap.setParameter("bidNtceNo",paramMap.getString("noticeNumber"));
					isMap.setParameter("bidNtceOrd",paramMap.getString("noticeChasu"));
					
					try {
						updateBidPblancInfoWeb(isMap);
						logger.info("지역 웹이관 완료 처리 : " + number);
					} catch (Exception e) {
						// TODO: handle exception
						return false;
					}
				}
			}
			logger.info("제한 지역 등록 : " + number);
		}
		
		return true;
	}
}
