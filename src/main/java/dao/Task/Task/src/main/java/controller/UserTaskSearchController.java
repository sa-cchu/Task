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
import dto.EmployeeDTO;
import dto.TaskDTO;
import service.UserTaskSearchService;
import validation.Validation;

@WebServlet("/userTaskSearch")
public class UserTaskSearchController extends HttpServlet {
	private static final long serialVersionUID = 1L;

	protected void doGet(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {
		EmployeeDAO dao = new EmployeeDAO();
		List<EmployeeDTO> employeeList = dao.employeeFind();
		request.setAttribute("employeeList", employeeList);

		RequestDispatcher rd = request.getRequestDispatcher("/jsp/adomin/userTaskSearch.jsp");
		rd.forward(request, response);
	}

	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {
		request.setCharacterEncoding("UTF-8");
		String employeeIdStr = request.getParameter("employeeId");

		Validation validation = new Validation();
		validation.isBlank("社員番号", employeeIdStr);
		validation.isNum("社員番号", employeeIdStr);

		if (validation.hasErrorMsg()) {
			EmployeeDAO dao = new EmployeeDAO();
			List<EmployeeDTO> employeeList = dao.employeeFind();
			request.setAttribute("employeeList", employeeList);

			request.setAttribute("errorMsg", validation.getErrorMsgList());
			RequestDispatcher rd = request.getRequestDispatcher("/jsp/adomin/userTaskSearch.jsp");
			rd.forward(request, response);
			return;
		}

		int employeeId = Integer.parseInt(employeeIdStr);
		UserTaskSearchService service = new UserTaskSearchService();
		List<TaskDTO> tasks = service.userTaskSearch(employeeId);

		EmployeeDAO dao = new EmployeeDAO();
		List<EmployeeDTO> employeeList = dao.employeeFind();
		request.setAttribute("employeeList", employeeList);

		if (tasks == null || tasks.isEmpty()) {
			request.setAttribute("searchError", "該当するユーザーのタスクはありませんでした");

		} else {
			request.setAttribute("tasks", tasks);
		}
		RequestDispatcher rd = request.getRequestDispatcher("/jsp/adomin/userTaskSearch.jsp");
		rd.forward(request, response);
	}

}
