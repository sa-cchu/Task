package controller.user;

import java.io.IOException;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import domain.Employee;
import service.EmployeeEditService;

@WebServlet("/userEditConfirm")
public class UserEditConfirmController extends HttpServlet {
	private static final long serialVersionUID = 1L;

	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		request.setCharacterEncoding("UTF-8");
		
		String loginId = request.getParameter("loginId");
		String password = request.getParameter("editPassword");
		String name = request.getParameter("editName");
		
		Employee employee = new Employee(loginId, password, name);
		EmployeeEditService editService = new EmployeeEditService();
		editService.employeeEditDo(employee);
		boolean result = editService.employeeEditDo(employee);
		
		if(result == true) {
			RequestDispatcher rd = request.getRequestDispatcher("/jsp/user/userEditDone.jsp");
			rd.forward(request, response);
		}else {
			request.setAttribute("editError", "情報の更新に失敗しました");
			RequestDispatcher rd = request.getRequestDispatcher("/jsp/user/userEdit.jsp");
			rd.forward(request, response);
		}
	}

}
