package controller;

import java.io.IOException;
import java.util.List;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import dao.EmployeeDAO;
import domain.Employee;
import dto.EmployeeDTO;
import service.EmployeeEditService;

@WebServlet("/editConfirm")
public class EditConfirmController extends HttpServlet {
	private static final long serialVersionUID = 1L;

	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		request.setCharacterEncoding("UTF-8");
		String loginId = request.getParameter("editLoginId");
		String password = request.getParameter("editPassword");
		String name = request.getParameter("editName");
		
		Employee employee = new Employee(loginId,password,name);
		EmployeeEditService editService = new EmployeeEditService();
		boolean result = editService.employeeEditDo(employee);
		
		if(result == true) {
			RequestDispatcher rd = request.getRequestDispatcher("/jsp/adomin/editDone.jsp");
			rd.forward(request, response);
		}else {
			request.setAttribute("editError", "情報の更新に失敗しました");
			EmployeeDAO dao = new EmployeeDAO();
			List<EmployeeDTO> employeeList = dao.employeeFind();
			request.setAttribute("employeeList", employeeList);
			RequestDispatcher rd = request.getRequestDispatcher("/jsp/adomin/edit.jsp");
			rd.forward(request, response);
		}
	
	}

}
