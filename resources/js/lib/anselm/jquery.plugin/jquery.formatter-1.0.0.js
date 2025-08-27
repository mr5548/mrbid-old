;(function($) {
	$.fn.formatter = function (options) {
		
		var opts = $.extend({}, $.fn.formatter.defaults, options);
		
		return this.each(function() {
			
			$(this).bind(opts.bind, function() {
				
				var value = ASM.util.replaceAll($(this).val(), ',', '');
				
				$(this).val(value.replace(/\B(?=(\d{3})+(?!\d))/g, ","));
			});
		});
	};
	
	$.fn.formatter.defaults = {
		/**
		 * type : formatter 타입 (default : number)
		 * 
		 * - number : number comma
		 */
		type : 'number',

		/**
		 * bind : 처리되는 이벤트 타입
		 * 
		 * - keyup : keyup 이벤트일때
		 */
		bind : 'keyup'
	};
})(jQuery);