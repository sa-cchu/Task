package controller;

import java.io.IOException;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import domain.Employee;
import service.EmployeeRegisterService;
import validation.Validation;

@WebServlet("/add")
public class AddController extends HttpServlet {
	private static final long serialVersionUID = 1L;

	protected void doGet(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {
		RequestDispatcher rd = request.getRequestDispatcher("/jsp/adomin/add.jsp");
		rd.forward(request, response);
	}

	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {
		request.setCharacterEncoding("UTF-8");

		String loginId = request.getParameter("loginId");
		String password = request.getParameter("password");
		String name = request.getParameter("name");

		Validation validation = new Validation();
		validation.isBlank("ユーザーID", loginId);
		validation.isBlank("パスワード", password);
		validation.isBlank("名前", name);
		validation.length("ユーザーID", loginId, 1, 8);
		validation.length("パスワード", password, 8);
		validation.length("名前", name, 1, 10);
		validation.isAlphanumeric("ユーザーID", loginId);

		if (validation.hasErrorMsg()) {
			request.setAttribute("errorMsg", validation.getErrorMsgList());
			RequestDispatcher rd = request.getRequestDispatcher("/jsp/adomin/add.jsp");
			rd.forward(request, response);
			return;
		}

		Employee addEmployee = new Employee(loginId,password,name);
		EmployeeRegisterService registerService = new EmployeeRegisterService();
		boolean result = registerService.employeeEntryConfirm(addEmployee);

		if (result == true) {
			request.setAttribute("addEmployee", addEmployee);
			RequestDispatcher rd = request.getRequestDispatcher("/jsp/adomin/addConfirm.jsp");
			rd.forward(request, response);
		} else {
			validation.addErrorMsg("入力いただいたID[" + loginId + "]は既に使われています");
			request.setAttribute("errorMsg", validation.getErrorMsgList());
			RequestDispatcher rd = request.getRequestDispatcher("/jsp/adomin/add.jsp");
			rd.forward(request, response);

		}

	}

}
