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
import service.EmployeeDeleteService;

@WebServlet("/delete")
public class DeleteController extends HttpServlet {
	private static final long serialVersionUID = 1L;

	protected void doGet(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {
		EmployeeDAO dao = new EmployeeDAO();
		List<EmployeeDTO> employeeList = dao.employeeFind();
		request.setAttribute("employeeList", employeeList);

		RequestDispatcher rd = request.getRequestDispatcher("/jsp/adomin/delete.jsp");
		rd.forward(request, response);
	}

	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {
		String loginId = request.getParameter("deleteLoginId");
		Employee employee = new Employee(loginId, null, null);
		EmployeeDeleteService deleteService = new EmployeeDeleteService();
		boolean result = deleteService.employeeDleteDo(employee);

		if (result == true) {
			RequestDispatcher rd = request.getRequestDispatcher("/jsp/adomin/deleteDone.jsp");
			rd.forward(request, response);
		} else {
			request.setAttribute("deleteError", "メンバー削除に失敗しました");
			EmployeeDAO dao = new EmployeeDAO();
			List<EmployeeDTO> employeeList = dao.employeeFind();
			request.setAttribute("employeeList", employeeList);
			
			RequestDispatcher rd = request.getRequestDispatcher("/jsp/adomin/delete.jsp");
			rd.forward(request, response);
		}
	}

}
