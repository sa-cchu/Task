package controller;

import java.io.IOException;
import java.util.List;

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
import validation.Validation;

@WebServlet("/taskDelete")
public class TaskDeleteController extends HttpServlet {
	private static final long serialVersionUID = 1L;

	protected void doGet(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {
		TaskDAO taskDAO =new TaskDAO();
		List<TaskDTO> taskList =taskDAO.taskFind();
		request.setAttribute("taskList", taskList);
		RequestDispatcher rd = request.getRequestDispatcher("/jsp/adomin/taskDelete.jsp");
		rd.forward(request, response);

	}

	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {
		String deleteTaskId = request.getParameter("deleteTaskId");

		Validation validation = new Validation();
		validation.isBlank("タスクID", deleteTaskId);
		validation.isNum("タスクID", deleteTaskId);

		if (validation.hasErrorMsg()) {
			TaskDAO taskDAO =new TaskDAO();
			List<TaskDTO> taskList =taskDAO.taskFind();
			request.setAttribute("taskList", taskList);
			request.setAttribute("errorMsg", validation.getErrorMsgList());
			RequestDispatcher rd = request.getRequestDispatcher("/jsp/adomin/taskDelete.jsp");
			rd.forward(request, response);
			return;
		}

		int deleteTaskIdInt = Integer.parseInt(deleteTaskId);
		Task task = new Task(deleteTaskIdInt);
		TaskDeleteService deleteService = new TaskDeleteService();
		boolean result = deleteService.taskDeleteDo(task);

		if (result == true) {
			RequestDispatcher rd = request.getRequestDispatcher("/jsp/adomin/taskDeleteDone.jsp");
			rd.forward(request, response);
		} else {
			TaskDAO taskDAO =new TaskDAO();
			List<TaskDTO> taskList =taskDAO.taskFind();
			request.setAttribute("taskList", taskList);
			request.setAttribute("deleteError", "タスク情報の削除に失敗しました");
			RequestDispatcher rd = request.getRequestDispatcher("/jsp/adomin/taskDelete.jsp");
			rd.forward(request, response);
		}
	}

}
