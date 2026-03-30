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
import service.TaskEditService;
import validation.Validation;

@WebServlet("/taskEdit")
public class TaskEditController extends HttpServlet {
	private static final long serialVersionUID = 1L;

	protected void doGet(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {
		TaskDAO taskDAO =new TaskDAO();
		List<TaskDTO> taskList =taskDAO.taskFind();
		request.setAttribute("taskList", taskList);
		RequestDispatcher rd = request.getRequestDispatcher("/jsp/adomin/taskEdit.jsp");
		rd.forward(request, response);

	}

	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {
		request.setCharacterEncoding("UTF-8");

		String editTaskId = request.getParameter("editTaskId");
		String y = request.getParameter("limitYear");
		String m = request.getParameter("limitMonth");
		String d = request.getParameter("limitDay");
		String editTaskLimit;
		String editTaskProgress = request.getParameter("editTaskProgress");
		String comment = request.getParameter("comment");
		String editor = request.getParameter("editor");

		Validation validation = new Validation();
		validation.isBlank("タスクID", editTaskId);
		validation.isNum("タスクID", editTaskId);
		validation.dateCheck(y, m, d);

		if (validation.hasErrorMsg()) {
			TaskDAO taskDAO =new TaskDAO();
			List<TaskDTO> taskList =taskDAO.taskFind();
			request.setAttribute("taskList", taskList);
			request.setAttribute("errorMsg", validation.getErrorMsgList());
			RequestDispatcher rd = request.getRequestDispatcher("/jsp/adomin/taskEdit.jsp");
			rd.forward(request, response);
			return;
		}

		if (y == null || y.isEmpty() || m == null || m.isEmpty() || d == null || d.isEmpty()) {
			editTaskLimit = null;
		} else {
			editTaskLimit = y + "-" + m + "-" + d;
		}

		int editTaskIdInt = Integer.parseInt(editTaskId);
		int editorInt = Integer.parseInt(editor);

		Task task = new Task(editTaskIdInt, editTaskLimit, editTaskProgress, comment, editorInt);
		TaskEditService editService = new TaskEditService();
		boolean result = editService.taskEditDo(task);

		if (result == true) {
			RequestDispatcher rd = request.getRequestDispatcher("/jsp/adomin/taskEditDone.jsp");
			rd.forward(request, response);
		} else {
			TaskDAO taskDAO =new TaskDAO();
			List<TaskDTO> taskList =taskDAO.taskFind();
			request.setAttribute("taskList", taskList);
			request.setAttribute("editError", "情報の更新に失敗しました");
			RequestDispatcher rd = request.getRequestDispatcher("/jsp/adomin/taskEdit.jsp");
			rd.forward(request, response);
		}

	}

}
