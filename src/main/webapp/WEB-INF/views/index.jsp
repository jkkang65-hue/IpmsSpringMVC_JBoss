<%-- <%@ page language="java" contentType="text/html; charset=EUC-KR" pageEncoding="EUC-KR"%> --%>
<%@	page language="java" contentType="text/html; charset=UTF-8"	pageEncoding="UTF-8"%>
<%@	page import="ipms.*,	java.util.*"%>

<!DOCTYPE html PUBLIC "-//W3C//DTD HTML	4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head>
<!-- <meta http-equiv="Content-Type"	content="text/html;	charset=EUC-KR"> -->
<title>IPAddress Admin Program</title>

<script src="/IpmsSpringMVC_JBoss/resources/js/ipms.js"></script>
  
<!-- 
 		css
-->
<!-- <link rel="stylesheet" href="http://ajax.googleapis.com/ajax/libs/jqueryui/1.8.10/themes/redmond/jquery-ui.css"	type="text/css"	/> -->
<!--  @ 2014. 07. 30 변경 -->
<!--   Before -->
<!-- <link rel="stylesheet" href="./jquery-ui-1.10.4.custom/css/blitzer/jquery-ui-1.10.4.custom.css" type="text/css" /> -->
<!--   After -->

<!--  1, 2, 3, 4, 5 순서를 지켜야 jqGrid가 표시된다. -->
<!--  1. jQuery-UI  -->
<link rel="stylesheet" href="/IpmsSpringMVC_JBoss/resources/jquery-ui-themes-1.11.0/themes/smoothness/jquery-ui.css" type="text/css" />

<!--  2. jQgrid-4.6.0 css -->
<link rel="stylesheet" href="/IpmsSpringMVC_JBoss/resources/jquery.jqGrid-4.5.2/css/ui.jqgrid.css" type="text/css">
<!-- <link rel="stylesheet" href="./jquery.jqGrid-4.6.0/css/ui.jqgrid.css" type="text/css"> -->
<link rel="stylesheet" href="/IpmsSpringMVC_JBoss/resources/css/ipms.css" type="text/css">

<!--  3. jQuery -->
<script	src="/IpmsSpringMVC_JBoss/resources/jquery.jqGrid-4.6.0/js/jquery-1.11.0.min.js" type="text/javascript"></script>

<!--  4. jQuery UI -->
<!--   <script src="//code.jquery.com/jquery-1.10.2.js"></script> -->
<!--   <script src="//code.jquery.com/ui/1.11.0/jquery-ui.js"></script> -->
<script	src="/IpmsSpringMVC_JBoss/resources/jquery-1.11.1/jquery-1.11.1.js" type="text/javascript"></script>
<!-- <script	src="/IpmsSpringMVC_JBoss/resources/jquery-ui-1.10.3.custom/jquery-ui-1.10.3.custom.js" type="text/javascript"></script> -->
<script	src="/IpmsSpringMVC_JBoss/resources/jquery-ui-1.11.0.custom/jquery-ui.js" type="text/javascript"></script>

<!-- 5. jqGrid-4.5.2 -->
<!-- <script src="./jquery.jqGrid-4.5.2/js/i18n/grid.locale-en.js" type="text/javascript"></script>	-->
<script	src="/IpmsSpringMVC_JBoss/resources/jquery.jqGrid-4.5.2/js/i18n/grid.locale-kr.js" type="text/javascript"></script>
<script	src="/IpmsSpringMVC_JBoss/resources/jquery.jqGrid-4.5.2/js/jquery.jqGrid.min.js"	type="text/javascript"></script>
<script	src="/IpmsSpringMVC_JBoss/resources/jquery.jqGrid-4.5.2/plugins/grid.postext.js"	type="text/javascript"></script>

<!-- 5. jqGrid-4.6.0 -->
<!-- <script	src="/IpmsSpringMVC_JBoss/resources/jquery.jqGrid-4.6.0/js/i18n/grid.locale-kr.js" type="text/javascript"></script> -->
<!-- <script	src="/IpmsSpringMVC_JBoss/resources/jquery.jqGrid-4.6.0/js/jquery.jqGrid.min.js"	type="text/javascript"></script> -->
<!-- <script	src="/IpmsSpringMVC_JBoss/resources/jquery.jqGrid-4.6.0/plugins/grid.postext.js"	type="text/javascript"></script> -->

<!--  6. jQuery UI 1.10.4 Datepicker -->
<script	src="/IpmsSpringMVC_JBoss/resources/jquery-ui-1.10.4.custom/development-bundle/ui/jquery.ui.datepicker.js"></script>
<script	src="/IpmsSpringMVC_JBoss/resources/jquery-ui-1.10.4.custom/development-bundle/ui/i18n/jquery.ui.datepicker-ko.js"></script>

<!-- excelExport for Javascript -->
<script	src="/IpmsSpringMVC_JBoss/resources/js/exportData.js" type="text/javascript"></script>

<!-- @ 2014. 07. 30 추가 -->
<!--  -->
<!--  #ddlSearchItem { -->
<!-- <style>
.styled-select {
   background: transparent;
   width: 268px;
   padding: 5px;
   font-size: 14px;
   line-height: 1;
   border: 0;
   border-radius: 0;
   height: 30px;
   -webkit-appearance: none;
}
</style> -->

<!-- datepicker css -->
<style>
.ui-datepicker { font-size: 12px; width: 180px; }
.ui-datepicker select.ui-datepicker-month { width: 35%; font-size: 11px; }
.ui-datepicker select.ui-datepicker-year { width: 45%; font-size: 11px; }
.ui-datepicker .ui-datepicker-buttonpane { height: 10; }
.ui-datepicker button.ui-datepicker-current { heihgt: 20; font-size: 11px; }
.ui-datepicker button.ui-datepicker-close { heihgt: 20; font-size: 11px; }
</style>



<script	type="text/javascript">

jQuery(document).ready(function()			// 같은표기 : $(document).ready(function() {
{	
	selRowData = null;
	
	jQuery("#tbxSearchWord").focus();
	
	jQuery("#grid").jqGrid(
	{
		url: "/IpmsSpringMVC_JBoss/crud",			// caption : 그리드의 제목을 지정
		caption: "IPMS Spring MVC + JBoss As 7 for Oracle (Ver 1.22a)",
		datatype: "json",					// datatype	: 데이터타입
											// json으로	외부에 요청을 보내면 보안정책에	위배되어
											// 요청이 가질 않는다. 따라서, jsonp로 본경하고	보내야한다.
		mtype: "POST",						// mtype : 데이터 전송방식

		// 열의	이름을 지정
		colNames: [	"IP주소", "IP그룹", "건물명", "층", "사무실번호", "생성날짜", "수정날짜", "사용자", "전화번호" ],
		colModel: [
			{ name:	"ipAddress", index:	"ipAddress", width:	100, align: "center", editable: true,
						edittype: "text",	
						editoptions:{ size: 20, readonly: "readonly",
										defaultValue: function() {
											return selRowData == null ?	'' : selRowData.ipAddress;
									}
						}
			},
			{ name:	"ipGroup", index: "ipGroup", width:	100, align: "center", editable: true,
						editoptions:{ size: 20, 
										defaultValue: function() {
											return selRowData == null ?	'' : selRowData.ipGroup;
										}
						}
			},
			{ name:	"buildingName",	index: "buildingName", width: 100,  align: "center", editable: true,
						edittype: "select",
						//formatter: "select",
						editoptions:{ /* size:20, */
										value: "15:공학관(2호관);10:과학관(7호관);02:교양관(6호관);16:교육관(3호관);30:금암사회교육원;24:남자생활관;35:태권도(무도관);23:무용관;12:문화관;09:보육교사교육원;05:본관;33:생활관(구관남);34:생활관(구관여);31:생활관(신관남);32:생활관(신관여);26:생활관(행정동);04:신학생회관;06:약학관(8호관);08:어린이집;25:여자생활관;18:연극영상관;22:예술관;07:우영관;13:인문관(1호관);17:자동차전기공학관;01:정문;11:정보공학관;19:조형관(산디);27:종합관(5호관);03:체육강의동;21:학군단;14:학습도서관;29:한내관;28:한의관",

										defaultValue: function() {
											//alert("selRowData : " + selRowData);
											//alert("selRowData.buildingName:	" +	selRowData.buildingName);
											
											//console.log("selRowData : " + selRowData);
											return selRowData == null ? '' : selRowData.buildingName;
										}
						}	
			},
			{ name:	"story", index:	"story", width:	30,	align: "center", sorttype:"float", editable: true,
						editoptions:{ size: 1,
										defaultValue: function() {
											return selRowData == null ?	'' : selRowData.story;
										}
						}
			},
			{ name:	"roomNumber", index: "roomNumber", width: 80, align: "center", editable: true,
						editoptions:{ size: 20,
										defaultValue: function() {
											return selRowData == null ?	'' : selRowData.roomNumber;		
										}
						}
			},
			{ name:	"crDate", index: "crDate", width: 75, align: "center", editable: true,
						editoptions:{ size: 11,
										// readonly: 'readonly',
										defaultValue: function() {
											return selRowData == null ?	'' : selRowData.crDate; 
										}
										,
										dataInit: function(element) {
											$(element).datepicker(
												{
													dateFormat: "yy-mm-dd",
													showOn: "button",
													buttonImage: "/IpmsSpringMVC_JBoss/resources/images/calendar.gif",
													buttonImageOnly: true,
													showButtonPanel: true,
													changeYear: true,
													changeMonth: true
												}
											);
										}
						}
			},
			{ name:	"chDate", index: "chDate", width: 75, align: "center", editable: true,
				editoptions:{ size: 11,
								defaultValue: function() {
									return selRowData == null ?	'' : selRowData.chDate; 
								},
								dataInit: function(element) {
									$(element).datepicker(
										{
											dateFormat: "yy-mm-dd",
											showOn: "button",
											buttonImage: "/IpmsSpringMVC_JBoss/resources/images/calendar.gif",
											buttonImageOnly: true,
											showButtonPanel: true,
											changeYear: true,
											changeMonth: true
										}
									);
								}
					}
			},
			{ name:	"userName",	index: "userName", width: 148, align: "right", editable: true,
						editoptions:{ size: 20,
										defaultValue: function() {
											return selRowData == null ?	'' : selRowData.userName;
										}
						}
			},
			{ name:	"telephone", index:	"telephone", width:	70, align: "right", editable: true,
						editoptions:{ size: 20,
										defaultValue: function() {
											return selRowData == null ?	'' : selRowData.telephone; 
										}
						}
			}			
		],
		postData: {					// Addition String Parameter
			searchItem: "",
			searchOption: "",
			searchWord: ""
		},
/*			jsonReader:	{ 
					root: "ipList",
					page: "page",
					total: "total",
					records: function(obj) { return	obj.length;	},
					repeatitems: false
		},	*/
/*		   jsonReader: {
			repeatitems: false
		}, */
		pager: "#pager",
		width: "900",						// 1024px	(900)
		height:	"231px",					// height: 그리드 높이 (236px) : 10개일때
		//height:	"346px",				// height: 그리드 높이 (236px)
		rowNum:	10,							// 한 화면에 표시할	행의 갯수
		rowList: [ 10, 20, 50, 100, 200, 500, 1000, 5000 ],	// 한페이지에 보여주는 갯수
		rownumbers:	true,					// row 숫자를 보여줌
		rownumWidth: 30,					// the width of the row numbers columns
		multiselect: true,					// checkbox를 통한 다중선택
		//cellEdit:	true,					// cell	수정가능
		//autowidth: true,					// 웹브라우저 가로폭에 맞추기
		sortname: "ipAddress",				// sidx	: ipAddress
		sortorder: "asc",					// sord	: desc,	asc
		viewrecords: true,					// 보기 1 - 10 / 5,000 보이기
		loadtext: "Loading...",
		//recordtext: "View {0} - {1} of (Users) {2}",
		emptyrecords: "No records to view",
		shrinkToFit:false,					// 우측스크롤바 위의 조그만 공간 없애고 거기까지 width 채움
		//prmNames:{npage:1},
		//scroll: true,						// big data, visual scroll
		//pgtext : "Page {0} of {1}",
		gridview: true,						//처리속도를 빠르게	해준다.	
											// 시간측정시 절반가량 로딩시간	감소!!!	
											// 하지만 다음 모듈엔 사용할 수	없다!!
											// treeGrid, subGrid, afterInsertRow(event)
		autoencode:	true,
		//loadonce:	true,					// 이것하면	5,000개중에서 10개만 보인다.
		//editurl: "IpAdminControl.do",
		editurl: "",
		gridComplete: function() {			//실행완료시 load time가져오기
			var	tm = jQuery("#grid").jqGrid('getGridParam','totaltime');
			
			$("#load_time").html("<br><I><font size=-1>Rendered  time  :  " + tm + " ms<font><I>");
		},
		loadComplete: function() { 
		    $("option[value=5000]").text('All');
		},
/*		ondblClickRow: function(rowid) {
			var	rowData	= jQuery("#grid").jqGrid("getRowData", rowid);
			
			alert("ipAddress: "	+ rowData.ipAddress);
			//console.log("ipAddress: "	+ rowData.ipAddress);
		} */
		ondblClickRow: function(rowid) {
			jQuery("#grid").jqGrid("editGridRow", rowid, 
					{
						height: 330,
						closeAfterEdit:true,
						reloadAfterSubmit:true
					}
			);
			//alert("ipAddress:	" +	rowid);
			//console.log("ipAddress: "	+ rowData.ipAddress);
		}
		
// 		onSelectRow: function(rowid, status, e)
// 		{
// 			if (!e || e.which == 1)			// left	button
// 				alert("Left	Button 선택	: "	+ rowid);
// 			else if	(!e	|| e.which == 2)	// right button
// 				alert("Right Button	선택 : " + rowid);
// 			else if	(!e	|| e.which == 13)	// enter button
// 				alert("Enter Button	선택 : " + rowid);
// 		}
// 		ondbClickRow : function(id) {	alert("선택	: "	+ ipAddress); }
		
	});
// ---------------------------------------------------------------------------------------------------------
// End of jQuery("#grid").jqGrid(


	jQuery("#grid").jqGrid('navGrid', '#pager',	// options: add, edit, view, del, search, refresh	
		{ edit:false, add:false, del:false, search:false, view:true, refresh:true,
		  edittext: "수정",
		  edittitle: "레코드 수정",
// 		  addfunc: function() {
// 			  alert("add func()");
// 		  },
		  addtext: "추가",
		  addtitle: "레코드 추가",
		  viewtext: "조회",
		  viewtitle: "레코드 조회",
		  deltext: "삭제",
		  deltitle: "레코드 삭제",
		  refreshtext: "갱신",
		  refreshtitle: "그리드 갱신"
		},
		{},										// edit options, use default
		{},										// add options,
		{},										// del options,
		{},										// search options
		{},										// refresh options
		{}										// view options
	);
	
	jQuery("#grid").jqGrid('navButtonAdd', '#pager',	// Edit form
	{
		id: "edit_grid",
		caption: "수정",
		buttonicon: "ui-icon-pencil",
		onClickButton: editRow,
		position: "last",
		title: "레코드 수정",
		cursor: "pointer"
	});
	
	jQuery("#grid").jqGrid('navButtonAdd', '#pager',	// Add form
	{
		id: "add_grid",
		caption: "추가",
		buttonicon: "ui-icon-plus",
		onClickButton: addRow,
		position: "last",
		title: "레코드 추가",
		cursor: "pointer"
	});
	
	jQuery("#grid").jqGrid('navButtonAdd', '#pager',	// Del form
	{
		id: "del_grid",
		caption: "삭제",
		buttonicon: "ui-icon-trash",
		onClickButton: delRow,
		position: "last",
		title: "레코드 삭제",
		cursor: "pointer"
	});	
	
	jQuery("#grid").jqGrid('navButtonAdd', '#pager',
	{
		caption: "엑셀",
		buttonicon: "ui-icon-arrowthickstop-1-s",		// buttonicon:"ui-icon-save", 
		onClickButton: function ()
		{
			exportData('#grid', 9, 'xls');			// 9 = column 갯수
		},
		position: "last",							// first, last
		title: "엑셀 다운로드",
		cursor: "pointer",
		id: "excel_grid"
	});
	
	//jQuery("#ui-separator").hide();

	
	// Toolbar button 순서 재배치
	//$grid = jQuery("#grid");
	//jQuery("#grid").jqGrid('navGrid', '#pager');
	//var gridid = $.jgrid.jqID($grid[0].id);
	//$("#edit_" + gridid).insertBefore("#del_" + gridid);
	
	$("#view_grid").insertAfter("#excel_grid");
	$("#refresh_grid").insertAfter("#view_grid");
	
	jQuery("grid").jqGrid('navSeparatorAdd', '#pager',
	{
		id: "separator",
		sepclass: "ui-separator",
		sepcontent: "",
		position: "last"
	});	
	
	//alert("gridid : " + gridid);
	
	
	// Search function
// 	jQuery("#grid").jqGrid('searchGrid',
// 	{
// 		sopt: ["eq", "ne", "cn", "bw", "bn"],
// 	});
	
// 	jQuery("#grid").searchGrid(
// 	{
// 		sopt: ["eq", "ne", "cn", "bw", "bn"],
// 		multipleSearch:	true
// 	});
	
	// New 추가
	//$('#ddlSearchItem').selectmenu();
	
	jQuery("#tbxSearchWord").focus();	
	jQuery(".ui-jqgrid-title").replaceWith('<div style="text-align:center; font-size:20px;'	+
			'margin:10px"><span>' +	jQuery(".ui-jqgrid-title").text() +	'</span></div>');
	
	jQuery("#ddlSearchItem").change(function()
	{
		jQuery.ajax(							// $.ajax({
		{  
			url: "/IpmsSpringMVC_JBoss/crud/load",
			dataType: "JSON",					// "text"
			type: "POST",						// "GET"
			success: function(response) {
				
				var str = '';
				
				if (jQuery("#ddlSearchItem").val() == "ipAddressUnused" || jQuery("#ddlSearchItem").val() == "ipGroup") {

					//var list = jQuery.parseJSON(response);
					//console.log("list.IpGroup.length : " + list.IpGroup.length);
					//console.log("list.BuildingName.length : " + list.BuildingName.length);
					//console.log("list.length: " + list.length);
 					
					str += "<select id='tbxSearchWord' name='ddlSelectItem1' class='selectbox'>\n";
 					
					for (var i=0; i<response.IpGroup.length; i++) {
						str += "<option value='" + response.IpGroup[i].IP_GROUP + "'>" + response.IpGroup[i].IP_GROUP + "</option>\n"; 
 						//console.log("ip_group: " + response.IpGroup[i].IP_GROUP);	// IP_GROUP은 대문자
 					}
					
					str += "</select>";
					//console.log("str : " + str);
					
					jQuery("#ddlSearchOption").hide();
					jQuery("#tbxSearchWord").replaceWith(str);
				}
				else if (jQuery("#ddlSearchItem").val() == "buildingName") {
					//var list = jQuery.parseJSON(response);
					
					str += "<select id='tbxSearchWord' name='ddlSelectItem2' class='selectbox'>\n";
 					
					for (var i=0; i<response.BuildingName.length; i++) {
						str += "<option value='" + response.BuildingName[i].BUILDING_NAME + "'>" + response.BuildingName[i].BUILDING_NAME + "</option>\n"; 
 					}
					
					str += "</select>";
					
					jQuery("#ddlSearchOption").hide();
					jQuery("#tbxSearchWord").replaceWith(str);
				}
				else {
					jQuery("#ddlSearchOption").show();
					jQuery("#tbxSearchWord").replaceWith("<input type='text' id='tbxSearchWord' size='20' name='tbxSearchWord' class='textbox'>");
				}
			},
			beforeSend: function() {}
		});
// 		End of jQuery.ajax()

		
//  		if (jQuery(this).val() == "ipGroupTable") {
// 			//alert(jQuery(this).val());
		
// 			jQuery("#tbxSearchWord").attr("disabled", "disabled");
// 		}
// 		else {
// 			jQuery("#tbxSearchWord").removeAttr("disabled");
// 		}
	});
	// end of jQuery().change()
});
// end of jQuery().ready()


function editRow() {
	// Get the currently selected row
	var row = jQuery("#grid").jqGrid('getGridParam','selrow');
	
	if (row != null) 
		jQuery("#grid").jqGrid('editGridRow',row,
			{	url: "/IpmsSpringMVC_JBoss/crud/edit", 
				editData: {
		        },
		        recreateForm: true,
		        beforeShowForm: function(form) {
		        },
				closeAfterEdit: true,
				reloadAfterSubmit:true,					// 첨엔 false
				afterSubmit : function(response, postdata) 
				{ 
		            var result = eval('(' + response.responseText + ')');
					var errors = "";
					
		            if (result.success == false) {
						for (var i = 0; i < result.message.length; i++) {
							errors +=  result.message[i] + "<br/>";
						}
		            }  else {
		            	jQuery("#dialog").text('Entry has been edited successfully');
		            	jQuery("#dialog").dialog( 
								{	title: 'Success',
									modal: true,
									buttons: {"Ok": function()  {
										jQuery(this).dialog("close");} 
									}
								});
	                }
		        	
					return [result.success, errors, null];
				}
			});
	else {
		jQuery("#dialogSelectRow").dialog();
	}
}

function addRow() {
	// Get the currently selected row
    jQuery("#grid").jqGrid('editGridRow', 'new',
    		{ 	url: "/IpmsSpringMVC_JBoss/crud/add", 
					editData: {
			    },
			    recreateForm: true,
			    beforeShowForm: function(form) {
			    },
				closeAfterAdd: true,
				reloadAfterSubmit:true,						// 첨엔 false
				beforeInitData:	function() {
					var	rowid =	jQuery("#grid").jqGrid("getGridParam", "selrow");
					var	rowData	= jQuery("#grid").jqGrid("getRowData", rowid);
					
					rowData.ipGroup = getIpGroup(rowData.ipAddress);
					
					//alert("rowData.ipGroup : " + rowData.ipGroup);
					
					rowData.story = 1;
					rowData.crDate = new Date().format("yyyy-MM-dd");
					rowData.chDate = rowData.crDate;
					
					//console.log("crDate : " + rowData.crDate);
					//console.log("chDate : " + rowData.chDate);

					selRowData = rowData;			// If no selected, null
				},
				afterSubmit : function(response, postdata) 
				{ 
			        var result = eval('(' + response.responseText + ')');
					var errors = "";
					
			        if (result.success == false) {
						for (var i = 0; i < result.message.length; i++) {
							errors +=  result.message[i] + "<br/>";
						}
			        }  else {
			        	jQuery("#dialog").text('Entry has been added successfully');
						jQuery("#dialog").dialog( 
								{	title: 'Success',
									modal: true,
									buttons: {"Ok": function()  {
										jQuery(this).dialog("close");} 
									}
								});
	                }
			    	// only used for adding new records
			    	var new_id = null;
			    	
					return [result.success, errors, new_id];
				}
    		});
}

function delRow() {
	// Get the currently selected row
    var rowids = jQuery("#grid").jqGrid('getGridParam','selarrrow');
    var	delDatas = "";
    
    for (var i=0; i<rowids.length; i++) {
    	var rowdata = jQuery("#grid").jqGrid('getRowData', rowids[i]);
    	delDatas += rowdata.ipAddress + ",";
    }
    
    // A pop-up dialog will appear to confirm the selected action
	if (rowids != "" ) {
		jQuery("#grid").jqGrid('delGridRow', rowids,
          	{ url: '/IpmsSpringMVC_JBoss/crud/delete',
						delData: {ipAddress: delDatas},	          	
						recreateForm: true,
			            beforeShowForm: function(form) {
			              //change title
			              ipLists = delDatas.split(",");
			              var ips = "";
			              
			              for (var i=0; i<ipLists.length-1; i++)
			            	  ips = ips + (i+1) + '. ' + ipLists[i] + '\n';
			              
			              //alert("ips : " + ips);
			              
			              jQuery(".delmsg").replaceWith('<span style="white-space: pre;">' +
			            		  'Delete selected record(s)?' + '\n\n' +
			            			ips + '</span>');
	            		  
						  //hide arrows
			              jQuery('#pData').hide();  
			              jQuery('#nData').hide();  
			            },
          				reloadAfterSubmit:true,		// 처음엔 false
          				closeAfterDelete: true,
          				afterSubmit : function(response, postdata) 
						{ 
			                var result = eval('(' + response.responseText + ')');
							var errors = "";
							
			                if (result.success == false) {
								for (var i = 0; i < result.message.length; i++) {
									errors +=  result.message[i] + "<br/>";
								}
			                }  else {
			                	jQuery("#dialog").text('Entry has been deleted successfully');
			                	jQuery("#dialog").dialog( 
										{	title: 'Success',
											modal: true,
											buttons: {"Ok": function()  {
												jQuery(this).dialog("close");} 
											}
										});
			                }
		                	// only used for adding new records
		                	var new_id = null;
		                	
							return [result.success, errors, new_id];
						}
          	});
	}
	else
	{
		jQuery("#dialogSelectRow").dialog();
	}
}

function searchData()
{
	// @Upgrade from 3.8.x to 4.0.0
// 	jQuery("#grid").jqGrid("appendPostData",
// 	{
// 		searchItem:$("#ddlSearchItem").val(),
// 		searchOption:$("#ddlSearchOption").val(),
// 		searchWord:$("#tbxSearchWord").val()
// 	});
	jQuery("#grid").jqGrid('setGridParam',
	{
		postData: {
			searchItem: function() {
				if ($("#ddlSearchItem").val() == "ipAddress")
					return "ip_address";
				else if ($("#ddlSearchItem").val() == "ipGroup")
					return "ip_group";
				else if ($("#ddlSearchItem").val() == "buildingName")
					return "building";
				else if ($("#ddlSearchItem").val() == "userName")
					return "\"USER\"";
				else if ($("#ddlSearchItem").val() == "roomNumber")
					return "room";
				else
					return $("#ddlSearchItem").val();
			},
			searchOption: function() {
				if ($("#ddlSearchItem").val() == "ipGroup" || 
						$("#ddlSearchItem").val() == "buildingName" ||
						$("#ddlSearchItem").val() == "ipAddressUnused") return "equals";
				return $("#ddlSearchOption").val();
			},
			searchWord:$("#tbxSearchWord").val()
		}
	});
	
	// 	alert("searchItem	: "	+ jQuery("#ddlSearchItem").val());
	// 	alert("searchWord	: "	+ jQuery("#tbxSearchWord").val());
	
	// http://blog.naver.com/jaeik714?Redirect=Log&logNo=140187085974
	// 여기	싸이트 공부중 
	// 그리드 첫페이지로 이동
	jQuery("#grid").jqGrid("setGridParam", { page:1	}).trigger("reloadGrid");
	
	return false;
}



</script>
</head>

<body bgcolor="white" onload="window.resizeTo(960, 640)">		<!-- 960 * 620 -->
<br>

<center>
<table id="grid"></table>
<div id="pager"></div>
<div id="dialogSelectRow" title="Warning" style="display:none">
	<p>Please select row</p>
</div>

<div id="dialog" title="Feature not supported" style="display:none"> 
	<p>That feature is not supported.</p> 
</div> 


	<form name='searchForm'	onSubmit='return searchData();'	action="">
		<table width="900" cellspacing="0" cellpadding="3px" border="0">
			<tr>
				<td></td>
				<td></td>	
			</tr>
			<tr>
<!--
				<td align="left">
 					<a href="javascript:void(0);" onclick="exportData('8', 'xls');">Save as Excel</a>
					<a href="#" download="somedata.xls" onclick="return ExcellentExport.excel(this, 'grid', 'Sheet Name Here');">Export to Excel</a>
				</td>
-->				
				<td	align="right" colspan=2>
					<select	id='ddlSearchItem' name='ddlSearchItem' class='selectbox'>
						<option	value='ipAddress'>IP주소</option>
						<option	value='ipAddressUnused'>IP주소(미사용)</option>
						<option	value='ipGroup'>IP그룹</option>
						<option	value='buildingName'>건물명</option>
						<option	value='userName'>사용자</option>
						<option	value='story'>층</option>
						<option	value='roomNumber'>사무실번호</option>
						<option	value='tel'>전화번호</option>
					</select>
					<select id='ddlSearchOption' name='ddlSearchOption' class='selectoption'>
						<option value='equals'>equals</option>
						<option value='contains'>contains</option>
					</select>
					<input type='text' id='tbxSearchWord' size="20" name='tbxSearchWord' class='textbox'>
					<input type='submit' value='검색' class='search_btn'>
				</td>
			</tr>
			<tr>
				<td	align="center"  colspan=2>
					<div id="load_time"></div>
				</td>
			</tr>
		</table>
	</form>
</center>

<form id="formstyle" action="" method="post" name="formstyle"> 
	<input type="hidden" name="pdfBuffer" id="pdfBuffer" value="" /> 
	<input type="hidden" name="fileName" id="fileName" value="GridExcel" /> 
	<input type="hidden" name="fileType" id="fileType" value="" /> 
</form> 

</body>
</html>