/* Xml 문서를 읽기위한 객체*/
function XmlParser()
{
	if( XmlParser.doc == null )
	{
		XmlParser.doc = new ActiveXObject( "Microsoft.XMLDOM" );
		XmlParser.doc.async = false;	
	}
}

/* Path 에 해당하는 Xml 파일을 읽어들여 Elements 를 반환 */
XmlParser.prototype.ReadXml = function( Path )
{
	XmlParser.doc.load( Path );
	return XmlParser.doc.getElementsByTagName( "Row" );
}

/* ActiveXObject 중복생성을 막기위한 static 변수 */
XmlParser.doc = null; 















/* Xml 문서를 읽기위한 객체*/
function XmlParserV1()
{
	if( this.doc == null )
		this.doc = new ActiveXObject( "Microsoft.XMLDOM" );
}

/* Path 에 해당하는 Xml 파일을 읽어들여 Elements 를 반환 */
XmlParserV1.prototype.BeginRead = function( Path, AsyncCallBack )
{
	this.doc.async = true;

	if( typeof( AsyncCallBack ) == "string" )
		this.doc.onreadystatechange = function(){ eval( AsyncCallBack ); }
	else
		this.doc.onreadystatechange = AsyncCallBack;

	this.doc.load( Path );
}

/* Path 에 해당하는 Xml 파일을 읽어들여 Elements 를 반환 */
XmlParserV1.prototype.BeginRead2 = function( Path )
{
	this.doc.async = true;
	this.doc.load( Path );
}

/* Path 에 해당하는 Xml 파일을 읽어들여 Elements 를 반환 */
XmlParserV1.prototype.Read = function( Path )
{
	this.doc.async = false;
	this.doc.load( Path );
	return this.doc.getElementsByTagName( "Row" );
}


/* ActiveXObject 중복생성을 막기위한 static 변수 */
XmlParserV1.prototype.doc = null; 

