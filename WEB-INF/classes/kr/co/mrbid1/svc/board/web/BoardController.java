package kr.co.mrbid1.svc.board.web;

import java.io.File;
import java.io.IOException;
import java.text.DecimalFormat;
import java.util.List;

import javax.annotation.Resource;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import kr.co.mrbid1.cmm.code.domain.CommonCode;
import kr.co.mrbid1.cmm.config.CodeConstants;
import kr.co.mrbid1.cmm.config.Constants;
import kr.co.mrbid1.cmm.mvc.web.MrbidAbstarctController;
import kr.co.mrbid1.cmm.security.helper.LoginUserHelper;
import kr.co.mrbid1.svc.board.service.BoardService;
import kr.co.mrbid1.svc.common.helper.SelectBoxHelper;
import kr.co.mrbid1.svc.common.service.PointService;
import kr.co.mrbid1.svc.member.service.MemberService;
import kr.co.mrbid1.svc.staff.service.AdminStaffService;
import kr.co.mrbid1.svc.util.FileUtil;

import org.apache.commons.lang.StringUtils;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.multipart.MultipartFile;
import org.springframework.web.multipart.MultipartHttpServletRequest;

import anselm.core.collection.ParamMap;
import anselm.core.collection.ResultDataList;
import anselm.core.collection.ResultDataMap;
import anselm.core.process.domain.ProcessResultData;
import anselm.core.process.exception.ProcessResultException;
import anselm.core.process.type.ResultCodeType;
import anselm.core.util.IpUtil;
import anselm.core.util.JavaScriptUtil;
import anselm.spring.mvc.collection.MultipartFileParamMap;
import egovframework.rte.ptl.mvc.tags.ui.pagination.PaginationInfo;



@Controller

public class BoardController extends MrbidAbstarctController {

	@Resource(name = "boardService")
    private BoardService boardService;
	
	@Resource(name = "adminStaffService")
	private AdminStaffService adminStaffService;
    
	@Resource(name = "memberService")
	private MemberService memberService;
	
	@Resource(name="loginUserHelper")
	private LoginUserHelper loginUserHelper;
	
	@Resource(name = "selectBoxHelper")
	private SelectBoxHelper selectBoxHelper;
	
	@Resource(name = "pointService")
	private PointService pointService;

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
	
	
	/**
	 * 공지사항 리스트
	 * @param request
	 * @param gubun
	 * @param model
	 * @return
	 * @throws Exception
	 */
	@RequestMapping(value="/{gubun}/board/noti")
    public String selectBoardNotiList(HttpServletRequest request, @PathVariable String gubun, Model model)throws Exception {
    	
    	ParamMap paramMap = getParamMap(request);
    	
		/** pageing */
    	PaginationInfo paginationInfo = pageHelper.getPaginationInfo(paramMap);
    	/*
    	paginationInfo.setCurrentPageNo(paramMap.getInteger("pageIndex"));
		paginationInfo.setRecordCountPerPage(Constants.RECORD_COUNT_PER_PAGE_DEFAULT);
		paginationInfo.setPageSize(Constants.PAGE_SIZE_DEFAULT);
    	
		paramMap.setParameter("firstIndex", paramMap.getInteger("pageIndex") - 1);
		paramMap.setParameter("lastIndex", paginationInfo.getLastRecordIndex());
		paramMap.setParameter("recordCountPerPage", paginationInfo.getRecordCountPerPage());
		paramMap.setParameter("limitFirst", paramMap.getInteger("firstIndex") * paginationInfo.getRecordCountPerPage());
    		
		paramMap.setParameter("tableName", "nboard1");
    	*/	
    	String jspPath =  "/front/board/board_Noti_CU";
    	
    	if("admin".equals(gubun)){
    		jspPath = "/admin/board/board_Noti";
    		
    		ResultDataMap adminStaffInfo = loginUserHelper.getAdminStaffInfo();
    		if(adminStaffInfo!=null){
        		paramMap.put("server_seq", adminStaffInfo.get("serverSeq"));
        	}
    	}else{
    		ResultDataMap frontUserInfo = loginUserHelper.getFrontUserInfo();
    		if(frontUserInfo!=null){
        		paramMap.put("server_seq", frontUserInfo.get("serverSeq"));
        	}
    	}
    	
		paginationInfo.setTotalRecordCount(boardService.selectBoardNotiListTotCnt_S(paramMap));

		model.addAttribute("searchMap", paramMap);
        model.addAttribute("notiList", boardService.selectBoardNotiList(paramMap));
        model.addAttribute("paginationInfo", paginationInfo);
    	
		return processResultHelper.send(model, jspPath);

    }
	
	
	/**
	 * 공지사항 등록화면 이동
	 * @param request
	 * @param gubun
	 * @param model
	 * @return
	 * @throws Exception
	 */
	@RequestMapping(value="/{gubun}/board/board_NotiAdd.do")
    public String selectBoardNotiRegist(HttpServletRequest request, @PathVariable String gubun, Model model)  throws Exception {
     	
    	ParamMap paramMap = getParamMap(request);
    	model.addAttribute("searchMap", paramMap);
       	String jspPath = "/front/board/board_NotiRegist_CU";

       	if("admin".equals(gubun)){
       		jspPath = "/admin/board/board_NotiRegist";
        }
        
		return processResultHelper.send(model, jspPath);
   }
	
	/**
	 * 공지사항 등록
	 * @param request
	 * @param gubun
	 * @param model
	 * @return
	 * @throws Exception
	 */
	@RequestMapping(value="/{gubun}/board/board_NotiInsert.do")
    public String insertBoardNoti(HttpServletRequest request, @PathVariable String gubun, Model model)  throws Exception {
 
    	ParamMap paramMap = getParamMap(request);

    	// 로그인 회원 정보
    	ResultDataMap adminStaffInfo = loginUserHelper.getAdminStaffInfo();
		paramMap.setParameter("idx", adminStaffInfo.getString("idx"));
		paramMap.setParameter("id", adminStaffInfo.getString("idNum"));
		
       	String url = "/front/board/noti.do";

       	if("admin".equals(gubun)){
       		url = "/admin/board/noti.do";
        }
        
    	ProcessResultData processResultData = new ProcessResultData();
		try {
			
//			boardService.insertBoardNoti(paramMap);
			boardService.insertBoardNotiFile(paramMap,request);
			
			model.addAttribute("searchMap", paramMap);
			
			processResultData.setResultCodeType(ResultCodeType.SUCCESS);
			processResultData.setReturnUrl(url);
			
		} catch (ProcessResultException pre) {
			processResultData.setResultCodeType(pre.getResultCodeType());
			processResultData.setCallback(JavaScriptUtil.historyBack());
			processResultData.setMessage(pre.getMessage());
		}
		
		return processResultHelper.send(model, processResultData);
    	
    }
	
	/**
	 * 공지사항 상세
	 * @param request
	 * @param gubun
	 * @param model
	 * @return
	 * @throws Exception
	 */
	@RequestMapping(value="/{gubun}/board/board_NotiView.do")
    public String selectBoardNotiView(HttpServletRequest request, @PathVariable String gubun, Model model) 
    	throws Exception {
    	
    	ParamMap paramMap = getParamMap(request);
    	
		boardService.updateNotiCnt(paramMap);
		
		// 관리자 로그인 회원 정보
    	ResultDataMap adminStaffInfo = loginUserHelper.getAdminStaffInfo();
    	
    	
    	if(adminStaffInfo != null)
    		paramMap.setParameter("idx", adminStaffInfo.getString("idx"));
    		
		model.addAttribute("staffList",adminStaffService.getStaffSimpleInfo(paramMap));
		
		model.addAttribute("notiView",boardService.selectBoardNotiView(paramMap));

		model.addAttribute("searchMap",paramMap);
		
		
    	String jspPath =  "/front/board/board_NotiView_CU";
		if("admin".equals(gubun)){
			jspPath = "/admin/board/board_NotiView";
	    } 
		
		return processResultHelper.send(model, jspPath);

		
    }
	
	/**
	 * 공지사항 수정화면으로 이동
	 * @param request
	 * @param gubun
	 * @param model
	 * @return
	 * @throws Exception
	 */
	@RequestMapping(value="/{gubun}/board/board_NotiUpdateView.do")
    public String updateBoardNotiView(HttpServletRequest request, @PathVariable String gubun, Model model)
    		throws Exception{
    	
    	ParamMap paramMap = getParamMap(request);
    	
    	model.addAttribute("notiView",boardService.selectBoardNotiView(paramMap));
    	
    	
		// 로그인 회원 정보
    	ResultDataMap adminStaffInfo = loginUserHelper.getAdminStaffInfo();
		// 회원 아이디 설정
    	
		paramMap.setParameter("idx", adminStaffInfo.getString("idx"));
    		
		model.addAttribute("staffList",adminStaffService.getStaffSimpleInfo(paramMap));
		
    	String jspPath =  "/front/board/board_NotiRegist_CU";
		if("admin".equals(gubun)){
			jspPath = "/admin/board/board_NotiRegist";
	    } 
		
		return processResultHelper.send(model, jspPath);
		
    }
	
	/**
	 * 공지사항 수정
	 * @param request
	 * @param gubun
	 * @param model
	 * @return
	 * @throws Exception
	 */
	@RequestMapping(value="/{gubun}/board/board_NotiUpdate.do")
    public String updateBoardNoti(HttpServletRequest request, @PathVariable String gubun, Model model) throws Exception{
    	
    	ParamMap paramMap = getParamMap(request);
     	
		// 로그인 회원 정보
    	ResultDataMap adminStaffInfo = loginUserHelper.getAdminStaffInfo();
		paramMap.setParameter("idx", adminStaffInfo.getString("idx"));
 		model.addAttribute("staffList",adminStaffService.getStaffSimpleInfo(paramMap));
 		
       	String url = "/front/board/noti.do";
       	if("admin".equals(gubun)){
       		url = "/admin/board/noti.do";
        }
		
    	ProcessResultData processResultData = new ProcessResultData();
		try {
			
		//	boardService.updateBoardNoti(paramMap);
			boardService.updateBoardNotiFile(paramMap,request);
			
			model.addAttribute("searchMap", paramMap);
			
			processResultData.setResultCodeType(ResultCodeType.SUCCESS);
			processResultData.setReturnUrl(url);
			
		} catch (ProcessResultException pre) {
			processResultData.setResultCodeType(pre.getResultCodeType());
			processResultData.setCallback(JavaScriptUtil.historyBack());
			processResultData.setMessage(pre.getMessage());
		}
		
		return processResultHelper.send(model, processResultData);
		
    }
	
	/**
	 * 공지사항 삭제
	 * @param request
	 * @param gubun
	 * @param model
	 * @return
	 * @throws Exception
	 */
	@RequestMapping(value="/{gubun}/board/board_NotiDelete.do")
    public String deleteBoardNoti(HttpServletRequest request, @PathVariable String gubun, Model model) throws Exception{

    	ParamMap paramMap = getParamMap(request);
   	
		// 로그인 회원 정보
    	ResultDataMap adminStaffInfo = loginUserHelper.getAdminStaffInfo();
		paramMap.setParameter("idx", adminStaffInfo.getString("idx"));
 		model.addAttribute("staffList",adminStaffService.getStaffSimpleInfo(paramMap));
		
       	String url = "/front/board/noti.do";
       	if("admin".equals(gubun)){
       		url = "/admin/board/noti.do";
        }
		
    	ProcessResultData processResultData = new ProcessResultData();
		try {
			
			boardService.deleteBoardNoti(paramMap);
			
			model.addAttribute("searchMap", paramMap);
			
			processResultData.setResultCodeType(ResultCodeType.SUCCESS);
			processResultData.setReturnUrl(url);
			
		} catch (ProcessResultException pre) {
			processResultData.setResultCodeType(pre.getResultCodeType());
			processResultData.setCallback(JavaScriptUtil.historyBack());
			processResultData.setMessage(pre.getMessage());
		}
		
		return processResultHelper.send(model, processResultData);
		
    }
	
	/**
	 * 채용공고 리스트
	 * @param request
	 * @param gubun
	 * @param model
	 * @return
	 * @throws Exception
	 */
	@RequestMapping(value="/{gubun}/board/job")
    public String selectBoardJobList(HttpServletRequest request, @PathVariable String gubun, Model model)throws Exception {
    	
    	ParamMap paramMap = getParamMap(request);
    	
		/** pageing */
    	PaginationInfo paginationInfo = pageHelper.getPaginationInfo(paramMap);
		paginationInfo.setTotalRecordCount(boardService.selectBoardJobListTotCnt_S(paramMap));

		model.addAttribute("searchMap", paramMap);
        model.addAttribute("notiList", boardService.selectBoardJobList(paramMap));
        model.addAttribute("paginationInfo", paginationInfo);
    	
    	String jspPath =  "/front/board/board_Job_CU";
        if("admin".equals(gubun)){
        	jspPath = "/admin/board/board_Job";
        } 
        
		return processResultHelper.send(model, jspPath);

    }
	
	
	/**
	 * 채용공고 등록화면 이동
	 * @param request
	 * @param gubun
	 * @param model
	 * @return
	 * @throws Exception
	 */
	@RequestMapping(value="/{gubun}/board/board_JobAdd.do")
    public String selectBoardJobRegist(HttpServletRequest request, @PathVariable String gubun, Model model)  throws Exception {
     	
    	ParamMap paramMap = getParamMap(request);
    	model.addAttribute("searchMap", paramMap);
       	String jspPath = "/front/board/board_JobRegist_CU";

       	if("admin".equals(gubun)){
       		jspPath = "/admin/board/board_JobRegist";
        }
        
		return processResultHelper.send(model, jspPath);
   }
	
	/**
	 * 채용공고 등록
	 * @param request
	 * @param gubun
	 * @param model
	 * @return
	 * @throws Exception
	 */
	@RequestMapping(value="/{gubun}/board/board_JobInsert.do")
    public String insertBoardJob(HttpServletRequest request, @PathVariable String gubun, Model model)  throws Exception {
 
    	ParamMap paramMap = getParamMap(request);

    	// 로그인 회원 정보
    	ResultDataMap adminStaffInfo = loginUserHelper.getAdminStaffInfo();
		paramMap.setParameter("idx", adminStaffInfo.getString("idx"));
		paramMap.setParameter("id", adminStaffInfo.getString("idNum"));
		
       	String url = "/front/board/job.do";

       	if("admin".equals(gubun)){
       		url = "/admin/board/job.do";
        }
        
    	ProcessResultData processResultData = new ProcessResultData();
		try {
			
			boardService.insertBoardJobFile(paramMap,request);
			
			model.addAttribute("searchMap", paramMap);
			
			processResultData.setResultCodeType(ResultCodeType.SUCCESS);
			processResultData.setReturnUrl(url);
			
		} catch (ProcessResultException pre) {
			processResultData.setResultCodeType(pre.getResultCodeType());
			processResultData.setCallback(JavaScriptUtil.historyBack());
			processResultData.setMessage(pre.getMessage());
		}
		
		return processResultHelper.send(model, processResultData);
    	
    }
	
	/**
	 * 채용공고 상세
	 * @param request
	 * @param gubun
	 * @param model
	 * @return
	 * @throws Exception
	 */
	@RequestMapping(value="/{gubun}/board/board_JobView.do")
    public String selectBoardJobView(HttpServletRequest request, @PathVariable String gubun, Model model) 
    	throws Exception {
    	
    	ParamMap paramMap = getParamMap(request);
    	
		boardService.updateJobCnt(paramMap);
		
		// 관리자 로그인 회원 정보
    	ResultDataMap adminStaffInfo = loginUserHelper.getAdminStaffInfo();
    	
    	
    	if(adminStaffInfo != null)
    		paramMap.setParameter("idx", adminStaffInfo.getString("idx"));
    		
		model.addAttribute("staffList",adminStaffService.getStaffSimpleInfo(paramMap));
		
		model.addAttribute("notiView",boardService.selectBoardJobView(paramMap));

		model.addAttribute("searchMap",paramMap);
		
		
    	String jspPath =  "/front/board/board_JobView_CU";
		if("admin".equals(gubun)){
			jspPath = "/admin/board/board_JobView";
	    } 
		
		return processResultHelper.send(model, jspPath);

		
    }
	
	/**
	 * 채용공고 수정화면으로 이동
	 * @param request
	 * @param gubun
	 * @param model
	 * @return
	 * @throws Exception
	 */
	@RequestMapping(value="/{gubun}/board/board_JobUpdateView.do")
    public String updateBoardJobView(HttpServletRequest request, @PathVariable String gubun, Model model)
    		throws Exception{
    	
    	ParamMap paramMap = getParamMap(request);
    	
    	model.addAttribute("notiView",boardService.selectBoardJobView(paramMap));
    	
    	
		// 로그인 회원 정보
    	ResultDataMap adminStaffInfo = loginUserHelper.getAdminStaffInfo();
		// 회원 아이디 설정
    	
		paramMap.setParameter("idx", adminStaffInfo.getString("idx"));
    		
		model.addAttribute("staffList",adminStaffService.getStaffSimpleInfo(paramMap));
		
    	String jspPath =  "/front/board/board_JobRegist_CU";
		if("admin".equals(gubun)){
			jspPath = "/admin/board/board_JobRegist";
	    } 
		
		return processResultHelper.send(model, jspPath);
		
    }
	
	/**
	 * 채용공고 수정
	 * @param request
	 * @param gubun
	 * @param model
	 * @return
	 * @throws Exception
	 */
	@RequestMapping(value="/{gubun}/board/board_JobUpdate.do")
    public String updateBoardJob(HttpServletRequest request, @PathVariable String gubun, Model model) throws Exception{
    	
    	ParamMap paramMap = getParamMap(request);
     	
		// 로그인 회원 정보
    	ResultDataMap adminStaffInfo = loginUserHelper.getAdminStaffInfo();
		paramMap.setParameter("idx", adminStaffInfo.getString("idx"));
 		model.addAttribute("staffList",adminStaffService.getStaffSimpleInfo(paramMap));
 		
       	String url = "/front/board/job.do";
       	if("admin".equals(gubun)){
       		url = "/admin/board/job.do";
        }
		
    	ProcessResultData processResultData = new ProcessResultData();
		try {
			
			boardService.updateBoardJobFile(paramMap,request);
			
			model.addAttribute("searchMap", paramMap);
			
			processResultData.setResultCodeType(ResultCodeType.SUCCESS);
			processResultData.setReturnUrl(url);
			
		} catch (ProcessResultException pre) {
			processResultData.setResultCodeType(pre.getResultCodeType());
			processResultData.setCallback(JavaScriptUtil.historyBack());
			processResultData.setMessage(pre.getMessage());
		}
		
		return processResultHelper.send(model, processResultData);
		
    }
	
	/**
	 * 채용공고 삭제
	 * @param request
	 * @param gubun
	 * @param model
	 * @return
	 * @throws Exception
	 */
	@RequestMapping(value="/{gubun}/board/board_JobDelete.do")
    public String deleteBoardJob(HttpServletRequest request, @PathVariable String gubun, Model model) throws Exception{

    	ParamMap paramMap = getParamMap(request);
   	
		// 로그인 회원 정보
    	ResultDataMap adminStaffInfo = loginUserHelper.getAdminStaffInfo();
		paramMap.setParameter("idx", adminStaffInfo.getString("idx"));
 		model.addAttribute("staffList",adminStaffService.getStaffSimpleInfo(paramMap));
		
       	String url = "/front/board/job.do";
       	if("admin".equals(gubun)){
       		url = "/admin/board/job.do";
        }
		
    	ProcessResultData processResultData = new ProcessResultData();
		try {
			
			boardService.deleteBoardJob(paramMap);
			
			model.addAttribute("searchMap", paramMap);
			
			processResultData.setResultCodeType(ResultCodeType.SUCCESS);
			processResultData.setReturnUrl(url);
			
		} catch (ProcessResultException pre) {
			processResultData.setResultCodeType(pre.getResultCodeType());
			processResultData.setCallback(JavaScriptUtil.historyBack());
			processResultData.setMessage(pre.getMessage());
		}
		
		return processResultHelper.send(model, processResultData);
		
    }
	
	/**
	 * Q&A 리스트
	 * @param request
	 * @param gubun
	 * @param model
	 * @return
	 * @throws Exception
	 */
	@RequestMapping(value={"/{gubun}/board/qna","/{gubun}/board/my/qna"})
    public String selectBoardQnaList(HttpServletRequest request, @PathVariable String gubun, Model  model) throws Exception {
    	
    	ParamMap paramMap = getParamMap(request);
    	String action = request.getRequestURI() ;
    	String jspPath = "/front/board/board_Qna_CU";
		paramMap.setParameter("action", action);
		paramMap.setParameter("boardIdx", "qna");
		
		if(StringUtils.equals("/admin/board/qna.do" , action)||StringUtils.equals("/admin/board/my/qna.do" , action)){
			jspPath = "/admin/board/board_Qna";
		}
		
    	if(StringUtils.equals("/admin/board/my/qna.do" , action)){
    		paramMap.setParameter("search_my_check", "Y");
     	}

		/** pageing */
		PaginationInfo paginationInfo = pageHelper.getPaginationInfo(paramMap);
   	
    	ResultDataMap adminStaffInfo = loginUserHelper.getAdminStaffInfo();
		// 회원 아이디 설정
    	/*if(adminStaffInfo != null){
    		//내업체 조회시 idx정보 필요
    		paramMap.setParameter("idx", adminStaffInfo.getString("idx"));
    	}*/
    	
    	// 분석담당자 목록 - 담당자 지정용
		List<CommonCode> analysisManagerList = selectBoxHelper.getAnalysisManagerList();
		analysisManagerList.add(0, new CommonCode("", "전체"));
		model.addAttribute("analysisManagerList", analysisManagerList);
		
		if(request.getParameter("idx") == null){
			if(adminStaffInfo != null){
			paramMap.setParameter("idx",adminStaffInfo.getString("idx"));
			}
		}
		
		// 페이지 사이즈 목록
		paginationInfo.setTotalRecordCount(boardService.selectBoardQnaListTotCnt_S(paramMap));
		
		//게시물 목록
		model.addAttribute("qnaList", boardService.selectBoardQnaList(paramMap));
		
        model.addAttribute("paginationInfo", paginationInfo);
		model.addAttribute("searchMap", paramMap);

		return processResultHelper.send(model, jspPath);
        
    }
	
	/**
	 * Q&A 등록화면 이동
	 * @param request
	 * @param gubun
	 * @param model
	 * @return
	 * @throws Exception
	 */
	@RequestMapping(value="/{gubun}/board/board_QnaAdd.do")
    public String selectBoardQnaRegist(HttpServletRequest request, @PathVariable String gubun, Model model)  throws Exception {
     	
    	ParamMap paramMap = getParamMap(request);

  
    	// 로그인 회원 정보
    	ResultDataMap frontUserInfo = loginUserHelper.getFrontUserInfo();
    			
    	// 로그인 관리자 정보
    	ResultDataMap adminStaffInfo = loginUserHelper.getAdminStaffInfo();
		// 회원 아이디 설정
    	
    	if(adminStaffInfo != null){
    		paramMap.setParameter("idx", adminStaffInfo.getString("idx"));
    		model.addAttribute("staffList",adminStaffService.getStaffSimpleInfo(paramMap));
    	}

    	if(frontUserInfo != null){
    		paramMap.setParameter("mpId", frontUserInfo.getString("mpId"));
 			model.addAttribute("memberInfo", memberService.getMember(paramMap));
    	}
    	
    	String jspPath = "/front/board/board_QnaRegist_CU";
		
    	if("admin".equals(gubun)){
    		jspPath = "/admin/board/board_QnaRegist";
	    } 

		return processResultHelper.send(model, jspPath);
		
    }
	
	/**
	 * 사이트2 > 게시판 등록화면 이동
	 * @param request
	 * @param gubun
	 * @param model
	 * @return
	 * @throws Exception
	 */
	@RequestMapping(value="/{gubun}/board/board6Add.do")
    public String selectBoard6Regist(HttpServletRequest request, @PathVariable String gubun, Model model)  throws Exception {
     	
    	ParamMap paramMap = getParamMap(request);

  
    	// 로그인 회원 정보
    	ResultDataMap frontUserInfo = loginUserHelper.getFrontUserInfo();
    			
    	// 로그인 관리자 정보
    	ResultDataMap adminStaffInfo = loginUserHelper.getAdminStaffInfo();
		// 회원 아이디 설정
    	
    	if(adminStaffInfo != null){
    		paramMap.setParameter("idx", adminStaffInfo.getString("idx"));
    		model.addAttribute("staffList",adminStaffService.getStaffSimpleInfo(paramMap));
    	}

    	if(frontUserInfo != null){
    		paramMap.setParameter("mpId", frontUserInfo.getString("mpId"));
 			model.addAttribute("memberInfo", memberService.getMember(paramMap));
    	}
    	
    	String jspPath = "/front/board/board6Regist_CU";
		
    	if("admin".equals(gubun)){
    		jspPath = "/admin/board/board6Regist";
	    } 

		return processResultHelper.send(model, jspPath);
		
    }
	
	/**
	 * 사이트2 > 게시판
	 * @param request
	 * @param gubun
	 * @param model
	 * @return
	 * @throws Exception
	 */
	@RequestMapping(value={"/{gubun}/board/board6","/{gubun}/board/my/board6"})
    public String selectBoard6List(HttpServletRequest request, @PathVariable String gubun, Model  model) throws Exception {
    	
    	ParamMap paramMap = getParamMap(request);
    	String action = request.getRequestURI() ;
    	String jspPath = "/front/board/board6_CU";
		paramMap.setParameter("action", action);
		paramMap.setParameter("boardIdx", "board6");
		
		if(StringUtils.equals("/admin/board/board6.do" , action)||StringUtils.equals("/admin/board/my/board6.do" , action)){
			jspPath = "/admin/board/board6";
		}
		
    	if(StringUtils.equals("/admin/board/my/board6.do" , action)){
    		paramMap.setParameter("search_my_check", "Y");
     	}

		/** pageing */
		PaginationInfo paginationInfo = pageHelper.getPaginationInfo(paramMap);
    	ResultDataMap adminStaffInfo = loginUserHelper.getAdminStaffInfo();
    	
    	// 분석담당자 목록 - 담당자 지정용
		List<CommonCode> analysisManagerList = selectBoxHelper.getAnalysisManagerList();
		analysisManagerList.add(0, new CommonCode("", "전체"));
		model.addAttribute("analysisManagerList", analysisManagerList);
		
		if(request.getParameter("idx") == null){
			if(adminStaffInfo!=null){
				paramMap.setParameter("idx",adminStaffInfo.getString("idx"));
			}
		}
 		
		// 페이지 사이즈 목록
		paginationInfo.setTotalRecordCount(boardService.selectBoard6ListTotCnt_S(paramMap));
		
		//게시물 목록
		model.addAttribute("qnaList", boardService.selectBoard6List(paramMap));
		
        model.addAttribute("paginationInfo", paginationInfo);
		model.addAttribute("searchMap", paramMap);

		return processResultHelper.send(model, jspPath);
        
    }
	
	/**
	 * 포인트게시판 등록화면 이동
	 * @param request
	 * @param gubun
	 * @param model
	 * @return
	 * @throws Exception
	 */
	@RequestMapping(value="/{gubun}/board/board_PointAdd.do")
    public String selectBoardPointRegist(HttpServletRequest request, @PathVariable String gubun, Model model)  throws Exception {
     	
    	ParamMap paramMap = getParamMap(request);

  
    	// 로그인 회원 정보
    	ResultDataMap frontUserInfo = loginUserHelper.getFrontUserInfo();
    			
    	// 로그인 관리자 정보
    	ResultDataMap adminStaffInfo = loginUserHelper.getAdminStaffInfo();
		// 회원 아이디 설정
    	
    	if(adminStaffInfo != null){
    		paramMap.setParameter("idx", adminStaffInfo.getString("idx"));
    		model.addAttribute("staffList",adminStaffService.getStaffSimpleInfo(paramMap));
    	}

    	if(frontUserInfo != null){
    		paramMap.setParameter("mpId", frontUserInfo.getString("mpId"));
 			model.addAttribute("memberInfo", memberService.getMember(paramMap));
    	}
    	
    	String jspPath = "/front/board/board_PointRegist_CU";
		
    	if("admin".equals(gubun)){
    		jspPath = "/admin/board/board_PointRegist";
	    } 

		return processResultHelper.send(model, jspPath);
		
    }
	
	/**
	 * Q&A 등록
	 * @param request
	 * @param gubun
	 * @param model
	 * @return
	 * @throws Exception
	 */
	@RequestMapping(value="/{gubun}/board/board_QnaInsert.do")
    public String insertBoardQna(HttpServletRequest request, @PathVariable String gubun, Model model)  throws Exception {
 
    	ParamMap paramMap = getParamMap(request);

    	
		//관리자 로그인 정보
    	ResultDataMap adminStaffInfo = loginUserHelper.getAdminStaffInfo();
		//사용자 로그인 회원 정보
    	ResultDataMap frontUserInfo = loginUserHelper.getFrontUserInfo();

    	
    	//관리자가 로그인한 경우
    	if(adminStaffInfo != null){
        	paramMap.setParameter("idNum", adminStaffInfo.getString("idx"));
    		//model.addAttribute("staffList",adminStaffService.getStaffSimpleInfo(paramMap));
    	}else{
    	 
	    	if(frontUserInfo != null){
	     		paramMap.setParameter("id", frontUserInfo.getString("mpId"));
	     		//paramMap.setParameter("mpId", frontUserInfo.getString("mpId"));
				//model.addAttribute("memberInfo", memberService.getMember(paramMap));
	    	}
    	}
   		 
   	
		String url = "/front/board/qna.do";

		if("admin".equals(gubun)) 
    		url = "/admin/board/qna.do";
    	
    	ProcessResultData processResultData = new ProcessResultData();
		try {
			
	    	boardService.insertBoardQna(paramMap, request);

			processResultData.setResultCodeType(ResultCodeType.SUCCESS);
			processResultData.setReturnUrl(url);
			
		} catch (ProcessResultException pre) {
			processResultData.setResultCodeType(pre.getResultCodeType());
			processResultData.setCallback(JavaScriptUtil.historyBack());
			processResultData.setMessage(pre.getMessage());
			
		}
		
		return processResultHelper.send(model, processResultData);
    	
    	
    }
	
	/**
	 * 사이트2 > 게시판 등록
	 * @param request
	 * @param gubun
	 * @param model
	 * @return
	 * @throws Exception
	 */
	@RequestMapping(value="/{gubun}/board/board6Insert.do")
    public String insertBoard6(HttpServletRequest request, @PathVariable String gubun, Model model)  throws Exception {
    	ParamMap paramMap = getParamMap(request);
    	
		//관리자 로그인 정보
    	ResultDataMap adminStaffInfo = loginUserHelper.getAdminStaffInfo();
		//사용자 로그인 회원 정보
    	ResultDataMap frontUserInfo = loginUserHelper.getFrontUserInfo();
    	
    	//관리자가 로그인한 경우
    	if(adminStaffInfo != null){
        	paramMap.setParameter("idNum", adminStaffInfo.getString("idx"));
    	}else{
	    	if(frontUserInfo != null){
	     		paramMap.setParameter("id", frontUserInfo.getString("mpId"));
	    	}
    	}
   		 
		String url = "/front/board/board6.do";

		if("admin".equals(gubun)) 
    		url = "/admin/board/board6.do";
    	
    	ProcessResultData processResultData = new ProcessResultData();
		try {
			
	    	boardService.insertBoard6(paramMap, request);

			processResultData.setResultCodeType(ResultCodeType.SUCCESS);
			processResultData.setReturnUrl(url);
			
		} catch (ProcessResultException pre) {
			processResultData.setResultCodeType(pre.getResultCodeType());
			processResultData.setCallback(JavaScriptUtil.historyBack());
			processResultData.setMessage(pre.getMessage());
			
		}
		
		return processResultHelper.send(model, processResultData);
    	
    	
    }
	
	/**
	 * 칭찬합시다 등록
	 * @param request
	 * @param gubun
	 * @param model
	 * @return
	 * @throws Exception
	 */
	@RequestMapping(value="/{gubun}/board/board_PointInsert.do")
    public String insertBoardPoint(HttpServletRequest request, @PathVariable String gubun, Model model)  throws Exception {
 
    	ParamMap paramMap = getParamMap(request);
    	
		//관리자 로그인 정보
    	ResultDataMap adminStaffInfo = loginUserHelper.getAdminStaffInfo();
		//사용자 로그인 회원 정보
    	ResultDataMap frontUserInfo = loginUserHelper.getFrontUserInfo();

    	//관리자가 로그인한 경우
    	if(adminStaffInfo != null){
        	paramMap.setParameter("idNum", adminStaffInfo.getString("idx"));
    	}else{
    	 
	    	if(frontUserInfo != null){
	     		paramMap.setParameter("id", frontUserInfo.getString("mpId"));
	    	}
    	}
   	
		String url = "/front/board/point.do";

		if("admin".equals(gubun)) 
    		url = "/admin/board/point.do";
    	
    	ProcessResultData processResultData = new ProcessResultData();
		try {
			
	    	boardService.insertBoardPoint(paramMap, request);

			processResultData.setResultCodeType(ResultCodeType.SUCCESS);
			processResultData.setReturnUrl(url);
			
		} catch (ProcessResultException pre) {
			processResultData.setResultCodeType(pre.getResultCodeType());
			processResultData.setCallback(JavaScriptUtil.historyBack());
			processResultData.setMessage(pre.getMessage());
			
		}
		
		return processResultHelper.send(model, processResultData);
    	
    	
    }
	
	/**
	 * Q&A 상세
	 * @param request
	 * @param gubun
	 * @param model
	 * @return
	 * @throws Exception
	 */
	@RequestMapping(value="/{gubun}/board/board_QnaView.do")
    public String selectBoardQnaView(HttpServletRequest request, @PathVariable String gubun, Model model)  throws Exception {
    	
    	ParamMap paramMap = getParamMap(request);
		
		// 로그인 회원 정보
    	ResultDataMap frontUserInfo = loginUserHelper.getFrontUserInfo();
    			
    	ResultDataMap adminStaffInfo = loginUserHelper.getAdminStaffInfo();
		// 회원 아이디 설정
    	
    	if(adminStaffInfo != null){
    		paramMap.setParameter("idx", adminStaffInfo.getString("idx"));
        	paramMap.setParameter("idNum", adminStaffInfo.getString("idx"));
    		
    	}

    	String jspPath =  "/front/board/board_QnaView_CU";
    	
    	if("admin".equals(gubun)){
    		jspPath = "/admin/board/board_QnaView";
	    } 
			
		//게시물조회
//    	if("admin".equals(gubun)){
//    		model.addAttribute("qnaView",boardService.selectBoardQnaView(paramMap));
//	    } else{
//	    	model.addAttribute("qnaView",boardService.selectBoardQnaViewUpdCnt(paramMap));
//	    }
    	
    	model.addAttribute("qnaView",boardService.selectBoardQnaViewUpdCnt(paramMap));
		
		
		//조회조건
		model.addAttribute("searchMap", paramMap);
		
		return processResultHelper.send(model, jspPath);
		
    }
	
	/**
	 * 사이트2 > 게시판 상세
	 * @param request
	 * @param gubun
	 * @param model
	 * @return
	 * @throws Exception
	 */
	@RequestMapping(value="/{gubun}/board/board6View.do")
    public String selectBoard6View(HttpServletRequest request, @PathVariable String gubun, Model model)  throws Exception {
    	
    	ParamMap paramMap = getParamMap(request);
		
		// 로그인 회원 정보
    	ResultDataMap frontUserInfo = loginUserHelper.getFrontUserInfo();
    			
    	ResultDataMap adminStaffInfo = loginUserHelper.getAdminStaffInfo();
		// 회원 아이디 설정
    	
    	if(adminStaffInfo != null){
    		paramMap.setParameter("idx", adminStaffInfo.getString("idx"));
        	paramMap.setParameter("idNum", adminStaffInfo.getString("idx"));
    		
    	}

    	String jspPath =  "/front/board/board6View_CU";
    	
    	if("admin".equals(gubun)){
    		jspPath = "/admin/board/board6View";
	    } 
			
    	model.addAttribute("qnaView",boardService.selectBoard6ViewUpdCnt(paramMap));
		
		
		//조회조건
		model.addAttribute("searchMap", paramMap);
		
		return processResultHelper.send(model, jspPath);
		
    }
	
	/**
	 * 칭찬합시다 상세
	 * @param request
	 * @param gubun
	 * @param model
	 * @return
	 * @throws Exception
	 */
	@RequestMapping(value="/{gubun}/board/board_PointView.do")
    public String selectBoardPointView(HttpServletRequest request, @PathVariable String gubun, Model model)  throws Exception {
    	
    	ParamMap paramMap = getParamMap(request);
		
		// 로그인 회원 정보
    	ResultDataMap frontUserInfo = loginUserHelper.getFrontUserInfo();
    			
    	ResultDataMap adminStaffInfo = loginUserHelper.getAdminStaffInfo();
		// 회원 아이디 설정
    	
    	if(adminStaffInfo != null){
    		paramMap.setParameter("idx", adminStaffInfo.getString("idx"));
        	paramMap.setParameter("idNum", adminStaffInfo.getString("idx"));
    		
    	}

    	String jspPath =  "/front/board/board_PointView_CU";
    	
    	if("admin".equals(gubun)){
    		jspPath = "/admin/board/board_PointView";
	    } 
			
		//게시물조회
//    	if("admin".equals(gubun)){
//    		model.addAttribute("pointView",boardService.selectBoardPointView(paramMap));
//	    } else{
//	    	model.addAttribute("pointView",boardService.selectBoardPointViewUpdCnt(paramMap));
//	    }
    	
    	model.addAttribute("pointView",boardService.selectBoardPointViewUpdCnt(paramMap));
		
		
		//조회조건
		model.addAttribute("searchMap", paramMap);
		
		return processResultHelper.send(model, jspPath);
		
    }
	
	/**
	 * Q&A 수정화면으로 이동
	 * @param request
	 * @param gubun
	 * @param model
	 * @return
	 * @throws Exception
	 */
	@RequestMapping(value="/{gubun}/board/board_QnaUpdateView.do")
    public String updateBoardQnaView(HttpServletRequest request, @PathVariable String gubun, Model  model) throws Exception{
    	
    	ParamMap paramMap = getParamMap(request);
    	
		// 로그인 회원 정보
    	ResultDataMap frontUserInfo = loginUserHelper.getFrontUserInfo();
    			
    	ResultDataMap adminStaffInfo = loginUserHelper.getAdminStaffInfo();
		// 회원 아이디 설정
    	
    	if(adminStaffInfo != null){
    		paramMap.setParameter("idx", adminStaffInfo.getString("idx"));
        	paramMap.setParameter("idNum", adminStaffInfo.getString("idx"));
        	//model.addAttribute("staffList",adminStaffService.getStaffSimpleInfo(paramMap));
    	}
    	/*
    	if(frontUserInfo != null){
    		paramMap.setParameter("mpId", frontUserInfo.getString("mpId"));
			model.addAttribute("memberInfo", memberService.getMember(paramMap));
    	}
    	*/
    	model.addAttribute("qnaView",boardService.selectBoardQnaView(paramMap));
    	model.addAttribute("search",paramMap);


    	String jspPath =  "/front/board/board_QnaRegist_CU";

    	if("admin".equals(gubun)){
    		jspPath = "/admin/board/board_QnaRegist";
	    } 

    	return processResultHelper.send(model, jspPath);
		
    }
	
	/**
	 * 사이트2 > 게시판 수정화면으로 이동
	 * @param request
	 * @param gubun
	 * @param model
	 * @return
	 * @throws Exception
	 */
	@RequestMapping(value="/{gubun}/board/board6UpdateView.do")
    public String updateBoard6View(HttpServletRequest request, @PathVariable String gubun, Model  model) throws Exception{
    	
    	ParamMap paramMap = getParamMap(request);
    	
		// 로그인 회원 정보
    	ResultDataMap frontUserInfo = loginUserHelper.getFrontUserInfo();
    			
    	ResultDataMap adminStaffInfo = loginUserHelper.getAdminStaffInfo();
		// 회원 아이디 설정
    	
    	if(adminStaffInfo != null){
    		paramMap.setParameter("idx", adminStaffInfo.getString("idx"));
        	paramMap.setParameter("idNum", adminStaffInfo.getString("idx"));
    	}
    	model.addAttribute("qnaView",boardService.selectBoard6View(paramMap));
    	model.addAttribute("search",paramMap);


    	String jspPath =  "/front/board/board6Regist_CU";

    	if("admin".equals(gubun)){
    		jspPath = "/admin/board/board6Regist";
	    } 

    	return processResultHelper.send(model, jspPath);
		
    }
	
	/**
	 * 칟찬합시다 수정화면으로 이동
	 * @param request
	 * @param gubun
	 * @param model
	 * @return
	 * @throws Exception
	 */
	@RequestMapping(value="/{gubun}/board/board_PointUpdateView.do")
    public String updateBoardPointView(HttpServletRequest request, @PathVariable String gubun, Model  model) throws Exception{
    	
    	ParamMap paramMap = getParamMap(request);
    	
		// 로그인 회원 정보
    	ResultDataMap frontUserInfo = loginUserHelper.getFrontUserInfo();
    			
    	ResultDataMap adminStaffInfo = loginUserHelper.getAdminStaffInfo();
		// 회원 아이디 설정
    	
    	if(adminStaffInfo != null){
    		paramMap.setParameter("idx", adminStaffInfo.getString("idx"));
        	paramMap.setParameter("idNum", adminStaffInfo.getString("idx"));
    	}
    	
    	model.addAttribute("pointView",boardService.selectBoardPointView(paramMap));
    	model.addAttribute("search",paramMap);


    	String jspPath =  "/front/board/board_PointRegist_CU";

    	if("admin".equals(gubun)){
    		jspPath = "/admin/board/board_PointRegist";
	    } 

    	return processResultHelper.send(model, jspPath);
		
    }
	
	@RequestMapping("/{gubun}/board/board_PointReply")
	public String board_PointReply(HttpServletRequest request, Model model) {

		ParamMap paramMap = getParamMap(request);
		
		ProcessResultData processResultData = new ProcessResultData();
		
		try {
			
			ResultDataList resultList = boardService.selectBoardPointReplay(paramMap);
			int reply_no_cnt = 0;
			
			for (ResultDataMap resultMap : resultList) {
				if(resultMap!=null){
					if(paramMap.getInteger("no")==resultMap.getInteger("tplBoardIdx")){
						//해당 게시물번호로 지급된내역있음
						reply_no_cnt = reply_no_cnt + 1;
					}
					
					if((paramMap.getString("replayDate")).equals(resultMap.getString("replyRegdate"))){
						//해당일에 지급된 내역있음
						reply_no_cnt = reply_no_cnt + 1;
					}
				}
			}
			
			if(reply_no_cnt==0){
				//지급가능상태
				//해당 업체 포인트정보 불러온 후, 포인트업데이트 및 지급처리
				//100->1000P로 변경, 2021-12-03
				paramMap.setParameter("lid",paramMap.getString("id"));
				ResultDataMap pointInfo = pointService.getPointInfo(paramMap);
				int tmi_tpoint = 0;
				int tmi_point = 0;
				int tpl_point_send_db = 1000;
				String tmi_id = "";
				
				if(pointInfo!=null){
					tmi_id = pointInfo.getString("tmi_id");
					tmi_tpoint = pointInfo.getInteger("tmi_tpoint");
					tmi_point = pointInfo.getInteger("tmi_point");
					paramMap.setParameter("tmi_prePoint",tmi_point); //변경전 포인트 (2021.09.02)
										
					tmi_tpoint = tmi_tpoint + tpl_point_send_db;
	                tmi_point = tmi_point + tpl_point_send_db;
	                
	                paramMap.setParameter("tmi_tpoint",tmi_tpoint);
	                paramMap.setParameter("tmi_point",tmi_point);
	                paramMap.setParameter("tmi_id",tmi_id);
	                paramMap.setParameter("tpl_txt","댓글 1000 포인트");
	            	paramMap.setParameter("tpl_point",tpl_point_send_db);
	            	paramMap.setParameter("tpl_type","1");
	            	paramMap.setParameter("tpl_type2","");
	            	paramMap.setParameter("tpl_state","2");
	            	paramMap.setParameter("tpl_category","댓글");
	            	paramMap.setParameter("tpl_board_idx",paramMap.getString("no"));
	            	paramMap.setParameter("tpl_board_regdate",paramMap.getString("replayDate"));
	        		paramMap.setParameter("tpl_ip",IpUtil.getIpFromRequest(request));
	        		paramMap.setParameter("mpNum",pointInfo.getString("fk_tmi_mpNum"));
	                
	                if (pointService.insertPointList(paramMap)) {
	                	processResultData.setMessage("포인트지급이 완료되었습니다.");
	        		} else {
	        			processResultData.setMessage("포인트지급이 실패하였습니다.");
	        		}
				}
				
				if (pointService.updatePointInfo2(paramMap)) {
        			processResultData.setMessage("포인트지급이 완료되었습니다.");
        		} else {
        			processResultData.setMessage("포인트지급이 실패하였습니다.");
        		}
			}else{
				processResultData.setMessage("포인트지급은 해당 댓글에 1회/ 하루 1회만 지급가능합니다.");
			}
		} catch (ProcessResultException pre) {
			processResultData.setResultCodeType(pre.getResultCodeType());
			processResultData.setCallback(JavaScriptUtil.historyBack());
		}
		
		return processResultHelper.send(model, processResultData);
	}
	
	/**
	 * Q&A 수정
	 * @param request
	 * @param gubun
	 * @param model
	 * @return
	 * @throws Exception
	 */
	@RequestMapping(value="/{gubun}/board/board_QnaUpdate.do")
    public String updateBoardQna(HttpServletRequest request, @PathVariable String gubun, Model model)
    		throws Exception{
    	
    	ParamMap paramMap = getParamMap(request);
    	
		// 로그인 회원 정보
    	ResultDataMap frontUserInfo = loginUserHelper.getFrontUserInfo();
    			
    	ResultDataMap adminStaffInfo = loginUserHelper.getAdminStaffInfo();
		// 회원 아이디 설정
    	
    	if(adminStaffInfo != null){
        	paramMap.setParameter("idNum", adminStaffInfo.getString("idx"));
    		paramMap.setParameter("idx", adminStaffInfo.getString("idx"));
    		//model.addAttribute("staffList",adminStaffService.getStaffSimpleInfo(paramMap));
    		
    	}
    	
    	if(frontUserInfo != null){
       		paramMap.setParameter("id", frontUserInfo.getString("mpId"));
    		//paramMap.setParameter("mpId", frontUserInfo.getString("mpId"));
			//model.addAttribute("memberInfo", memberService.getMember(paramMap));
    	}
    	
    	String url =  "/front/board/qna.do";

    	if("admin".equals(gubun)){
    		url = "/admin/board/qna.do";
	    } 
    	ProcessResultData processResultData = new ProcessResultData();
		try {
	    	//게시물수정
			boardService.updateBoardQna(paramMap, request);
			
	    	model.addAttribute("search",paramMap);
	
			processResultData.setResultCodeType(ResultCodeType.SUCCESS);
			processResultData.setReturnUrl(url);
			
		} catch (ProcessResultException pre) {
			processResultData.setResultCodeType(pre.getResultCodeType());
			processResultData.setCallback(JavaScriptUtil.historyBack());
			processResultData.setMessage(pre.getMessage());
		}
		
		return processResultHelper.send(model, processResultData);
		
    }
	
	/**
	 * 사이트2 > 게시판 수정
	 * @param request
	 * @param gubun
	 * @param model
	 * @return
	 * @throws Exception
	 */
	@RequestMapping(value="/{gubun}/board/board6Update.do")
    public String updateBoard6(HttpServletRequest request, @PathVariable String gubun, Model model)
    		throws Exception{
    	
    	ParamMap paramMap = getParamMap(request);
    	
		// 로그인 회원 정보
    	ResultDataMap frontUserInfo = loginUserHelper.getFrontUserInfo();
    			
    	ResultDataMap adminStaffInfo = loginUserHelper.getAdminStaffInfo();
		// 회원 아이디 설정
    	
    	if(adminStaffInfo != null){
        	paramMap.setParameter("idNum", adminStaffInfo.getString("idx"));
    		paramMap.setParameter("idx", adminStaffInfo.getString("idx"));
    	}
    	
    	if(frontUserInfo != null){
       		paramMap.setParameter("id", frontUserInfo.getString("mpId"));
    	}
    	
    	String url =  "/front/board/board6.do";

    	if("admin".equals(gubun)){
    		url = "/admin/board/board6.do";
	    } 
    	ProcessResultData processResultData = new ProcessResultData();
		try {
	    	//게시물수정
			boardService.updateBoard6(paramMap, request);
			
	    	model.addAttribute("search",paramMap);
	
			processResultData.setResultCodeType(ResultCodeType.SUCCESS);
			processResultData.setReturnUrl(url);
			
		} catch (ProcessResultException pre) {
			processResultData.setResultCodeType(pre.getResultCodeType());
			processResultData.setCallback(JavaScriptUtil.historyBack());
			processResultData.setMessage(pre.getMessage());
		}
		
		return processResultHelper.send(model, processResultData);
		
    }
	
	/**
	 * 칭찬합시다 수정
	 * @param request
	 * @param gubun
	 * @param model
	 * @return
	 * @throws Exception
	 */
	@RequestMapping(value="/{gubun}/board/board_PointUpdate.do")
    public String updateBoardPoint(HttpServletRequest request, @PathVariable String gubun, Model model)
    		throws Exception{
    	
    	ParamMap paramMap = getParamMap(request);
    	
		// 로그인 회원 정보
    	ResultDataMap frontUserInfo = loginUserHelper.getFrontUserInfo();
    			
    	ResultDataMap adminStaffInfo = loginUserHelper.getAdminStaffInfo();
		// 회원 아이디 설정
    	
    	if(adminStaffInfo != null){
        	paramMap.setParameter("idNum", adminStaffInfo.getString("idx"));
    		paramMap.setParameter("idx", adminStaffInfo.getString("idx"));
    	}
    	
    	if(frontUserInfo != null){
       		paramMap.setParameter("id", frontUserInfo.getString("mpId"));
    	}
    	
    	String url =  "/front/board/point.do";

    	if("admin".equals(gubun)){
    		url = "/admin/board/point.do";
	    } 
    	ProcessResultData processResultData = new ProcessResultData();
		try {
	    	//게시물수정
			boardService.updateBoardPoint(paramMap, request);
			
	    	model.addAttribute("search",paramMap);
	
			processResultData.setResultCodeType(ResultCodeType.SUCCESS);
			processResultData.setReturnUrl(url);
			
		} catch (ProcessResultException pre) {
			processResultData.setResultCodeType(pre.getResultCodeType());
			processResultData.setCallback(JavaScriptUtil.historyBack());
			processResultData.setMessage(pre.getMessage());
		}
		
		return processResultHelper.send(model, processResultData);
		
    }
	
	/**
	 * Q&A 삭제
	 * @param request
	 * @param gubun
	 * @param model
	 * @return
	 * @throws Exception
	 */
	@RequestMapping(value="/{gubun}/board/board_QnaDelete.do")
    public String deleteBoardQna(HttpServletRequest request, @PathVariable String gubun, Model model) throws Exception{

    	ParamMap paramMap = getParamMap(request);
    	
    	String url =  "/front/board/qna.do";
		
		if("admin".equals(gubun)){
			url =  "/admin/board/qna.do";
	    } 
		
    	ProcessResultData processResultData = new ProcessResultData();
		try {
			
			//게시물삭제
			boardService.deleteBoardQna(paramMap);
			
	    	model.addAttribute("search",paramMap);
	
			processResultData.setResultCodeType(ResultCodeType.SUCCESS);
			processResultData.setReturnUrl(url);
			
		} catch (ProcessResultException pre) {
			processResultData.setResultCodeType(pre.getResultCodeType());
			processResultData.setCallback(JavaScriptUtil.historyBack());
			processResultData.setMessage(pre.getMessage());
		}
		
		return processResultHelper.send(model, processResultData);
   }
	
	/**
	 * 사이트2 > 게시판 삭제
	 * @param request
	 * @param gubun
	 * @param model
	 * @return
	 * @throws Exception
	 */
	@RequestMapping(value="/{gubun}/board/board6Delete.do")
    public String deleteBoard6(HttpServletRequest request, @PathVariable String gubun, Model model) throws Exception{

    	ParamMap paramMap = getParamMap(request);
    	
    	String url =  "/front/board/board6.do";
		
		if("admin".equals(gubun)){
			url =  "/admin/board/board6.do";
	    } 
		
    	ProcessResultData processResultData = new ProcessResultData();
		try {
			
			//게시물삭제
			boardService.deleteBoard6(paramMap);
			
	    	model.addAttribute("search",paramMap);
	
			processResultData.setResultCodeType(ResultCodeType.SUCCESS);
			processResultData.setReturnUrl(url);
			
		} catch (ProcessResultException pre) {
			processResultData.setResultCodeType(pre.getResultCodeType());
			processResultData.setCallback(JavaScriptUtil.historyBack());
			processResultData.setMessage(pre.getMessage());
		}
		
		return processResultHelper.send(model, processResultData);
   }
	
	/**
	 * 칭찬합시다 삭제
	 * @param request
	 * @param gubun
	 * @param model
	 * @return
	 * @throws Exception
	 */
	@RequestMapping(value="/{gubun}/board/board_PointDelete.do")
    public String deleteBoardPoint(HttpServletRequest request, @PathVariable String gubun, Model model) throws Exception{

    	ParamMap paramMap = getParamMap(request);
    	
    	String url =  "/front/board/point.do";
		
		if("admin".equals(gubun)){
			url =  "/admin/board/point.do";
	    } 
		
    	ProcessResultData processResultData = new ProcessResultData();
		try {
			
			//게시물삭제
			boardService.deleteBoardPoint(paramMap);
			
	    	model.addAttribute("search",paramMap);
	
			processResultData.setResultCodeType(ResultCodeType.SUCCESS);
			processResultData.setReturnUrl(url);
			
		} catch (ProcessResultException pre) {
			processResultData.setResultCodeType(pre.getResultCodeType());
			processResultData.setCallback(JavaScriptUtil.historyBack());
			processResultData.setMessage(pre.getMessage());
		}
		
		return processResultHelper.send(model, processResultData);
   }
	
	/**
	 * Q&A 답글
	 * @param request
	 * @param gubun
	 * @param model
	 * @return
	 * @throws Exception
	 */
	@RequestMapping(value="/{gubun}/board/board_QnaAddReplyInsert.do")
    public String updateBoardQnaReply(HttpServletRequest request, @PathVariable String gubun, Model model) throws Exception{
    	
    	ParamMap paramMap = getParamMap(request);
    	
    	ResultDataMap adminStaffInfo = loginUserHelper.getAdminStaffInfo();
		// 회원 아이디 설정
    	
    	//관리자가 로그인한 경우
    	if(adminStaffInfo != null){
        	paramMap.setParameter("idNum", adminStaffInfo.getString("idx"));
        	//id는 화면에서 넘겨 받음.
    		
    	}else{
    		// 로그인 회원 정보
        	ResultDataMap frontUserInfo = loginUserHelper.getFrontUserInfo();
        			
    		//사용자가 로그인한경우 id세션정보에서 추출함.
	    	if(frontUserInfo != null){
	       		paramMap.setParameter("id", frontUserInfo.getString("mpId"));
	    	}
    	}
    	
    	String url =  "/front/board/qna.do";
		
		if("admin".equals(gubun)){
			url =  "/admin/board/qna.do";
	    } 
		
    	ProcessResultData processResultData = new ProcessResultData();
		try {
	    	boardService.insertBoardQnaReply(paramMap, request);

			model.addAttribute("search",paramMap);
	
			processResultData.setResultCodeType(ResultCodeType.SUCCESS);
			processResultData.setReturnUrl(url);
			
		} catch (ProcessResultException pre) {
			processResultData.setResultCodeType(pre.getResultCodeType());
			processResultData.setCallback(JavaScriptUtil.historyBack());
			processResultData.setMessage(pre.getMessage());
		}
		
		return processResultHelper.send(model, processResultData);
    	
    }
	
	/**
	 * 사이트2 > 게시판 답글
	 * @param request
	 * @param gubun
	 * @param model
	 * @return
	 * @throws Exception
	 */
	@RequestMapping(value="/{gubun}/board/board6AddReplyInsert.do")
    public String updateBoard6Reply(HttpServletRequest request, @PathVariable String gubun, Model model) throws Exception{
    	
    	ParamMap paramMap = getParamMap(request);
    	
    	ResultDataMap adminStaffInfo = loginUserHelper.getAdminStaffInfo();
		// 회원 아이디 설정
    	
    	//관리자가 로그인한 경우
    	if(adminStaffInfo != null){
        	paramMap.setParameter("idNum", adminStaffInfo.getString("idx"));
        	//id는 화면에서 넘겨 받음.
    		
    	}else{
    		// 로그인 회원 정보
        	ResultDataMap frontUserInfo = loginUserHelper.getFrontUserInfo();
        			
    		//사용자가 로그인한경우 id세션정보에서 추출함.
	    	if(frontUserInfo != null){
	       		paramMap.setParameter("id", frontUserInfo.getString("mpId"));
	    	}
    	}
    	
    	String url =  "/front/board/board6.do";
		
		if("admin".equals(gubun)){
			url =  "/admin/boardboard6.do";
	    } 
		
    	ProcessResultData processResultData = new ProcessResultData();
		try {
	    	boardService.insertBoard6Reply(paramMap, request);

			model.addAttribute("search",paramMap);
	
			processResultData.setResultCodeType(ResultCodeType.SUCCESS);
			processResultData.setReturnUrl(url);
			
		} catch (ProcessResultException pre) {
			processResultData.setResultCodeType(pre.getResultCodeType());
			processResultData.setCallback(JavaScriptUtil.historyBack());
			processResultData.setMessage(pre.getMessage());
		}
		
		return processResultHelper.send(model, processResultData);
    	
    }
	
	/**
	 * 칭찬합시다 답글
	 * @param request
	 * @param gubun
	 * @param model
	 * @return
	 * @throws Exception
	 */
	@RequestMapping(value="/{gubun}/board/board_PointAddReplyInsert.do")
    public String updateBoardPointReply(HttpServletRequest request, @PathVariable String gubun, Model model) throws Exception{
    	
    	ParamMap paramMap = getParamMap(request);
    	
    	ResultDataMap adminStaffInfo = loginUserHelper.getAdminStaffInfo();
		// 회원 아이디 설정
    	
    	//관리자가 로그인한 경우
    	if(adminStaffInfo != null){
        	paramMap.setParameter("idNum", adminStaffInfo.getString("idx"));
        	//id는 화면에서 넘겨 받음.
    		
    	}else{
    		// 로그인 회원 정보
        	ResultDataMap frontUserInfo = loginUserHelper.getFrontUserInfo();
        			
    		//사용자가 로그인한경우 id세션정보에서 추출함.
	    	if(frontUserInfo != null){
	       		paramMap.setParameter("id", frontUserInfo.getString("mpId"));
	    	}
    	}
    	
    	String url =  "/front/board/point.do";
		
		if("admin".equals(gubun)){
			url =  "/admin/board/point.do";
	    } 
		
    	ProcessResultData processResultData = new ProcessResultData();
		try {
	    	boardService.insertBoardPointReply(paramMap, request);

			model.addAttribute("search",paramMap);
	
			processResultData.setResultCodeType(ResultCodeType.SUCCESS);
			processResultData.setReturnUrl(url);
			
		} catch (ProcessResultException pre) {
			processResultData.setResultCodeType(pre.getResultCodeType());
			processResultData.setCallback(JavaScriptUtil.historyBack());
			processResultData.setMessage(pre.getMessage());
		}
		
		return processResultHelper.send(model, processResultData);
    	
    }
	
	/**
	 * 포인트게시판 리스트
	 * @param request
	 * @param gubun
	 * @param model
	 * @return
	 * @throws Exception
	 */
	@RequestMapping(value={"/{gubun}/board/point","/{gubun}/board/analysis/point","/{gubun}/board/my/point"})
    public String selectBoardPointList(HttpServletRequest request, @PathVariable String gubun, Model  model) throws Exception {
    	
    	ParamMap paramMap = getParamMap(request);
    	String action = request.getRequestURI() ;
    	String jspPath = "/front/board/board_Point_CU";
		paramMap.setParameter("action", action);
		
		if(StringUtils.equals("/admin/board/point.do" , action) || StringUtils.equals("/admin/board/analysis/point.do" , action) || StringUtils.equals("/admin/board/my/point.do" , action)){
			jspPath = "/admin/board/board_Point";
		}
		
    	if(StringUtils.equals("/admin/board/my/point.do" , action)){
    		paramMap.setParameter("search_my_check", "Y");
     	}

		/** pageing */
		PaginationInfo paginationInfo = pageHelper.getPaginationInfo(paramMap);
   	
    	ResultDataMap adminStaffInfo = loginUserHelper.getAdminStaffInfo();
		// 회원 아이디 설정
    	
    	if(adminStaffInfo != null){
    		//내업체 조회시 idx정보 필요
    		paramMap.setParameter("idx", adminStaffInfo.getString("idx"));
    	}
 		
		ResultDataList resultList = boardService.selectBoardPointList(paramMap);
		
		// 페이지 사이즈 목록
		paginationInfo.setTotalRecordCount(resultList.size());
		
		//게시물 목록
		model.addAttribute("pointList", resultList);
		
        model.addAttribute("paginationInfo", paginationInfo);
		model.addAttribute("searchMap", paramMap);

		return processResultHelper.send(model, jspPath);
        
    }
	
	/**
	 * FAQ 리스트
	 * @param request
	 * @param gubun
	 * @param model
	 * @return
	 * @throws Exception
	 */
	@RequestMapping(value="/{gubun}/board/faq")
    public String selectBoardFaqList(HttpServletRequest request, @PathVariable String gubun, Model model) throws Exception {
    	
    	ParamMap paramMap = getParamMap(request);
    	
    	
		/** pageing */
		PaginationInfo paginationInfo = pageHelper.getPaginationInfo(paramMap);
		/*
		paginationInfo.setCurrentPageNo(paramMap.getInteger("pageIndex"));
		paginationInfo.setRecordCountPerPage(Constants.RECORD_COUNT_PER_PAGE_DEFAULT);
		paginationInfo.setPageSize(Constants.PAGE_SIZE_DEFAULT);
    	
		paramMap.setParameter("firstIndex", paramMap.getInteger("pageIndex") - 1);
		paramMap.setParameter("lastIndex", paginationInfo.getLastRecordIndex());
		paramMap.setParameter("recordCountPerPage", paginationInfo.getRecordCountPerPage());
		paramMap.setParameter("limitFirst", paramMap.getInteger("firstIndex") * paginationInfo.getRecordCountPerPage());
    		
		paramMap.setParameter("tableName", "nboard4");
		*/
		
		paginationInfo.setTotalRecordCount(boardService.selectBoardFaqListTotCnt_S(paramMap));
		
		model.addAttribute("searchMap", paramMap);
		model.addAttribute("faqList", boardService.selectBoardFaqList(paramMap));
        model.addAttribute("paginationInfo", paginationInfo);
 
        String jspPath = "/front/board/board_Faq_CU";
        if("admin".equals(gubun)){
        	jspPath = "/admin/board/board_Faq";
        } 

        return processResultHelper.send(model, jspPath);
    	
        
    }
	
	/**
	 * FAQ 등록 화면 이동
	 * @param request
	 * @param gubun
	 * @param model
	 * @return
	 * @throws Exception
	 */
	@RequestMapping(value="/{gubun}/board/board_FaqAdd.do")
    public String selectBoardFaqRegist(HttpServletRequest request, @PathVariable String gubun, Model model)  throws Exception {
     	
    	ParamMap paramMap = getParamMap(request);

    	// 로그인 회원 정보
    	ResultDataMap adminStaffInfo = loginUserHelper.getAdminStaffInfo();
    	
     	String jspPath =  "/front/board/board_FaqRegist_CU";
		
		if("admin".equals(gubun)){
			jspPath =  "/admin/board/board_FaqRegist";
	    } 
		
		paramMap.setParameter("idx", adminStaffInfo.getString("idx"));
		
		model.addAttribute("staffList",adminStaffService.getStaffSimpleInfo(paramMap));
		
		model.addAttribute("search",paramMap);

		return processResultHelper.send(model, jspPath);
    	
		
    }
	
	/**
	 * FAQ등록
	 * 관리자만 등록가능하다.
	 * @param request
	 * @param gubun
	 * @param model
	 * @return
	 * @throws Exception
	 */
	@RequestMapping(value="/{gubun}/board/board_FaqInsert.do")
    public String insertBoardFaq(HttpServletRequest request, @PathVariable String gubun, Model  model)  throws Exception {
 
    	ParamMap paramMap = getParamMap(request);
    	// 로그인 회원 정보
    	ResultDataMap adminStaffInfo = loginUserHelper.getAdminStaffInfo();
		paramMap.setParameter("idx", adminStaffInfo.getString("idx"));
		model.addAttribute("staffList",adminStaffService.getStaffSimpleInfo(paramMap));
    	
     	String url =  "/front/board/faq.do";
		
		if("admin".equals(gubun)){
			url =  "/admin/board/faq.do";
	    } 
		
    	ProcessResultData processResultData = new ProcessResultData();
		try {
			
			boardService.insertBoardFaq(paramMap);

			processResultData.setResultCodeType(ResultCodeType.SUCCESS);
			processResultData.setReturnUrl(url);
			
		} catch (ProcessResultException pre) {
			processResultData.setResultCodeType(pre.getResultCodeType());
			processResultData.setCallback(JavaScriptUtil.historyBack());
			processResultData.setMessage(pre.getMessage());
		}
		
		return processResultHelper.send(model, processResultData);
    	
    	
    }
	
	/**
	 * FAQ 상세
	 * @param request
	 * @param gubun
	 * @param model
	 * @return
	 * @throws Exception
	 */
	@RequestMapping(value="/{gubun}/board/board_FaqView.do")
    public String selectBoardFaqView(HttpServletRequest request, @PathVariable String gubun, Model model)  throws Exception {
		 
    	ParamMap paramMap = getParamMap(request);
    	
    	// 로그인 회원 정보
    	ResultDataMap adminStaffInfo = loginUserHelper.getAdminStaffInfo();
    	if(adminStaffInfo != null){
			paramMap.setParameter("idx", adminStaffInfo.getString("idx"));
			model.addAttribute("staffList",adminStaffService.getStaffSimpleInfo(paramMap));
    	}

		//boardService.updateFaqCnt(paramMap);
		
		model.addAttribute("searchMap", paramMap);
		model.addAttribute("faqView",boardService.selectBoardFaqView(paramMap));

     	String jspPath =  "/front/board/board_FaqView_CU";
		
		if("admin".equals(gubun)){
			jspPath =  "/admin/board/board_FaqView";
	    } 
 
		return processResultHelper.send(model, jspPath);
		
    }
	
	/**
	 * FAQ 수정화면으로 이동
	 * @param request
	 * @param gubun
	 * @param model
	 * @return
	 * @throws Exception
	 */
	@RequestMapping(value="/{gubun}/board/board_FaqUpdateView.do")
    public String updateBoardFaqView(HttpServletRequest request, @PathVariable String gubun, Model model) throws Exception{
    	
    	ParamMap paramMap = getParamMap(request);
    	
    	model.addAttribute("faqView",boardService.selectBoardFaqView(paramMap));
    	
    	// 로그인 회원 정보
    	ResultDataMap adminStaffInfo = loginUserHelper.getAdminStaffInfo();
   	
		paramMap.setParameter("idx", adminStaffInfo.getString("idx"));
    		
		model.addAttribute("staffList",adminStaffService.getStaffSimpleInfo(paramMap));
		model.addAttribute("searchMap", paramMap);
		
     	String jspPath =  "/front/board/board_FaqRegist";
		
		if("admin".equals(gubun)){
			jspPath =  "/admin/board/board_FaqRegist";
	    } 
		
		return processResultHelper.send(model, jspPath);
	
	}
	
	/**
	 * FAQ 수정
	 * @param request
	 * @param gubun
	 * @param model
	 * @return
	 * @throws Exception
	 */
	@RequestMapping(value="/{gubun}/board/board_FaqUpdate.do")
    public String updateBoardFaq(HttpServletRequest request, @PathVariable String gubun, Model model) throws Exception{
    	
    	ParamMap paramMap = getParamMap(request);

    	// 로그인 회원 정보
    	ResultDataMap adminStaffInfo = loginUserHelper.getAdminStaffInfo();
		paramMap.setParameter("idx", adminStaffInfo.getString("idx"));
		model.addAttribute("staffList",adminStaffService.getStaffSimpleInfo(paramMap));
    	
     	String url =  "/front/board/faq.do";
		
		if("admin".equals(gubun)){
			url =  "/admin/board/faq.do";
	    } 
		
    	ProcessResultData processResultData = new ProcessResultData();
		try {
			
			boardService.updateBoardFaq(paramMap);
			model.addAttribute("searchMap", paramMap);

			processResultData.setResultCodeType(ResultCodeType.SUCCESS);
			processResultData.setReturnUrl(url);
			
		} catch (ProcessResultException pre) {
			processResultData.setResultCodeType(pre.getResultCodeType());
			processResultData.setCallback(JavaScriptUtil.historyBack());
			processResultData.setMessage(pre.getMessage());
		}
		
		return processResultHelper.send(model, processResultData);
		
    }
	
	/**
	 * FAQ 삭제
	 * @param request
	 * @param gubun
	 * @param model
	 * @return
	 * @throws Exception
	 */
	@RequestMapping(value="/{gubun}/board/board_FaqDelete.do")
    public String deleteBoardFaq(HttpServletRequest request, @PathVariable String gubun, Model  model) throws Exception{

    	ParamMap paramMap = getParamMap(request);
    	
    	
    	// 로그인 회원 정보
    	ResultDataMap adminStaffInfo = loginUserHelper.getAdminStaffInfo();
		paramMap.setParameter("idx", adminStaffInfo.getString("idx"));
 		model.addAttribute("staffList",adminStaffService.getStaffSimpleInfo(paramMap));
    	
     	String url =  "/front/board/faq.do";
		
		if("admin".equals(gubun)){
			url =  "/admin/board/faq.do";
	    } 
		
    	ProcessResultData processResultData = new ProcessResultData();
		try {
			
			boardService.deleteBoardFaq(paramMap);
			
			processResultData.setResultCodeType(ResultCodeType.SUCCESS);
			processResultData.setReturnUrl(url);
			
		} catch (ProcessResultException pre) {
			processResultData.setResultCodeType(pre.getResultCodeType());
			processResultData.setCallback(JavaScriptUtil.historyBack());
			processResultData.setMessage(pre.getMessage());
		}
		
		return processResultHelper.send(model, processResultData);
		
    }
	
	/**
	 * 적격심사자료실 리스트
	 * @param request
	 * @param gubun
	 * @param model
	 * @return
	 * @throws Exception
	 */
	@RequestMapping(value="/{gubun}/board/req")
    public String selectBoardReqList(HttpServletRequest request, @PathVariable String gubun, Model model)   throws Exception {
    	
    	ParamMap paramMap = getParamMap(request);
    	
		/** pageing */
    	PaginationInfo paginationInfo = pageHelper.getPaginationInfo(paramMap);
 		paginationInfo.setTotalRecordCount(boardService.selectBoardReqListTotCnt_S(paramMap));
		
    	
     	String jspPath =  "/front/board/board_Req_CU";
		
		if("admin".equals(gubun)){
			jspPath =  "/admin/board/board_Req";
	    } 
		
		model.addAttribute("searchMap", paramMap);
	    model.addAttribute("reqList", boardService.selectBoardReqList(paramMap));
        model.addAttribute("paginationInfo", paginationInfo);
        
		// 발주처 목록
		//model.addAttribute("organList", selectBoxHelper.getInitialOrganizationList());
        model.addAttribute("organList", boardService.getReqOrganizationList(paramMap));
		
		return processResultHelper.send(model, jspPath);
        
    }
	
	/**
	 * 적격심사자료실 등록화면 이동
	 * @param request
	 * @param gubun
	 * @param model
	 * @return
	 * @throws Exception
	 */
	@RequestMapping(value="/{gubun}/board/board_ReqAdd.do")
    public String selectBoardReqRegist(HttpServletRequest request, @PathVariable String gubun, Model model)  throws Exception {
     	
    	ParamMap paramMap = getParamMap(request);

    	String jspPath =  "/front/board/board_ReqRegist_CU";
		
		if("admin".equals(gubun)){
			jspPath =  "/admin/board/board_ReqRegist";
	    } 
		model.addAttribute("searchMap", paramMap);
		
		// 발주처 목록
		model.addAttribute("organList", selectBoxHelper.getOrganizationList());
		
 		
		return processResultHelper.send(model, jspPath);
 		
    }
	
	/**
	 * 적격심사자료실 등록
	 * @param request
	 * @param gubun
	 * @param model
	 * @return
	 * @throws Exception
	 */
	@RequestMapping(value="/{gubun}/board/board_ReqInsert.do")
    public String insertBoardReq(HttpServletRequest request, @PathVariable String gubun,  Model model)  throws Exception {
 
    	ParamMap paramMap = getParamMap(request);
    	
		String url = "/front/board/req.do";
    	if("admin".equals(gubun)){
			 url =  "/admin/board/req.do";
	    } 

    	ProcessResultData processResultData = new ProcessResultData();
		try {
			
			boardService.insertBoardReq(paramMap,request);

			processResultData.setResultCodeType(ResultCodeType.SUCCESS);
			processResultData.setReturnUrl(url);
			
		} catch (ProcessResultException pre) {
			processResultData.setResultCodeType(pre.getResultCodeType());
			processResultData.setCallback(JavaScriptUtil.historyBack());
			processResultData.setMessage(pre.getMessage());
			
		}
		
		return processResultHelper.send(model, processResultData);
   
    }
	
	/**
	 * 첨부파일 다운로드
	 * @param request
	 * @param response
	 * @param gubun
	 * @param model
	 * @return
	 */
	@RequestMapping(value="/{gubun}/board/download")
    public String download(HttpServletRequest request, HttpServletResponse response, @PathVariable String gubun, Model model){
	   	ParamMap paramMap = getParamMap(request);
		
	   	String fullPath = this.documentRoot + File.separator + this.path + File.separator + paramMap.getString("fileName");
	   	
		
		try {
			FileUtil.downloadDelete(request, response, fullPath, paramMap.getString("originFileName"), false, "UTF-8");
		} catch (Exception e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}

		return null;
	}
	
	/**
	 * 적격심사자료실 상세
	 * @param request
	 * @param gubun
	 * @param model
	 * @return
	 * @throws Exception
	 */
	@RequestMapping(value="/{gubun}/board/board_ReqView.do")
    public String selectBoardReqView(HttpServletRequest request, @PathVariable String gubun, Model model)  throws Exception {
    	
    	ParamMap paramMap = getParamMap(request);
    	
		model.addAttribute("searchMap", paramMap);
		model.addAttribute("reqView",boardService.selectBoardReqView(paramMap));

		String jspPath = "/front/board/board_ReqView_CU";
    	if("admin".equals(gubun)){
    		jspPath =  "/admin/board/board_ReqView";
	    } 

		return processResultHelper.send(model, jspPath);
    }
	
	
	
	/**
	 * 적격심사자료실 수정화면 이동
	 * @param request
	 * @param gubun
	 * @param model
	 * @return
	 * @throws Exception
	 */
	@RequestMapping(value="/{gubun}/board/board_ReqUpdateView.do")
    public String updateBoardReqView(HttpServletRequest request, @PathVariable String gubun, Model model) throws Exception{
    	
    	ParamMap paramMap = getParamMap(request);
    	
		String jspPath = "/front/board/board_ReqRegist_CU";
    	if("admin".equals(gubun)){
    		jspPath =  "/admin/board/board_ReqRegist";
	    } 
		boardService.updateReqCnt(paramMap);
		
		model.addAttribute("searchMap", paramMap);
    	model.addAttribute("reqView",boardService.selectBoardReqView(paramMap));

		// 발주처 목록
		model.addAttribute("organList", selectBoxHelper.getOrganizationList());

    	return processResultHelper.send(model, jspPath);
 		
    }
	
	/**
	 * 적격심사자료실 수정
	 * @param request
	 * @param gubun
	 * @param model
	 * @return
	 * @throws Exception
	 */
	@RequestMapping(value="/{gubun}/board/board_ReqUpdate.do")
    public String updateBoardReq(HttpServletRequest request, @PathVariable String gubun, Model model)throws Exception{
    	
    	ParamMap paramMap = getParamMap(request);
    	
		String url = "/front/board/req.do";
    	if("admin".equals(gubun)){
			 url =  "/admin/board/req.do";
	    } 

    	ProcessResultData processResultData = new ProcessResultData();
		try {
			
			boardService.updateBoardReq(paramMap,request);

			processResultData.setResultCodeType(ResultCodeType.SUCCESS);
			processResultData.setReturnUrl(url);
			
		} catch (ProcessResultException pre) {
			processResultData.setResultCodeType(pre.getResultCodeType());
			processResultData.setCallback(JavaScriptUtil.historyBack());
			processResultData.setMessage(pre.getMessage());
			
		}
		
		return processResultHelper.send(model, processResultData);
   
		
		
    }
	
	/**
	 * 적격심사자료실 삭제
	 * @param request
	 * @param gubun
	 * @param model
	 * @return
	 * @throws Exception
	 */
	@RequestMapping(value="/{gubun}/board/board_ReqDelete.do")
    public String deleteBoardReq(HttpServletRequest request, @PathVariable String gubun, Model model) throws Exception{

    	ParamMap paramMap = getParamMap(request);
    	
 		String url = "/front/board/req.do";
    	if("admin".equals(gubun)){
			 url =  "/admin/board/req.do";
	    } 

    	ProcessResultData processResultData = new ProcessResultData();
		try {
			
			boardService.deleteBoardReq(paramMap);
			
			model.addAttribute("searchMap", paramMap);

			processResultData.setResultCodeType(ResultCodeType.SUCCESS);
			processResultData.setReturnUrl(url);
			
		} catch (ProcessResultException pre) {
			processResultData.setResultCodeType(pre.getResultCodeType());
			processResultData.setCallback(JavaScriptUtil.historyBack());
			processResultData.setMessage(pre.getMessage());
			
		}
		return processResultHelper.send(model, processResultData);
		
    }
	
	/*
	 * 이용요금안내
	 */
	@RequestMapping(value="/front/board/boardChargeCU.do")
    public String boardChageCU( Model model) throws Exception {

		String jspPath = "/front/board/board_Charge_CU";

		return processResultHelper.send(model, jspPath);
   }
	
	/**
	 * 채용공고
	 * @param model
	 * @return
	 * @throws Exception
	 */
	@RequestMapping(value={"/front/info/infoView*"})
    public String infoView(HttpServletRequest request, Model model) throws Exception {
		String action = request.getRequestURI() ;
		String jspPath = "/front/info/infoView";
		
		if(action.equals("/front/info/infoView1.do")){
			jspPath = "/front/info/infoView1";
		}else if(action.equals("/front/info/infoView2.do")){
			jspPath = "/front/info/infoView2";
		}else if(action.equals("/front/info/infoView4.do")){
			jspPath = "/front/info/infoView4";
		}

		return processResultHelper.send(model, jspPath);
   }

	@RequestMapping(value="/admin/board/popup/list")
    public String getPopupList( HttpServletRequest request,   Model model) throws Exception {

    	ParamMap paramMap = getParamMap(request);
    	
    	ResultDataMap adminStaffInfo = loginUserHelper.getAdminStaffInfo();
    	paramMap.put("serverSeq",adminStaffInfo.get("serverSeq"));
    	
		/** pageing */
    	PaginationInfo paginationInfo = pageHelper.getPaginationInfo(paramMap);
		paginationInfo.setTotalRecordCount(boardService.getCountPopup(paramMap));
		

		model.addAttribute("search", paramMap);
	    model.addAttribute("resultList", boardService.getPopupList(paramMap));
        model.addAttribute("paginationInfo", paginationInfo);
		
		return processResultHelper.send(model, "/admin/board/board_popup_list");
   }
	
	@RequestMapping(value="/admin/board/popup/view")
    public String getPopup( HttpServletRequest request,   Model model) throws Exception {

    	ParamMap paramMap = getParamMap(request);
 		

		model.addAttribute("search", paramMap);
	    model.addAttribute("result", boardService.getPopup(paramMap));
		
		return processResultHelper.send(model, "/admin/board/board_popup_detail");
   }
	@RequestMapping(value={"/admin/board/popup/preview","/board/popup/preview.do"})
    public String getPreview( HttpServletRequest request,   Model model) throws Exception {

    	ParamMap paramMap = getParamMap(request);
 		

		model.addAttribute("search", paramMap);
	    model.addAttribute("result", boardService.getPopup(paramMap));
	    
		return processResultHelper.send(model, "/admin/board/popup/preview");
   }

	@RequestMapping(value="/admin/board/popup/form")
    public String getPopupForm( HttpServletRequest request,   Model model) throws Exception {

    	ParamMap paramMap = getParamMap(request);
		model.addAttribute("search", paramMap);
		
		if(StringUtils.isNotBlank(paramMap.getString("no"))){
			model.addAttribute("result", boardService.getPopup(paramMap));
		}
		
		return processResultHelper.send(model, "/admin/board/board_popup_form");
   }
	
	@RequestMapping(value="/admin/board/popup/update")
    public String updatePopup( HttpServletRequest request,   Model model) throws Exception {

    	ParamMap paramMap = getParamMap(request);
    	ProcessResultData processResultData = new ProcessResultData();
		try {
			
			boardService.updatePopup(paramMap,request);
			
			model.addAttribute("searchMap", paramMap);

			processResultData.setResultCodeType(ResultCodeType.SUCCESS);
			//processResultData.setReturnUrl("/admin/board/board_popup_list.do");
			processResultData.setReturnUrl("/admin/board/popup/list.do");
			
		} catch (ProcessResultException pre) {
			processResultData.setResultCodeType(pre.getResultCodeType());
			processResultData.setCallback(JavaScriptUtil.historyBack());
			processResultData.setMessage(pre.getMessage());
			
		}
		return processResultHelper.send(model, processResultData);
   }
	@RequestMapping(value="/admin/board/popup/delete")
    public String deletePopup( HttpServletRequest request,   Model model) throws Exception {

    	ParamMap paramMap = getParamMap(request);
    	ProcessResultData processResultData = new ProcessResultData();
		try {
			
			boardService.deletePopup(paramMap);
			
			model.addAttribute("searchMap", paramMap);

			processResultData.setResultCodeType(ResultCodeType.SUCCESS);
			processResultData.setReturnUrl("/admin/board/board_popup_list.do");
			
		} catch (ProcessResultException pre) {
			processResultData.setResultCodeType(pre.getResultCodeType());
			processResultData.setCallback(JavaScriptUtil.historyBack());
			processResultData.setMessage(pre.getMessage());
			
		}
		return processResultHelper.send(model, processResultData);
   }
	
	@RequestMapping(value="/admin/board/popup/insert")
    public String insertPopup( HttpServletRequest request,   Model model) throws Exception {

    	ParamMap paramMap = getParamMap(request);
    	ProcessResultData processResultData = new ProcessResultData();
		try {
	    	// 로그인 회원 정보
	    	ResultDataMap adminStaffInfo = loginUserHelper.getAdminStaffInfo();
	   	
			paramMap.setParameter("id", adminStaffInfo.getString("idNum"));
			
			boardService.insertPopup(paramMap,request);
			
			model.addAttribute("searchMap", paramMap);

			processResultData.setResultCodeType(ResultCodeType.SUCCESS);
			processResultData.setReturnUrl("/admin/board/popup/list.do");
			
		} catch (ProcessResultException pre) {
			processResultData.setResultCodeType(pre.getResultCodeType());
			processResultData.setCallback(JavaScriptUtil.historyBack());
			processResultData.setMessage(pre.getMessage());
			
		}
		return processResultHelper.send(model, processResultData);
   }
	
	
}
