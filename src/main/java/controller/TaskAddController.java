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
import dao.ProjectDAO;
import domain.Task;
import dto.EmployeeDTO;
import dto.ProjectDTO;
import validation.Validation;

@WebServlet("/taskAdd")
public class TaskAddController extends HttpServlet {
	private static final long serialVersionUID = 1L;

	protected void doGet(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {
		EmployeeDAO dao = new EmployeeDAO();
		List<EmployeeDTO> employeeList = dao.employeeFind();
		request.setAttribute("employeeList", employeeList);
		ProjectDAO projectDAO = new ProjectDAO();
		List<ProjectDTO> projectList = projectDAO.projectFind();
		request.setAttribute("projectList", projectList);
		RequestDispatcher rd = request.getRequestDispatcher("/jsp/adomin/taskAdd.jsp");
		rd.forward(request, response);
	}

	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {
		request.setCharacterEncoding("UTF-8");
		String projectId = request.getParameter("projectId");
		String employeeId = request.getParameter("employeeId");
		String taskDetail = request.getParameter("taskDetail");
		String y = request.getParameter("limitYear");
		String m = request.getParameter("limitMonth");
		String d = request.getParameter("limitDay");
		String taskLimit = y + "-" + m + "-" + d;
		String taskImportance = request.getParameter("taskImportance");

		Validation validation = new Validation();
		validation.isBlank("プロジェクトID", projectId);
		validation.isBlank("社員番号", employeeId);
		validation.isBlank("タスク内容", taskDetail);
		validation.length("タスク内容", taskDetail, 1, 10);
		validation.isNum("プロジェクトID", projectId);
		validation.isNum("社員番号", employeeId);

		if (validation.hasErrorMsg()) {
			request.setAttribute("errorMsg", validation.getErrorMsgList());
			EmployeeDAO dao = new EmployeeDAO();
			List<EmployeeDTO> employeeList = dao.employeeFind();
			request.setAttribute("employeeList", employeeList);
			ProjectDAO projectDAO = new ProjectDAO();
			List<ProjectDTO> projectList = projectDAO.projectFind();
			request.setAttribute("projectList", projectList);
			RequestDispatcher rd = request.getRequestDispatcher("/jsp/adomin/taskAdd.jsp");
			rd.forward(request, response);
			return;
		}

		int projectIdInt = Integer.parseInt(projectId);
		int employeeIdInt = Integer.parseInt(employeeId);
		Task task = new Task(projectIdInt, employeeIdInt, taskDetail, taskLimit, taskImportance);
		request.setAttribute("task", task);
		RequestDispatcher rd = request.getRequestDispatcher("/jsp/adomin/taskAddConfirm.jsp");
		rd.forward(request, response);
	}

}
