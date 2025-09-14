package ipms.excel;

import ipms.log.LogFlag;

import java.io.IOException;
import java.io.PrintWriter;
import javax.servlet.ServletException;
import javax.servlet.ServletOutputStream;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import org.springframework.web.bind.annotation.RequestMapping;
import org.xhtmlrenderer.pdf.ITextRenderer;

/**
*
* @author taher.tinwala
*/

@RequestMapping("/crud/GenerateGridPDFs")
public class GenerateGridPDFs extends HttpServlet
{
	protected void processRequest(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException
	{
		//response.setContentType("text/html;charset=UTF-8");

		try {
			String pdfBuffer = request.getParameter("pdfBuffer");
			String fileName = request.getParameter("fileName");
			String fileType = request.getParameter("fileType");
			boolean isPDF = fileType.equals("pdf");
			
			if (isPDF) {
				ServletOutputStream outputStream = response.getOutputStream();
				ITextRenderer renderer = new ITextRenderer();
				renderer.setDocumentFromString(pdfBuffer);
				renderer.layout();
				
				response.setContentType("application/octet-stream"); 
				response.setHeader("Content-Disposition", "attachment;filename=\"" + fileName +"."+fileType+ "\"");
				renderer.createPDF(outputStream);

				outputStream.flush();
				outputStream.close();
			}
			else {
				//response.setContentType("application/vnd.ms-excel; charset=euc-kr");
				response.setContentType("application/vnd.ms-excel");
				//response.setCharacterEncoding("ksc5601");
				response.setHeader("Content-Disposition", "attachment;filename=\"" + fileName + "." + fileType + "\"");
				
				PrintWriter out = response.getWriter();

				out.print(pdfBuffer);
				out.close();
			}
		} catch (Exception e) { 
			if (LogFlag.getFlag())	
				System.out.println("Debug> Exception in GenerateGridPDFs : " + e); 
		}
	}

	@Override 
	protected void doGet(HttpServletRequest request, HttpServletResponse response) 
		throws ServletException, IOException {
		processRequest(request, response); 
	}

	@Override
	protected void doPost(HttpServletRequest request, HttpServletResponse response) 
		throws ServletException, IOException {
		processRequest(request, response); 
	}

	@Override 
	public String getServletInfo() {
		return "Short description";
	}
}