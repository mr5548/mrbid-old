package kr.co.mrbid1.svc.payment.service;

import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

import javax.annotation.Resource;

import kr.co.mrbid1.cmm.mvc.service.MrbidAbstractService;
import kr.co.mrbid1.svc.announcement.helper.AnnouncementHelper;

import org.apache.commons.lang.StringUtils;
import org.apache.ibatis.session.ExecutorType;
import org.apache.ibatis.session.SqlSession;
import org.apache.ibatis.session.SqlSessionFactory;
import org.apache.logging.log4j.LogManager;
import org.apache.logging.log4j.Logger;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Propagation;
import org.springframework.transaction.annotation.Transactional;

import anselm.core.collection.ParamMap;
import anselm.core.collection.ResultDataList;
import anselm.core.collection.ResultDataMap;

@Service("paymentService")
public class PaymentService extends MrbidAbstractService {

	protected Logger logger = LogManager.getLogger(getClass());

	@Resource(name = "announcementHelper")
	private AnnouncementHelper announcementHelper;

	/**
	 * 결제 상품 간단 목록을 조회한다.
	 * 
	 * @return
	 */
	public ResultDataList getProductSimpleList() {
		return mrbidSql.list("Payment.getProductSimpleList");
	}
	
	public ResultDataMap getPayDetail(ParamMap paramMap) {
		return mrbidSql.one("Payment.getPayDetail", paramMap);
	}

	/**
	 * 결제목록을 조회한다.
	 * 기본데이터는 낙찰data를 이용한다.(BP_bid_nakchal)
	 * @param paramMap
	 * @return
	 */
	public ResultDataList getPayList(ParamMap paramMap) {
		return mrbidSql.list("Payment.getPayList", paramMap );
	}
	
	//수금목록
	public ResultDataList getBillDetail(ParamMap paramMap) {
		return mrbidSql.list("Payment.getBillDetail", paramMap );
	}
	
	public ResultDataList getBidPayList(ParamMap paramMap) {
		return mrbidSql.list("Payment.getBidPayList", paramMap );
	}
	
	public int getBidPayListCount(ParamMap paramMap) {
		return mrbidSql.count("Payment.getBidPayListCount", paramMap );
	}

	/**
	 * 결제목록의 count
	 * @param paramMap
	 * @return
	 */
	public int getPayListTotalCount(ParamMap paramMap) {
		return mrbidSql.count("Payment.getPayListTotalCount", paramMap );
	}
	
	/**
	 * 결제 수금정보 등록
	 * @param paramMap
	 * @return
	 */
	@Transactional(propagation = Propagation.REQUIRED)
	public boolean savePayList(ParamMap paramMap) {
		
		String[] accountDate = paramMap.getParameterValues("account_date"); 
		String[] accountAmt = paramMap.getParameterValues("account_amt"); 
		String[] receiveAmt = paramMap.getParameterValues("receive_amt"); 
		String[] discountSuccessBid_amt = paramMap.getParameterValues("discountSuccessBid_amt"); 
		String[] supplyAmt = paramMap.getParameterValues("supply_amt"); 
		String[] noticeDate = paramMap.getParameterValues("notice_date"); 
		String[] payDate = paramMap.getParameterValues("pay_date"); 
		String[] billDate = paramMap.getParameterValues("bill_date"); 
		String[] receiveAdminIdx = paramMap.getParameterValues("receive_admin_idx"); 
		String[] billSeq = paramMap.getParameterValues("billSeq"); 
		String[] discount_date = paramMap.getParameterValues("discount_date"); 
		String[] discount_memo = paramMap.getParameterValues("discount_memo"); 
		
		int result = 0;

		for(int index=0 ; index < billSeq.length ; index++){
			ParamMap insertParamMap = new ParamMap();
			
			insertParamMap.setParameter("ref_seq", paramMap.getString("ref_seq"));
			insertParamMap.setParameter("successBid_amt", paramMap.getString("successBid_amt"));
			insertParamMap.setParameter("discountSuccessBid_amt", StringUtils.isNotBlank(discountSuccessBid_amt[index]) ? discountSuccessBid_amt[index] : 0); //할인금액
			//insertParamMap.setParameter("discountSuccessBid_rate", paramMap.getString("discountSuccessBid_rate"));
			insertParamMap.setParameter("account_date", StringUtils.isNotBlank(accountDate[index]) ? accountDate[index] : null);
			insertParamMap.setParameter("account_amt", StringUtils.isNotBlank(accountAmt[index]) ? accountAmt[index] : null);
			//insertParamMap.setParameter("supply_amt", StringUtils.isNotBlank(supplyAmt[index]) ? supplyAmt[index] : null);
			insertParamMap.setParameter("receive_amt", StringUtils.isNotBlank(receiveAmt[index]) ? receiveAmt[index] : null);
			insertParamMap.setParameter("notice_date", StringUtils.isNotBlank(noticeDate[index]) ? noticeDate[index] : null);
			insertParamMap.setParameter("pay_date", StringUtils.isNotBlank(payDate[index]) ? payDate[index] : null);
			insertParamMap.setParameter("bill_date", StringUtils.isNotBlank(billDate[index]) ? billDate[index] : null);
			insertParamMap.setParameter("receive_admin_idx", StringUtils.isNotBlank(receiveAdminIdx[index]) ? receiveAdminIdx[index] : null);
			insertParamMap.setParameter("discount_date", StringUtils.isNotBlank(discount_date[index]) ? discount_date[index] : null);
			insertParamMap.setParameter("memo", StringUtils.isNotBlank(discount_memo[index]) ? discount_memo[index] : null);
			
			if(StringUtils.isBlank(billSeq[index])){
				result = result + mrbidSql.insert("Payment.insertSuccessbidBillDetail", insertParamMap);
			}else{
				insertParamMap.setParameter("billSeq", billSeq[index]);
				result = result + mrbidSql.update("Payment.updateSuccessbidBillDetail", insertParamMap);
			}
			
			//낙찰테이블에 미수금 update
			result = result + mrbidSql.update("Payment.updateReceive", insertParamMap);
		}
		
		

		return result > 0 ? true : false;
	}

	/**
	 * 해당업체의 메모목록 조회 
	 * @param paramMap
	 * @return
	 */
	public ResultDataList getMemoList(ParamMap paramMap) {
			return mrbidSql.list("Payment.getMemoList", paramMap);
	}

	/**
	 * 수금 메모등록
	 * @param paramMap
	 * @return
	 */
	@Transactional(propagation = Propagation.REQUIRED)
	public boolean insertMemo(ParamMap paramMap) {
		
		return mrbidSql.insert("Payment.insertMemo", paramMap) > 0 ? true :false;
	}
	
	/**
	 * 수금메모 삭제
	 * @param paramMap
	 * @return
	 */
	@Transactional(propagation = Propagation.REQUIRED)
	public boolean deleteMemo(ParamMap paramMap) {
		
		return mrbidSql.delete("Payment.deleteMemo", paramMap) > 0 ? true :false;
	}
	
	/**
	 * 수금 완료여부
	 * @param paramMap
	 * @return
	 */
	@Transactional(propagation = Propagation.REQUIRED)
	public boolean updateStatus(ParamMap paramMap) {
		
		return mrbidSql.update("Payment.updateStatus", paramMap) > 0 ? true :false;
	}

	/**
	 * 결재정보 삭제
	 * @param paramMap
	 * @return
	 */
	@Transactional(propagation = Propagation.REQUIRED)
	public boolean deletePayList(ParamMap paramMap) {
		int result = 0;
		result = mrbidSql.delete("Payment.deleteSuccessbidBillDetail", paramMap);
		result = result + mrbidSql.update("Payment.updateReceive2", paramMap);
		
		return result > 0 ? true : false;
	}

	/**
	 * 회원목록
	 * @param paramMap
	 * @return
	 */
	public ResultDataList getPayCompanyList(ParamMap paramMap) {
		return mrbidSql.list("Payment.getPayCompanyList", paramMap);
	}

	/**
	 * 회원count
	 * @param paramMap
	 * @return
	 */
	public int getPayCompanyListTotalCount(ParamMap paramMap) {
		return mrbidSql.count("Payment.getPayCompanyListTotalCount", paramMap );
	}

	/**
	 * 관리자용 영업인센티브 목록
	 * @param paramMap
	 * @return
	 */
	public ResultDataList getSalesPayList(ParamMap paramMap) {

		return  mrbidSql.list("Payment.getSalesPayList", paramMap);
	}

	/**
	 * 배치작업
	 */
	@Transactional(propagation = Propagation.REQUIRED)
	public void insertSalesIncentiveBase(ParamMap param) {


		String payMonth = param.getString("payMonth");
//		payMonth ="202008";
		ParamMap paramMap = new ParamMap();	
		paramMap.put("searchStartDay", payMonth + "01");
		paramMap.put("payMonth", payMonth );
		
		/*****************************************************
		 대상업체 추출
		 *****************************************************/
		ResultDataList thisMonthContract = mrbidSql.list("Payment.getContractCompanyList", paramMap);
		
		/*****************************************************
		 당월업체 looping
		 *****************************************************/
		for(ResultDataMap row : thisMonthContract){
//			if(row.getInteger("mpNum")==4656){
			String  mpBusyNum = row.getString("mpBusyNum").replaceAll("-", "");
			
			//해당업체의 공고리스트
			row.put("searchStartDay", paramMap.getString("searchStartDay"));
			
			ResultDataList noticeList = mrbidSql.list("Payment.getNoticeListByMpNum", row);
			
			//공고looping
			int tuchalCount =0, notTouchal=0, notPrice=0 ;
			/*****************************************************
			 업체의 공고 looping
			 *****************************************************/
			for(ResultDataMap notice : noticeList){
				long mbPrice = notice.getLong("mbPrice");
				ResultDataList rankList = announcementHelper.decodeRankList(notice, notice.getString("rankList"));
				
				boolean checkCompany =false;
				/*****************************************************
				 공고의 rankList looping
				 *****************************************************/
				for(ResultDataMap rank : rankList){
					if(rank.getLong("bidPrice") != null){
						long tuchalPrice = rank.getLong("bidPrice");
						if(mpBusyNum.equals(rank.getString("bizNumber"))){
							checkCompany = true;
							
							if(Math.abs(mbPrice - tuchalPrice) < 1000) 
								tuchalCount++; //투찰카운트
							else {
								notPrice++; //제시가불투찰 카운트
							}
						}
					}
				}//end rankList
				//ranklist에 업체정보없으면 미투찰 
				if(!checkCompany) notTouchal++;
				
			}//end 공고looping
			
			// 투찰계산
			row.put("totalNoticeCnt", noticeList.size());//해당업체의 총 유효공고수
			row.put("bidCnt",tuchalCount); //해당업체의 총 투찰수
			row.put("notBidCnt", notTouchal); //해당업체의 총 미투찰수
			row.put("notBidPriceCnt", notPrice);//해당업체의 총 제시가불투찰수
			row.put("payMonth", payMonth);//지급년월
			
			//낙찰업체여부
			row.put("successBidCheck", (row.getInteger("nakchalCnt") > 0 ) ? "Y" : "N");

			
			Float rate =  0f;
			
			if(noticeList.size() > 0)
				rate = (Float)(row.getFloat("bidCnt",0f) / row.getFloat("totalNoticeCnt",0f)) * 100f;
			
			row.put("bid_rate", rate);//투찰율
			
			//투찰 인센금액 세팅 : 투찰공고수 5건이상 투찰율 70%이상인 경우만 지급대상,2020-09-02
			if(row.getInteger("totalNoticeCnt",0) >= 5 && row.getFloat("bidRate", 0f) >= 70f){
				row.put("payCheck" , "Y");
				if(row.getInteger("constructionCompanyType",0) == 2){
					//종합건설사인경우
					row.put("payAmt", 6);
				}else{
					//2%이내 2만원
					//2%별도 3만원
					if(StringUtils.contains(row.getString("pstatus"), "별도") ){
						row.put("payAmt", 3);
					}else{
						row.put("payAmt", 2);
					}
				}
			}else{
				row.put("payCheck" , "N");
			}
			row.put("mpState" , row.getString("mpStat"));
//			} //test if end
		}//end 업체 looping
		
		/*****************************************************
		 자료생성전 삭제
		 *****************************************************/
		mrbidSql.delete("Payment.delete_sales_incentive_base", paramMap);
	
		/*****************************************************
		 영업인센자료 등록
		 *****************************************************/
		for(ResultDataMap row : thisMonthContract){
//			if(row.getInteger("mpNum")==4656){
			//영업인센자료 등록
			mrbidSql.insert("Payment.insert_sales_incentive_base", row);
//			}
			
		}
	}

	/**
	 * 관리자용 낙찰인센티브 목록
	 * 당월 수금내역리스트에서 기본정보 가져옴
	 * @param paramMap
	 * @return
	 */
	public ResultDataList getSuccessPayList(ParamMap paramMap) {
		// TODO Auto-generated method stub
		return mrbidSql.list("Payment.getSuccessPayList", paramMap);
	}

	/**
	 * 배치작업
	 */
	@Transactional(propagation = Propagation.REQUIRED)
	public void makeAnalyzeMonth(ParamMap param) {


		String searchMonth = param.getString("searchMonth");
		String searchDay = searchMonth +"01";

		ParamMap paramMap = new ParamMap();	
		paramMap.put("searchDay", searchDay );
		
		//해당월의 data추출
		ResultDataList myboxNoticeList = mrbidSql.list("Payment.getAnalyzeMonth", paramMap);
		
		Map<String, Integer[]> analyzeMap = new HashMap<String, Integer[]>();


		
		
		/*****************************************************
		 공고 looping make counting
		 *****************************************************/
		for(ResultDataMap row : myboxNoticeList){
			String  mpNum = row.getString("mpNum");
			Long gapAmt = row.getLong("gapAmt");
 			
			
			if(analyzeMap.get(mpNum)== null){
				Integer[] data = {0,0,0,0};
				data[0] =  data[0] + 1 ; //총공고수 누적
				
				if(gapAmt == null)
					data[1] = data[1] + 1 ; //미추찰 수 누적
				else if(gapAmt == 0)
					data[2] = data[2] + 1 ;	//투찰수 누적
				else 	
					data[3] = data[3] + 1 ; //제시가불투찰수 누적

				analyzeMap.put(mpNum,  data);
			}else{
				//Integer[4] 0:총유효공고수 , 1:미투찰수 , 2:투찰수 , 3:제시가불투찰수
				Integer[] data = analyzeMap.get(mpNum);
				
				data[0] =  data[0] + 1 ; //총공고수 누적
				
				if(gapAmt == null)
					data[1] = data[1] + 1 ; //미추찰 수 누적
				else if(gapAmt == 0)
					data[2] = data[2] + 1 ;	//투찰수 누적
				else 	
					data[3] = data[3] + 1 ; //제시가불투찰수 누적
			}
		}
		
		/*****************************************************
			data 조합
		 *****************************************************/
		List<ParamMap> insertList = new ArrayList<ParamMap>();

		for( String key : analyzeMap.keySet() ){
        	Integer[] data = analyzeMap.get(key);
			if(data != null) {
				ParamMap insertParamMap = new ParamMap();
				
				insertParamMap.setParameter("mpNum", key);
				insertParamMap.setParameter("totalNoticeCnt", data[0]);
				insertParamMap.setParameter("bidCnt", data[2]);
				insertParamMap.setParameter("notBidCnt", data[1]);
				insertParamMap.setParameter("notBidPriceCnt", data[3]);
				insertParamMap.setParameter("bidMonth", searchMonth);
			
				insertList.add(insertParamMap);
			}
        }
	
		 
		SqlSessionFactory sessionFactory = mrbidSql.getSqlSessionFactory();
		SqlSession sqlSession = sessionFactory.openSession(ExecutorType.BATCH);
 
		sqlSession.commit(false);
		
		try{

		
		/*****************************************************
			data insert
		 *****************************************************/
		
		sqlSession.delete("Payment.deleteBPAnalyzeMonth", searchMonth);
		
		/*****************************************************
			data insert
		 *****************************************************/
		for(ParamMap insert : insertList){
			sqlSession.insert("Payment.insertBPAnalyzeMonth", insert);
		}

		sqlSession.flushStatements();
		sqlSession.commit();
		
		}catch(RuntimeException e){
			sqlSession.rollback();
		}finally{
			sqlSession.close();	
		}

	}

}
