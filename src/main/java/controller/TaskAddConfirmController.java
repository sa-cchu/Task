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
import service.TaskAddService;

@WebServlet("/taskAddConfirm")
public class TaskAddConfirmController extends HttpServlet {
	private static final long serialVersionUID = 1L;

	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {
		request.setCharacterEncoding("UTF-8");

		String projectId = request.getParameter("projectId");
		String employeeId = request.getParameter("employeeId");
		String taskDetail = request.getParameter("taskDetail");
		String taskLimit = request.getParameter("taskLimit");
		String taskimportance = request.getParameter("taskImportance");

		int projectIdInt = Integer.parseInt(projectId);
		int employeeIdInt = Integer.parseInt(employeeId);
		Task task = new Task(projectIdInt, employeeIdInt, taskDetail, taskLimit, taskimportance);

		TaskAddService addService = new TaskAddService();
		boolean result = addService.taskEntryDo(task);

		if (result == true) {
			RequestDispatcher rd = request.getRequestDispatcher("/jsp/adomin/taskAddDone.jsp");
			rd.forward(request, response);
		} else {
			request.setAttribute("taskAddError", "タスク追加登録に失敗しました");
			EmployeeDAO dao = new EmployeeDAO();
			List<EmployeeDTO> employeeList = dao.employeeFind();
			request.setAttribute("employeeList", employeeList);
			ProjectDAO projectDAO = new ProjectDAO();
			List<ProjectDTO> projectList = projectDAO.projectFind();
			request.setAttribute("projectList", projectList);
			RequestDispatcher rd = request.getRequestDispatcher("/jsp/adomin/taskAdd.jsp");
			rd.forward(request, response);
		}
	}

}
