package upload;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import operation.FileOperator;

/**
 * Servlet implementation class FileDelete
 */
@WebServlet("/delete")
public class FileDelete extends HttpServlet {
	private static final long serialVersionUID = 1L;
       FileOperator operation;
    /**
     * @see HttpServlet#HttpServlet()
     */
    public FileDelete() {
    	super();
    	operation =new FileOperator(this);
    }
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		response.sendRedirect("upload");
	}
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		request.setCharacterEncoding("UTF-8");
		response.setCharacterEncoding("UTF-8");
		
		String[] files=request.getParameterValues("check");
		if(files !=null) {
			operation.deleteFile(files);
		}
		doGet(request, response);
	}

}

