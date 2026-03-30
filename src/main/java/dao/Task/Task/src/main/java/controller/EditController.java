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
import service.EmployeeRegisterService;
import validation.Validation;

@WebServlet("/edit")
public class EditController extends HttpServlet {
	private static final long serialVersionUID = 1L;

	protected void doGet(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {
		EmployeeDAO dao = new EmployeeDAO();
		List<EmployeeDTO> employeeList = dao.employeeFind();
		request.setAttribute("employeeList", employeeList);
		RequestDispatcher rd = request.getRequestDispatcher("/jsp/adomin/edit.jsp");
		rd.forward(request, response);
	}

	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {
		request.setCharacterEncoding("UTF-8");

		String editLoginId = request.getParameter("editLoginId");
		String editName = request.getParameter("editName");
		String editPassword = request.getParameter("editPassword");

		Validation validation = new Validation();
		validation.isBlank("パスワード", editPassword);
		validation.isBlank("名前", editName);
		validation.length("パスワード", editPassword, 8);
		validation.length("名前", editName, 1, 8);

		if (validation.hasErrorMsg()) {
			EmployeeDAO dao = new EmployeeDAO();
			List<EmployeeDTO> employeeList = dao.employeeFind();
			request.setAttribute("employeeList", employeeList);
			request.setAttribute("errorMsg", validation.getErrorMsgList());
			RequestDispatcher rd = request.getRequestDispatcher("/jsp/adomin/edit.jsp");
			rd.forward(request, response);
			return;
		}

		Employee employee = new Employee(editLoginId, editName, editPassword);
		EmployeeRegisterService registerService = new EmployeeRegisterService();
		boolean result = registerService.employeeEntryConfirm(employee);

		if (result == false) {
			request.setAttribute("editLoginId", editLoginId);
			request.setAttribute("editName", editName);
			request.setAttribute("editPassword", editPassword);
			RequestDispatcher rd = request.getRequestDispatcher("/jsp/adomin/editConfirm.jsp");
			rd.forward(request, response);
		} else {
			validation.addErrorMsg("入力いただいたID[" + editLoginId + "]は存在しません");
			request.setAttribute("errorMsg", validation.getErrorMsgList());
			EmployeeDAO dao = new EmployeeDAO();
			List<EmployeeDTO> employeeList = dao.employeeFind();
			request.setAttribute("employeeList", employeeList);
			RequestDispatcher rd = request.getRequestDispatcher("/jsp/adomin/edit.jsp");
			rd.forward(request, response);

		}

	}
}
