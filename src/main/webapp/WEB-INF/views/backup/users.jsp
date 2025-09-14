<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://www.springframework.org/tags/form" prefix="form" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<%@	page language="java" contentType="text/html; charset=UTF-8"	pageEncoding="UTF-8"%>

<head>
	<link rel="stylesheet" type="text/css" media="screen" href="/IpmsSpringMVC/resources/css/jquery/ui-lightness/jquery-ui-1.8.6.custom.css" />
	<link rel="stylesheet" type="text/css" media="screen" href="/IpmsSpringMVC/resources/css/jqgrid/ui.jqgrid.css" />

	<script type="text/javascript" src="/IpmsSpringMVC/resources/js/jquery/jquery-1.4.4.min.js"></script>
	<script type="text/javascript">
	    var jq = jQuery.noConflict();
	</script>
	<script type="text/javascript" src="/IpmsSpringMVC/resources/js/jquery/jquery-ui-1.8.6.custom.min.js"></script> 
	<script type="text/javascript" src="/IpmsSpringMVC/resources/js/jqgrid/grid.locale-en.js" ></script>
	<script type="text/javascript" src="/IpmsSpringMVC/resources/js/jqgrid/jquery.jqGrid.min.js"></script>
	
	<meta http-equiv="Content-Type" content="text/html; charset=UTF-8" />
	<title>JqGrid - Spring4 MVC Integration Tutorial</title>
	
</head>

<body >

<script type="text/javascript">
	jq(function() {
		jq("#grid").jqGrid({
		   	url:'/IpmsSpringMVC/crud',			// url:'/IpmsSpringMVC/krams/crud'
			datatype: 'json',
			mtype: 'GET',
		   	colNames:['Id', 'First Name', 'Last Name'],
		   	colModel:[
		   		{name:'id',index:'id', width:30,editable:false,editoptions:{readonly:true,size:10},hidden:false},
		   		{name:'firstName',index:'lastName', width:100,editable:true, editrules:{required:true}, editoptions:{size:10}},
		   		{name:'lastName',index:'firstName', width:100,editable:true, editrules:{required:true}, editoptions:{size:10}}
		   	],
		   	postData: { 
			},
			rowNum:5,
		   	rowList:[10, 20, 50, 100, 500, 1000, 5000, 10000],
		   	width: 800,		// 800
		   	height: 120,	// 150
		   	//height: 245,	// rowNum : 10
		   	//autowidth: true,
			rownumbers: true,
		   	pager: '#pager',
		   	sortname: 'id',
		    viewrecords: true,
		    sortorder: "asc",
		    caption:"Users",
		    emptyrecords: "Empty records",
		    loadonce: false,
		    //loadonce:true,
		    loadComplete: function() {
			},
		    jsonReader : {
		        root: "rows",
		        page: "page",
		        total: "total",
		        records: "records",
		        repeatitems: false,
		        cell: "cell",
		        id: "id"
		    }
		});
		
		jq("#grid").jqGrid('navGrid','#pager',			// options :add,edit,view,del,search,refresh
				{edit:false,add:false,del:false,search:false,refresh:false,view:false},
				{ },		// edit options, use default settings for edit
		        { },		// add options, use default settings for add
		        { },		// del options, delete instead that del:false we need this
				{			// search options
// 			    	sopt:['eq', 'ne', 'lt', 'gt', 'cn', 'bw', 'ew'],
// 			        closeOnEscape: true, 
// 			        	multipleSearch: true, 
// 			         	closeAfterSearch: true
				},
				{},			// refresh options
				{}			// view options
		);

		jq("#grid").navButtonAdd('#pager',				// 수정
		{ 	caption:"수정",
			buttonicon:"ui-icon-pencil", 
			onClickButton: editRow,
			position: "last",
			title:"레코드 수정",						// 풍선 도움말
			cursor: "pointer"
		});
		
		jq("#grid").navButtonAdd('#pager',				// 추가
				{ 	caption:"추가", 
					buttonicon:"ui-icon-plus", 
					onClickButton: addRow,
					position: "last", 
					title:"레코드 추가", 
					cursor: "pointer"
				} 
		);
		
		jq("#grid").navButtonAdd('#pager',				// 삭제
			{ 	caption:"삭제", 
				buttonicon:"ui-icon-trash", 
				onClickButton: deleteRow,
				position: "last", 
				title:"레코드 삭제", 
				cursor: "pointer"
			} 
		);
		
		jq("#grid").navButtonAdd('#pager',				// 검색
				{ 	caption:"갱신", 
					buttonicon:"ui-icon-refresh", 
					onClickButton: function () {
				         //alert('"Refresh" button is clicked!');
				     	jQuery("#grid").jqGrid("setGridParam", { page:1	}).trigger("reloadGrid");
				     },
					position: "last", 
					title:"레코드 갱신", 
					cursor: "pointer"
				} 
			);

// 		jq("#btnFilter").click(function(){
// 			jq("#grid").jqGrid('searchGrid',
// 					{multipleSearch: false, 
// 						sopt:['eq']}
// 			);
// 		});

		// Toolbar Search
		jq("#grid").jqGrid('filterToolbar',{stringResult: true,searchOnEnter : true, defaultSearch:"cn"});

	});
</script>
  

<script type="text/javascript">

function addRow() {

	// Get the currently selected row
    jq("#grid").jqGrid('editGridRow','new',
    		{ 	url: "/IpmsSpringMVC/crud/add", 
					editData: {
			    },
			    recreateForm: true,
			    beforeShowForm: function(form) {
			    },
				closeAfterAdd: true,
				reloadAfterSubmit:true,						// 첨엔 false
				afterSubmit : function(response, postdata) 
				{ 
			        var result = eval('(' + response.responseText + ')');
					var errors = "";
					
			        if (result.success == false) {
						for (var i = 0; i < result.message.length; i++) {
							errors +=  result.message[i] + "<br/>";
						}
			        }  else {
			        	jq("#dialog").text('Entry has been added successfully');
						jq("#dialog").dialog( 
								{	title: 'Success',
									modal: true,
									buttons: {"Ok": function()  {
										jq(this).dialog("close");} 
									}
								});
	                }
			    	// only used for adding new records
			    	var new_id = null;
			    	
					return [result.success, errors, new_id];
				}
    		});

}

function editRow() {
	// Get the currently selected row
	var row = jq("#grid").jqGrid('getGridParam','selrow');
	
	if( row != null ) 
		jq("#grid").jqGrid('editGridRow',row,
			{	url: "/IpmsSpringMVC/crud/edit", 
				editData: {
		        },
		        recreateForm: true,
		        beforeShowForm: function(form) {
		        },
				closeAfterEdit: true,
				//reloadAfterSubmit:false,
				reloadAfterSubmit:true,
				afterSubmit : function(response, postdata) 
				{ 
		            var result = eval('(' + response.responseText + ')');
					var errors = "";
					
		            if (result.success == false) {
						for (var i = 0; i < result.message.length; i++) {
							errors +=  result.message[i] + "<br/>";
						}
		            }  else {
		            	jq("#dialog").text('Entry has been edited successfully');
						jq("#dialog").dialog( 
								{	title: 'Success',
									modal: true,
									buttons: {"Ok": function()  {
										jq(this).dialog("close");} 
									}
								});
	                }
		        	
					return [result.success, errors, null];
				}
			});
	else jq( "#dialogSelectRow" ).dialog();
}

function deleteRow() {
	// Get the currently selected row
    var row = jq("#grid").jqGrid('getGridParam','selrow');

    // A pop-up dialog will appear to confirm the selected action
	if( row != null ) 
		jq("#grid").jqGrid( 'delGridRow', row,
          	{ url: '/IpmsSpringMVC/crud/delete', 
						recreateForm: true,
			            beforeShowForm: function(form) {
			              //change title
			              jq(".delmsg").replaceWith('<span style="white-space: pre;">' +
			            		  'Delete selected record?' + '</span>');
	            		  
						  //hide arrows
			              jq('#pData').hide();  
			              jq('#nData').hide();  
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
			                	jq("#dialog").text('Entry has been deleted successfully');
								jq("#dialog").dialog( 
										{	title: 'Success',
											modal: true,
											buttons: {"Ok": function()  {
												jq(this).dialog("close");} 
											}
										});
			                }
		                	// only used for adding new records
		                	var new_id = null;
		                	
							return [result.success, errors, new_id];
						}
          	});
	 else jq( "#dialogSelectRow" ).dialog();
}

</script>  
  
<p>JqGrid - Spring 3 MVC Integration Tutorial</p>
<div id="jqgrid">
	<table id="grid"></table>
	<div id="pager"></div>
</div>

<div id="dialog" title="Feature not supported" style="display:none">
	<p>That feature is not supported.</p>
</div>

<div id="dialogSelectRow" title="Warning" style="display:none">
	<p>Please select row</p>
</div>

</body>

</html>