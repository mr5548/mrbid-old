package kr.co.mrbid1.svc.board.service;

import java.io.File;
import java.io.IOException;
import java.text.SimpleDateFormat;
import java.util.List;
import java.util.Locale;

import javax.annotation.Resource;
import javax.servlet.http.HttpServletRequest;

import kr.co.mrbid1.cmm.mvc.service.MrbidAbstractService;
import kr.co.mrbid1.svc.util.FileUtil;

import org.springframework.beans.factory.annotation.Value;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Propagation;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.web.multipart.MultipartFile;
import org.springframework.web.multipart.MultipartHttpServletRequest;

import anselm.core.collection.ParamMap;
import anselm.core.collection.ResultDataList;
import anselm.core.collection.ResultDataMap;
import anselm.core.process.exception.ProcessResultException;
import anselm.spring.mvc.collection.MultipartFileParamMap;
import anselm.spring.mvc.file.domain.FileUploadResult;
import anselm.spring.mvc.file.domain.MultiFileUploadResult;
import anselm.spring.mvc.file.helper.FileUploadHelper;

/**
 * 샘플 회원 서비스 기능을 정의한다.
 * @author 안셈 개발팀 안순업
 * @since 2014.07.09
 * @version 1.0
 * @see 
 * <pre>
 *  == 개정이력(Modification Information) ==
 *   
 *   수정일      수정자           수정내용
 *  -------    --------    ---------------------------
 *   2014.07.09  안순업          최초 생성
 * 
 * </pre>
 */
@Service("boardService")
public class BoardService extends MrbidAbstractService {
	/**
	 * 파일저장경로
	 */
	@Value("${global.path.upload.board}")
	private String path;
	
	/**
	 * documentRoot
	 */
	@Value("${system.documentRoot}")
	private String documentRoot;

	public ResultDataList selectBoardFaqList(ParamMap paramMap) {
		return mrbidSql.list("Board.selectBoardFaqList", paramMap);
	}
	
	public int selectBoardFaqListTotCnt_S(ParamMap paramMap) {
		return mrbidSql.count("Board.selectBoardFaqListTotCnt_S", paramMap);
	}
	
	public int updateFaqCnt(ParamMap paramMap) {
		return mrbidSql.update("Board.updateFaqCnt", paramMap);
	}
	
	@Transactional(propagation=Propagation.REQUIRED)
	public ResultDataMap selectBoardFaqView(ParamMap paramMap) {
		mrbidSql.update("Board.updateFaqCnt", paramMap);
		return mrbidSql.one("Board.selectBoardFaqView", paramMap);
	}
	
	public ResultDataMap selectBoardFaqRegist(ParamMap paramMap) {
		return mrbidSql.one("Board.selectBoardFaqRegist", paramMap);
	}
	
	public ResultDataList selectBoardPointReplay(ParamMap paramMap) {
		return mrbidSql.list("Point.selectBoardPointReplay", paramMap);
	}
	
	@Transactional(propagation=Propagation.REQUIRED)
	public int insertBoardFaq(ParamMap paramMap) {
		return mrbidSql.insert("Board.insertBoardFaq", paramMap);
	}
	
	@Transactional(propagation=Propagation.REQUIRED)
	public int deleteBoardFaq(ParamMap paramMap) {
		return mrbidSql.delete("Board.deleteBoardFaq", paramMap);
	}
	
	@Transactional(propagation=Propagation.REQUIRED)
	public int updateBoardFaq(ParamMap paramMap) {
		return mrbidSql.update("Board.updateBoardFaq", paramMap);
	}
	
	public ResultDataList selectBoardQnaList(ParamMap paramMap) {
		return mrbidSql.list("Board.selectBoardQnaList", paramMap);
	}
	
	public ResultDataList selectBoard6List(ParamMap paramMap) {
		return mrbidSql.list("Board.selectBoard6List", paramMap);
	}
	
	public ResultDataList selectBoardPointList(ParamMap paramMap) {
		return mrbidSql.list("Board.selectBoardPointList", paramMap);
	}
	
	public int selectBoardQnaListTotCnt_S(ParamMap paramMap) {
		return mrbidSql.count("Board.selectBoardQnaListTotCnt_S", paramMap);
	}
	
	public int selectBoard6ListTotCnt_S(ParamMap paramMap) {
		return mrbidSql.count("Board.selectBoard6ListTotCnt_S", paramMap);
	}
	
	public int selectBoardPointListTotCnt_S(ParamMap paramMap) {
		return mrbidSql.count("Board.selectBoardPointListTotCnt_S", paramMap);
	}
	
	
	@Transactional(propagation=Propagation.REQUIRED)
	public ResultDataMap selectBoardQnaView(ParamMap paramMap) {
		return mrbidSql.one("Board.selectBoardQnaView", paramMap);
	}
	
	@Transactional(propagation=Propagation.REQUIRED)
	public ResultDataMap selectBoard6View(ParamMap paramMap) {
		return mrbidSql.one("Board.selectBoard6View", paramMap);
	}
	
	@Transactional(propagation=Propagation.REQUIRED)
	public ResultDataMap selectBoardPointView(ParamMap paramMap) {
		return mrbidSql.one("Board.selectBoardPointView", paramMap);
	}
	
	@Transactional(propagation=Propagation.REQUIRED)
	public ResultDataMap selectBoardQnaViewUpdCnt(ParamMap paramMap) {
		mrbidSql.update("Board.updateQnaCnt", paramMap);
		return mrbidSql.one("Board.selectBoardQnaView", paramMap);
	}
	
	@Transactional(propagation=Propagation.REQUIRED)
	public ResultDataMap selectBoard6ViewUpdCnt(ParamMap paramMap) {
		mrbidSql.update("Board.updateBoard6Cnt", paramMap);
		return mrbidSql.one("Board.selectBoard6View", paramMap);
	}
	
	@Transactional(propagation=Propagation.REQUIRED)
	public ResultDataMap selectBoardPointViewUpdCnt(ParamMap paramMap) {
		mrbidSql.update("Board.updatePointCnt", paramMap);
		return mrbidSql.one("Board.selectBoardPointView", paramMap);
	}
	
	public ResultDataList selectBoardQnaRegist(ParamMap paramMap) {
		return mrbidSql.list("Board.selectBoardQnaRegist", paramMap);
		
	}
	
	@Transactional(propagation=Propagation.REQUIRED)
	public void insertBoardQna(ParamMap paramMap, HttpServletRequest request) {
		try {
			this.fileUpload(paramMap , request);
		
		} catch (IllegalStateException e) {
			throw new ProcessResultException("파일 저장중 에러가 발생했습니다.");
		} catch (IOException e) {
			throw new ProcessResultException("파일 저장중 에러가 발생했습니다.");
		} 
		
		mrbidSql.insert("Board.insertBoardQna", paramMap);
		//pno update
		mrbidSql.update("Board.updateBoardQna_pno", paramMap);
	}
	
	@Transactional(propagation=Propagation.REQUIRED)
	public void insertBoard6(ParamMap paramMap, HttpServletRequest request) {
		try {
			this.fileUpload(paramMap , request);
		
		} catch (IllegalStateException e) {
			throw new ProcessResultException("파일 저장중 에러가 발생했습니다.");
		} catch (IOException e) {
			throw new ProcessResultException("파일 저장중 에러가 발생했습니다.");
		} 
		
		mrbidSql.insert("Board.insertBoard6", paramMap);
		//pno update
		mrbidSql.update("Board.updateBoard6_pno", paramMap);
	}
	
	@Transactional(propagation=Propagation.REQUIRED)
	public void insertBoardPoint(ParamMap paramMap, HttpServletRequest request) {
		try {
			this.fileUpload(paramMap , request);
		
		} catch (IllegalStateException e) {
			throw new ProcessResultException("파일 저장중 에러가 발생했습니다.");
		} catch (IOException e) {
			throw new ProcessResultException("파일 저장중 에러가 발생했습니다.");
		} 
		
		mrbidSql.insert("Board.insertBoardPoint", paramMap);
		//pno update
		mrbidSql.update("Board.updateBoardPoint_pno", paramMap);
	}
	
	@Transactional(propagation=Propagation.REQUIRED)
	public void deleteBoardQna(ParamMap paramMap) {
		
		if(mrbidSql.count("Board.count_qnaChildData", paramMap) > 0){
			throw new ProcessResultException("관련된 하위 게시물이 있어 삭제할수 없습니다.");
		}else{
			mrbidSql.delete("Board.deleteBoardQna", paramMap);
		}
		
	}
	
	@Transactional(propagation=Propagation.REQUIRED)
	public void deleteBoard6(ParamMap paramMap) {
		
		if(mrbidSql.count("Board.countBoard6ChildData", paramMap) > 0){
			throw new ProcessResultException("관련된 하위 게시물이 있어 삭제할수 없습니다.");
		}else{
			mrbidSql.delete("Board.deleteBoard6", paramMap);
		}
		
	}
	
	@Transactional(propagation=Propagation.REQUIRED)
	public void deleteBoardPoint(ParamMap paramMap) {
		
		if(mrbidSql.count("Board.count_pointChildData", paramMap) > 0){
			throw new ProcessResultException("관련된 하위 게시물이 있어 삭제할수 없습니다.");
		}else{
			mrbidSql.delete("Board.deleteBoardPoint", paramMap);
		}
		
	}
	
	@Transactional(propagation=Propagation.REQUIRED)
	public void updateBoardQna(ParamMap paramMap, HttpServletRequest request) {
		try {
			
			this.fileUpload(paramMap , request);
		
		} catch (IllegalStateException e) {
			throw new ProcessResultException("파일 저장중 에러가 발생했습니다.");
		} catch (IOException e) {
			throw new ProcessResultException("파일 저장중 에러가 발생했습니다.");
		} 

		 mrbidSql.update("Board.updateBoardQna", paramMap);
		
	}
	
	@Transactional(propagation=Propagation.REQUIRED)
	public void updateBoard6(ParamMap paramMap, HttpServletRequest request) {
		try {
			
			this.fileUpload(paramMap , request);
		
		} catch (IllegalStateException e) {
			throw new ProcessResultException("파일 저장중 에러가 발생했습니다.");
		} catch (IOException e) {
			throw new ProcessResultException("파일 저장중 에러가 발생했습니다.");
		} 

		 mrbidSql.update("Board.updateBoard6", paramMap);
		
	}
	
	@Transactional(propagation=Propagation.REQUIRED)
	public void updateBoardPoint(ParamMap paramMap, HttpServletRequest request) {
		try {
			this.fileUpload(paramMap , request);
		} catch (IllegalStateException e) {
			throw new ProcessResultException("파일 저장중 에러가 발생했습니다.");
		} catch (IOException e) {
			throw new ProcessResultException("파일 저장중 에러가 발생했습니다.");
		} 

		 mrbidSql.update("Board.updateBoardPoint", paramMap);
		
	}
	
	public ResultDataList selectBoardReqList(ParamMap paramMap) {
		return mrbidSql.list("Board.selectBoardReqList", paramMap);
	}
	
	public int selectBoardReqListTotCnt_S(ParamMap paramMap) {
		return mrbidSql.count("Board.selectBoardReqListTotCnt_S", paramMap);
	}
	
	public int updateReqCnt(ParamMap paramMap) {
		return mrbidSql.update("Board.updateReqCnt", paramMap);
	}
	
	@Transactional(propagation=Propagation.REQUIRED)
	public ResultDataMap selectBoardReqView(ParamMap paramMap) {
		mrbidSql.update("Board.updateReqCnt", paramMap);
		return mrbidSql.one("Board.selectBoardReqView", paramMap);
	}
	
	public ResultDataList selectBoardReqRegist(ParamMap paramMap) {
		return mrbidSql.list("Board.selectBoardReqRegist", paramMap);
		
	}
	
	@Transactional(propagation=Propagation.REQUIRED)
	public void insertBoardReq(ParamMap paramMap, HttpServletRequest request){
		try {
			this.fileUpload(paramMap , request);
		
		} catch (IllegalStateException e) {
			throw new ProcessResultException("파일 저장중 에러가 발생했습니다.");
		} catch (IOException e) {
			throw new ProcessResultException("파일 저장중 에러가 발생했습니다.");
		} 

		mrbidSql.insert("Board.insertBoardReq", paramMap);
		
	}
	
	/**
	 * file upload 처리
	 * 실제로 시스템에는 upload된 파일을 rename해서 이용한다.
	 * @param paramMap
	 * @param fileList
	 * @throws IOException 
	 * @throws IllegalStateException 
	 */
	private void fileUpload(ParamMap paramMap, HttpServletRequest request) throws IllegalStateException, IOException {
		paramMap.setParameter("filePath", this.path);
    	paramMap.setParameter("documentRoot", this.documentRoot);
   	   	
    	MultipartHttpServletRequest multipartRequest = (MultipartHttpServletRequest)request;
    	List<MultipartFile> fileList = multipartRequest.getFiles("files0");
    	fileList.addAll(multipartRequest.getFiles("files1"));
    	fileList.addAll(multipartRequest.getFiles("files2"));
    	fileList.addAll(multipartRequest.getFiles("files3"));
    	
		String filePath =  paramMap.getString("documentRoot")+  File.separator + paramMap.getString("filePath") +  File.separator ;
		SimpleDateFormat formatter = new SimpleDateFormat( "yyyyMMddHHmmss", Locale.KOREA );
		String today = formatter.format( new java.util.Date( ) );
		
		if(paramMap.get("deleteFile") != null){
			//파일 삭제
			FileUtil.deleteFile(filePath+paramMap.getString("deleteFile"));
			paramMap.remove("filename0");
		}
		
		if(paramMap.get("deleteFile1") != null){
			//파일 삭제
			FileUtil.deleteFile(filePath+paramMap.getString("deleteFile1"));
			paramMap.remove("filename1");
		}
		
		if(paramMap.get("deleteFile2") != null){
			//파일 삭제
			FileUtil.deleteFile(filePath+paramMap.getString("deleteFile2"));
			paramMap.remove("filename2");
		}
		
		if(paramMap.get("deleteFile3") != null){
			//파일 삭제
			FileUtil.deleteFile(filePath+paramMap.getString("deleteFile3"));
			paramMap.remove("filename3");
		}
		
		int count = 0 ;
		for(MultipartFile file : fileList){
			if(!file.isEmpty()){
					int index = file.getOriginalFilename().lastIndexOf( "." );
					String fileExtension = "." + file.getOriginalFilename().substring( index + 1 );

					String systemFileName =  today + count + fileExtension; 
					File newFile = new File(filePath +systemFileName);
					
					// 폴더가 없는 경우 생성
					if (!newFile.exists()) {
						newFile.mkdirs();
					}
					file.transferTo(newFile);
					
					//DB파일명 : 시스템파일명_실제파일명
					String dbFileName = systemFileName +"|"+  file.getOriginalFilename();
					
					System.out.println("dbFileName:"+dbFileName);
					paramMap.put("filename"+count, dbFileName);
			}
			count++;
		}
	}
	
	private void fileUpload(ParamMap paramMap, List<MultipartFile> fileList) throws IllegalStateException, IOException {
		String filePath =  paramMap.getString("documentRoot")+  File.separator + paramMap.getString("filePath") +  File.separator ;
		SimpleDateFormat formatter = new SimpleDateFormat( "yyyyMMddHHmmss", Locale.KOREA );
		String today = formatter.format( new java.util.Date( ) );
		
		if(paramMap.get("deleteFile") != null){
			//파일 삭제
			FileUtil.deleteFile(filePath+paramMap.getString("deleteFile"));
			paramMap.remove("filename0");
		}
		
		if(paramMap.get("deleteFile1") != null){
			//파일 삭제
			FileUtil.deleteFile(filePath+paramMap.getString("deleteFile1"));
			paramMap.remove("filename1");
		}
		
		if(paramMap.get("deleteFile2") != null){
			//파일 삭제
			FileUtil.deleteFile(filePath+paramMap.getString("deleteFile2"));
			paramMap.remove("filename2");
		}
		
		if(paramMap.get("deleteFile3") != null){
			//파일 삭제
			FileUtil.deleteFile(filePath+paramMap.getString("deleteFile3"));
			paramMap.remove("filename3");
		}
		
		int count = 0 ;
		for(MultipartFile file : fileList){
			if(!file.isEmpty()){
					int index = file.getOriginalFilename().lastIndexOf( "." );
					String fileExtension = "." + file.getOriginalFilename().substring( index + 1 );

					String systemFileName =  today + count + fileExtension; 
					File newFile = new File(filePath +systemFileName);
					
					// 폴더가 없는 경우 생성
					if (!newFile.exists()) {
						newFile.mkdirs();
					}
					file.transferTo(newFile);
					
					//DB파일명 : 시스템파일명_실제파일명
					String dbFileName = systemFileName +"|"+  file.getOriginalFilename();
					
					System.out.println("dbFileName:"+dbFileName);
					paramMap.put("filename"+count, dbFileName);
			}
			count++;
		}
	}

	@Transactional(propagation=Propagation.REQUIRED)
	public int deleteBoardReq(ParamMap paramMap) {
		return mrbidSql.delete("Board.deleteBoardReq", paramMap);
		
	}
	
	@Transactional(propagation=Propagation.REQUIRED)
	public void updateBoardReq(ParamMap paramMap, HttpServletRequest request) {
		try {
			this.fileUpload(paramMap , request);
		
		} catch (IllegalStateException e) {
			throw new ProcessResultException("파일 저장중 에러가 발생했습니다.");
		} catch (IOException e) {
			throw new ProcessResultException("파일 저장중 에러가 발생했습니다.");
		} 

		mrbidSql.update("Board.updateBoardReq", paramMap);
		
		
	}
	
	public ResultDataList selectBoardNotiList(ParamMap paramMap) {
		return mrbidSql.list("Board.selectBoardNotiList", paramMap);
	}
	
	public ResultDataList selectBoardJobList(ParamMap paramMap) {
		return mrbidSql.list("Board.selectBoardJobList", paramMap);
	}
	
	public int selectBoardJobListTotCnt_S(ParamMap paramMap) {
		return mrbidSql.count("Board.selectBoardJobListTotCnt_S", paramMap);
	}
	
	public int selectBoardNotiListTotCnt_S(ParamMap paramMap) {
		return mrbidSql.count("Board.selectBoardNotiListTotCnt_S", paramMap);
	}
	
	@Transactional(propagation=Propagation.REQUIRED)
	public int updateNotiCnt(ParamMap paramMap) {
		return mrbidSql.update("Board.updateNotiCnt", paramMap);
		
	}
	
	@Transactional(propagation=Propagation.REQUIRED)
	public int updateJobCnt(ParamMap paramMap) {
		return mrbidSql.update("Board.updateJobCnt", paramMap);
		
	}
	
	public ResultDataMap selectBoardNotiView(ParamMap paramMap) {
		return mrbidSql.one("Board.selectBoardNotiView", paramMap);
		
	}
	
	public ResultDataMap selectBoardJobView(ParamMap paramMap) {
		return mrbidSql.one("Board.selectBoardJobView", paramMap);
		
	}
	
	public ResultDataMap selectBoardNotiRegist(ParamMap paramMap) {
		return mrbidSql.one("Board.selectBoardNotiRegist", paramMap);
		
	}
	
	@Transactional(propagation=Propagation.REQUIRED)
	public int insertBoardNoti(ParamMap paramMap) {
		return mrbidSql.insert("Board.insertBoardNoti", paramMap);
		
	}
	
	@Transactional(propagation=Propagation.REQUIRED)
	public void insertBoardNotiFile(ParamMap paramMap, HttpServletRequest request){
		try {
			this.fileUpload(paramMap , request);
		
		} catch (IllegalStateException e) {
			throw new ProcessResultException("파일 저장중 에러가 발생했습니다.");
		} catch (IOException e) {
			throw new ProcessResultException("파일 저장중 에러가 발생했습니다.");
		} 

		mrbidSql.insert("Board.insertBoardNotiFile", paramMap);
		
	}
	
	@Transactional(propagation=Propagation.REQUIRED)
	public void insertBoardJobFile(ParamMap paramMap, HttpServletRequest request){
		try {
			this.fileUpload(paramMap , request);
		
		} catch (IllegalStateException e) {
			throw new ProcessResultException("파일 저장중 에러가 발생했습니다.");
		} catch (IOException e) {
			throw new ProcessResultException("파일 저장중 에러가 발생했습니다.");
		} 

		mrbidSql.insert("Board.insertBoardJobFile", paramMap);
		
	}
	
	@Transactional(propagation=Propagation.REQUIRED)
	public int deleteBoardNoti(ParamMap paramMap) {
		return mrbidSql.delete("Board.deleteBoardNoti", paramMap);
		
	}
	
	@Transactional(propagation=Propagation.REQUIRED)
	public int deleteBoardJob(ParamMap paramMap) {
		return mrbidSql.delete("Board.deleteBoardJob", paramMap);
		
	}
	
	@Transactional(propagation=Propagation.REQUIRED)
	public int updateBoardNoti(ParamMap paramMap) {
		return mrbidSql.update("Board.updateBoardNoti", paramMap);
	}
	
	@Transactional(propagation=Propagation.REQUIRED)
	public void updateBoardNotiFile(ParamMap paramMap, HttpServletRequest request) {
		try {
			this.fileUpload(paramMap , request);
		} catch (IllegalStateException e) {
			throw new ProcessResultException("파일 저장중 에러가 발생했습니다.");
		} catch (IOException e) {
			throw new ProcessResultException("파일 저장중 에러가 발생했습니다.");
		} 

		mrbidSql.update("Board.updateBoardNotiFile", paramMap);
		
		
	}
	
	@Transactional(propagation=Propagation.REQUIRED)
	public void updateBoardJobFile(ParamMap paramMap, HttpServletRequest request) {
		try {
			this.fileUpload(paramMap , request);
		} catch (IllegalStateException e) {
			throw new ProcessResultException("파일 저장중 에러가 발생했습니다.");
		} catch (IOException e) {
			throw new ProcessResultException("파일 저장중 에러가 발생했습니다.");
		} 

		mrbidSql.update("Board.updateBoardJobFile", paramMap);
		
		
	}


	@Transactional(propagation=Propagation.REQUIRED)
	public void insertBoardQnaReply(ParamMap paramMap, HttpServletRequest request) {
		
		mrbidSql.update("Board.updateBoardQnaReply", paramMap);
		
		try {
			
			this.fileUpload(paramMap , request);
		
		} catch (IllegalStateException e) {
			throw new ProcessResultException("파일 저장중 에러가 발생했습니다.");
		} catch (IOException e) {
			throw new ProcessResultException("파일 저장중 에러가 발생했습니다.");
		} 
		
		mrbidSql.update("Board.insertBoardQnaReply", paramMap);
	}
	
	@Transactional(propagation=Propagation.REQUIRED)
	public void insertBoard6Reply(ParamMap paramMap, HttpServletRequest request) {
		
		mrbidSql.update("Board.updateBoard6Reply", paramMap);
		
		try {
			
			this.fileUpload(paramMap , request);
		
		} catch (IllegalStateException e) {
			throw new ProcessResultException("파일 저장중 에러가 발생했습니다.");
		} catch (IOException e) {
			throw new ProcessResultException("파일 저장중 에러가 발생했습니다.");
		} 
		
		mrbidSql.update("Board.insertBoard6Reply", paramMap);
	}
	
	@Transactional(propagation=Propagation.REQUIRED)
	public void insertBoardPointReply(ParamMap paramMap, HttpServletRequest request) {
		
		mrbidSql.update("Board.updateBoardPointReply", paramMap);
		
		try {
			
			this.fileUpload(paramMap , request);
		
		} catch (IllegalStateException e) {
			throw new ProcessResultException("파일 저장중 에러가 발생했습니다.");
		} catch (IOException e) {
			throw new ProcessResultException("파일 저장중 에러가 발생했습니다.");
		} 
		
		mrbidSql.update("Board.insertBoardPointReply", paramMap);
	}

	public int getCountPopup(ParamMap paramMap) {
		return mrbidSql.count("Board.select_popup_list_count", paramMap);
	}

	public ResultDataList getPopupList(ParamMap paramMap) {
		return mrbidSql.list("Board.select_popup_list", paramMap);
	}
	
	public ResultDataMap getPopup(ParamMap paramMap) {
		return mrbidSql.one("Board.select_popup_view", paramMap);
	}
	
	@Transactional(propagation=Propagation.REQUIRED)
	public void updatePopup(ParamMap paramMap, HttpServletRequest request) {
		try {
			this.fileUpload(paramMap , request);
		} catch (IllegalStateException e) {
			throw new ProcessResultException("파일 저장중 에러가 발생했습니다.");
		} catch (IOException e) {
			throw new ProcessResultException("파일 저장중 에러가 발생했습니다.");
		} 

		mrbidSql.update("Board.update_popup", paramMap);
	}
	@Transactional(propagation=Propagation.REQUIRED)
	public void deletePopup(ParamMap paramMap) {
		 mrbidSql.delete("Board.delete_popup", paramMap);
	}

	@Transactional(propagation=Propagation.REQUIRED)
	public void insertPopup(ParamMap paramMap,HttpServletRequest request) {
		try {
			this.fileUpload(paramMap , request);
		} catch (IllegalStateException e) {
			throw new ProcessResultException("파일 저장중 에러가 발생했습니다.");
		} catch (IOException e) {
			throw new ProcessResultException("파일 저장중 에러가 발생했습니다.");
		} 
		
		 mrbidSql.insert("Board.insert_popup", paramMap);
		
	}

	/**
	 * 적격심사 발주처 목록
	 * @return
	 */
	public ResultDataList getReqOrganizationList(ParamMap paramMap) {
		// TODO Auto-generated method stub
		return mrbidSql.list("Board.getReqOrganizationList", paramMap);
	}
	
}
