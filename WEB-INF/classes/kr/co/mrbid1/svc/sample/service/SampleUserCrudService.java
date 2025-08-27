package kr.co.mrbid1.svc.sample.service;

import anselm.core.collection.ParamMap;
import anselm.core.collection.ResultDataList;
import anselm.core.collection.ResultDataMap;
import kr.co.mrbid1.cmm.mvc.service.MrbidAbstractService;

import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

/**
 * 샘플 회원 서비스 기능을 정의한다.
 * @author 안셈 개발팀 김태현
 * @since 2014.07.02
 * @version 1.0
 * @see 
 * <pre>
 *  == 개정이력(Modification Information) ==
 *   
 *   수정일      수정자           수정내용
 *  -------    --------    ---------------------------
 *   2014.07.02  김태현          최초 생성
 * 
 * </pre>
 */
@Service("sampleUserCrudService")
public class SampleUserCrudService extends MrbidAbstractService {

	/**
	 * 샘플 회원 목록을 조회한다.
	 * @param paramMap
	 * @return
	 */
	public ResultDataList listSampleUser(ParamMap paramMap) {
		return mrbidSql.list("SampleUserCrud.listSampleUser", paramMap);
	}

	/**
	 * 샘플 회원 정보를 조회한다.
	 * @param paramMap
	 * @return
	 */
	public ResultDataMap getSampleUser(ParamMap paramMap) {
		return mrbidSql.one("SampleUserCrud.getSampleUser", paramMap);
	}

	/**
	 * 샘플 회원 총 수를 조회한다.
	 * @param paramMap
	 * @return
	 */
	public ResultDataMap countSampleUser(ParamMap paramMap) {
		return mrbidSql.one("SampleUserCrud.countSampleUser", paramMap);
	}

	/**
	 * 샘플 회원 정보를 수정한다.
	 * @param paramMap
	 * @return
	 */
	@Transactional
	public int updateSampleUser(ParamMap paramMap) {
		return mrbidSql.update("SampleUserCrud.updateSampleUser", paramMap);
	}

	/**
	 * 샘플 회원 정보를 등록한다.
	 * @param paramMap
	 * @return
	 */
	public int insertSampleUser(ParamMap paramMap) {
		return mrbidSql.insert("SampleUserCrud.insertSampleUser", paramMap);
	}

	/**
	 * 샘플 회원 정보를 삭제한다.
	 * @param paramMap
	 * @return
	 */
	public int deleteSampleUser(ParamMap paramMap) {
		return mrbidSql.delete("SampleUserCrud.deleteSampleUser", paramMap);
	}
	
}