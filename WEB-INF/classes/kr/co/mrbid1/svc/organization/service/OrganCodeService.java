package kr.co.mrbid1.svc.organization.service;


import kr.co.mrbid1.cmm.mvc.service.MrbidAbstractService;

import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Propagation;
import org.springframework.transaction.annotation.Transactional;

import com.mysql.jdbc.exceptions.jdbc4.MySQLIntegrityConstraintViolationException;

import anselm.core.collection.ParamMap;
import anselm.core.collection.ResultDataList;
import anselm.core.collection.ResultDataMap;
import anselm.core.process.exception.ProcessDataDuplicateException;

@Service("organCodeService")
public class OrganCodeService extends MrbidAbstractService {

	/**
	 * 발주처 count
	 * @param paramMap
	 * @return
	 */
	public int getOrganListTotalCount(ParamMap paramMap) {
		// TODO Auto-generated method stub
		return mrbidSql.count("OrganCode.getOrganListTotalCount", paramMap);
	}

	/**
	 * 발주처 목록
	 * @param paramMap
	 * @return
	 */
	public ResultDataList getOrganList(ParamMap paramMap) {
		return mrbidSql.list("OrganCode.getOrganList", paramMap);
	}

	/**
	 * 발주처상세
	 * @param paramMap
	 * @return
	 */
	public ResultDataMap getOrgan(ParamMap paramMap) {
		// TODO Auto-generated method stub
		return mrbidSql.one("OrganCode.getOrgan", paramMap);
	}

	/**
	 * 발주처 그룹명
	 * @param paramMap
	 * @return
	 */
	public ResultDataList getOrganGroupList(ParamMap paramMap) {
		return mrbidSql.list("OrganCode.getOrganGroupList", paramMap);
	}

	/**
	 * 발주처 수정
	 * @param paramMap
	 */
	@Transactional(propagation=Propagation.REQUIRED)
	public void updateOrgan(ParamMap paramMap) {
		mrbidSql.update("OrganCode.updateOrgan", paramMap);
		
	}

	/**
	 * 발주처 삭제
	 * @param paramMap
	 */
	@Transactional(propagation=Propagation.REQUIRED)
	public void deleteOrgan(ParamMap paramMap) {
		mrbidSql.delete("OrganCode.deleteOrgan", paramMap);
	}

	/**
	 * 발주처등록
	 * @param paramMap
	 */
	public void insertOrgan(ParamMap paramMap)   {
		
		ResultDataMap check  = mrbidSql.one("OrganCode.getOrgan", paramMap);
		if(check == null)
			mrbidSql.insert("OrganCode.insertOrgan", paramMap);
		else
			throw new ProcessDataDuplicateException("발주처코드가 중복되었습니다.");
	}

}
