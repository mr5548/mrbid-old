
/**
 * 아이디를 체크 합니다.
 * 
 * @param value
 */
function validId(value) {
	if (ASM.util.isEmpty(value)) {
		return false;
	}
	
	return value.length >=4 && value.length <= 12 && ASM.util.isAlphaNumeric(value);
}

/**
 * 비밀번호를 체크 합니다.
 * 
 * @param value
 */
function validPassword(value) {
	if (ASM.util.isEmpty(value)) {
		return false;
	}
	//return value.length >=4 && value.length <= 12 && ASM.util.isAlphaNumeric(value);
	return value.length >=4 && value.length <= 12 && /^[a-zA-Z0-9\{\}\[\]\/?.,;:|\)*~`!^\-_+<>@\#$%&\\\=\(\'\"]+$/g.test(value);
}