package controller.user;

import java.io.IOException;
import java.util.ArrayList;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import dao.TaskDAO;
import domain.Task;
import dto.TaskDTO;
import service.TaskDeleteService;

@WebServlet("/userTaskDelete")
public class UserTaskDeleteController extends HttpServlet {
	private static final long serialVersionUID = 1L;

	protected void doGet(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {
		request.setCharacterEncoding("UTF-8");
		String employeeIdStr = request.getParameter("employeeId");
		int employeeId = Integer.parseInt(employeeIdStr);
		TaskDAO taskDAO = new TaskDAO();
		ArrayList<TaskDTO> myTaskList = taskDAO.myTaskFind(employeeId);
		request.setAttribute("myTaskList", myTaskList);

		RequestDispatcher rd = request.getRequestDispatcher("/jsp/user/userTaskDelete.jsp");
		rd.forward(request, response);
	}

	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {
		request.setCharacterEncoding("UTF-8");
		String taskIdStr = request.getParameter("taskId");

		int taskId = Integer.parseInt(taskIdStr);
		Task task = new Task(taskId);
		TaskDeleteService deleteService = new TaskDeleteService();
		boolean result = deleteService.taskDeleteDo(task);

		if (result == true) {
			RequestDispatcher rd = request.getRequestDispatcher("/jsp/user/userTaskDeleteDone.jsp");
			rd.forward(request, response);
		} else {
			request.setAttribute("deleteError", "タスク情報の削除に失敗しました");
			RequestDispatcher rd = request.getRequestDispatcher("/jsp/user/useerTaskDelete.jsp");
			rd.forward(request, response);
		}
	}

}
