/**
 * 
 */
function exportData(tableId, cols, file)
{
	var i, j = 0;
	
	// var columns = cols.toString().split(","); 
	var columnNms = jQuery(tableId).jqGrid('getGridParam', 'colNames'); 
	var theads = "";
	
	// 다중선택 시험
//	var rowids = jQuery(tableId).jqGrid('getGridParam', 'selarrrow');
	//alert("rowids = " + rowids);
	//alert("rowids.length = " + rowids.length);
	//var data = "";
	
//	for (i=0; i<rowids.length; i++) {
//		var rowdata = jQuery(tableId).jqGrid('getRowData', rowids[i]);
//		
//		// Get row id which is selected
//		// alert("rowids[" + i + "] = " + rowids[i]);
//		
//		//data += rowdata.ipAddress + ","; 
//	}
	
	//alert("rowids.length = " + rowids.length);
	//alert("data = " + data);
	
	//alert("columns = " + columns);
	//alert("columns.length = " + columns.length);
	
	//alert("columnNms = " + columnNms);
	//alert("columnNms.length = " + columnNms.length);
	// columnNms.length = 10, 
	
	theads = theads + "<th>" + "No" + "</th>";
	
	//alert("theads = " + theads);
	
	// Title of excel columns
	for (i=0+2; i<columnNms.length; i++) {
		//if (i != 3)										// skip hidden field - ipAddressOld
			theads = theads + "<th>"+columnNms[i]+"</th>";
	}
	
	//alert("theads = " + theads);
	
	theads = "<tr>" + theads + "</tr>"; 
	
	//alert("theads = " + theads);

	//
	// All IDs
	//
	var mya = new Array();
	
	mya = jQuery(tableId).getDataIDs();				// Get All IDs 
	var data = jQuery(tableId).getRowData(mya[0]);	// Get First row to get the labels
	//alert("mya = " + mya);
	//alert("mya[0] = " + mya[0]);
	//alert("data = " + data);
	//alert(data['id']);

	var colNames = new Array();

	//alert("mya = " + mya);
	//alert("data = " + data);
	
	// Get colNames
	for (var title in data)
	{
		if (title != "ipAddressOld") {
			colNames[j] = title;
			//alert("title = " + title);
			//alert("data[" + title + "] = " + data[title]);
		
			//alert("colNames[" + j + "] = " +colNames[j]);
			j++;
		}
	}
	
	//
	// IDs which is selected
	//
	mya = jQuery(tableId).getGridParam('selarrrow');// Get Selected IDs 
	//var data = jQuery(tableId).getRowData(mya[0]);	// Get First row to get the labels	
	
	//alert("mya = " + mya);
	//alert("mya.length = " + mya.length);
	
	var pageHead = "JQGrid Excel<br><br>"; 
	var html = "<html><head><meta http-equiv=\"content-type\" content=\"text/html; charset=utf-8\" />";
	html = html + "<style script='css/text'>table.tableList_1 th {border:1px solid #a8da7f; border-bottom:2px solid #a8da7f; text-align:center; vertical-align: middle; padding:5px; background:#e4fad0;}table.tableList_1 td {border:1px solid #a8da7f; text-align: left; vertical-align: top; padding:5px;}</style></head><body><div class='pageHead_1'>"+pageHead+"</div><table border='"+(file=='pdf'? '0' : '1')+"' class='tableList_1 t_space' cellspacing='10' cellpadding='0'>" + theads; 
	//var html = "<html><head><style script='css/text'>table.tableList_1 th {border:1px solid #a8da7f; border-bottom:2px solid #a8da7f; text-align:center; vertical-align: middle; padding:5px; background:#e4fad0;}table.tableList_1 td {border:1px solid #a8da7f; text-align: left; vertical-align: top; padding:5px;}</style></head><body>"+pageHead+"<table border='"+(file=='pdf'? '0' : '1')+"' class='tableList_1 t_space' cellspacing='10' cellpadding='0'>" + theads;
	
	//alert("mya.length = " + mya.length);
	//alert("html = " + html);

	//alert("cols = " + cols);
	
	for (i=0; i<mya.length; i++) 
	{
		//alert("for()");
		
		html = html + "<tr><td>" + (i+1) + "</td>"; 
		data = jQuery(tableId).getRowData(mya[i]); 				// get each row

		for (j=0; j<cols; j++)
		{
			//if (j != 3)										// skip hidden field - ipAddressOld
			//{
			//alert("colNames["+ j + "] = " + colNames[j] + " --- data[colNames[j]] = " + data[colNames[j]]);
			//alert("data[colNames[" + j + "]] = " + data[colNames[j]]);
			
			html = html + "<td>" + data[colNames[j]] +"</td>";
			//}
		}
		
		html = html + "</tr>";  // output each row with end of line
	}

//	if (mya.length == 0)
//	{
//		html = html + "<tr><td></td></tr>";
//	}
	
	html = html + "</table></body></html>";  // end of line at the end

	//alert(html);

	document.formstyle.pdfBuffer.value = html; 
	document.formstyle.fileType.value = file; 
	document.formstyle.method = 'POST'; 
	document.formstyle.action = '/IpmsSpringMVC_JBoss/crud/GenerateGridPDFs';  // send it to server which will open this contents in excel file 
	document.formstyle.submit();
}




function exportExcel(tableId, colNo, file)
{
	var mya = new Array();
	mya = $(tableId).getDataIDs();  // Get All IDs
	var data = $(tableId).getRowData(mya[0]);     // Get First row to get the labels
	var colNames = new Array();
	var ii = 0;

	//alert("data = " + data);
	//alert("tableId = " + tableId);

    // capture col names
	for (var i in data) {
		colNames[ii++] = i;
	}

	var html = "";
	//�÷����� �ִ��۾�
	var colTitle = $(tableId).jqGrid('getGridParam', 'colNames');

	html = html + "No\t"; //No ���̱�
 
	//alert("colTitle = " + colTitle);
	
	for (var j = 2; j <= colNo+1; j++) {
		//alert("colTitle[" + j + "] = " + colTitle[j]);
		//alert("before> html = " + html);
		
		//if (j != 3)							// skip hidden field - ipAddressOld
			html = html + colTitle[j] + "\t";	// output each column as tab delimited
		
		//alert("after> html = " + html);
	}
	
	//alert("@End of j = " + j);
	//alert("@colNo = " + colNo);
	html = html + "\n";

	//alert("after> html = " + html);
	//alert("mya = " + mya);

	for (i = 0; i < mya.length; i++) {
		data = $(tableId).getRowData(mya[i]); // get each row
		
		//alert("data = " + data);
		
		html = html + (i+1) + "\t";

		for (var j = 0; j < colNo; j++) {
			if (j != 1) {						// hidden column
				//alert("colNames[" + j + "] = " + colNames[j]);
					
				//alert("data[colNames[" + j + "] = " + data[colNames[j]]);
				html = html + data[colNames[j]] + "\t"; // output each column as tab delimited
			}
		}
	
		html = html + "\n";  // output each row with end of line
	}

	html = html + "\n";  // end of line at the end

	alert("html = " + html);
	
	document.formstyle.pdfBuffer.value = html;
	document.formstyle.fileType.value = file;
	document.formstyle.method = 'POST';
	document.formstyle.action = '/IpmsSpringMVC_JBoss/crud/GenerateGridPDFs';  // send it to server which will open this contents in excel file
	document.formstyle.target = '_top';
	document.formstyle.submit();

	//alert("End of JS");
}