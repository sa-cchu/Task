package controller.user;

import java.io.IOException;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import domain.Task;
import service.TaskEditService;
import validation.Validation;

@WebServlet("/userTaskEdit")
public class UserTaskEditController extends HttpServlet {
	private static final long serialVersionUID = 1L;

	protected void doGet(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {
		request.setCharacterEncoding("UTF-8");
		String taskIdStr = request.getParameter("taskId"); 
		int taskId = Integer.parseInt(taskIdStr);
		request.setAttribute("taskId", taskId);
		RequestDispatcher rd = request.getRequestDispatcher("/jsp/user/userTaskEdit.jsp");
		rd.forward(request, response);

	}

	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {
		request.setCharacterEncoding("UTF-8");

		String taskId = request.getParameter("taskId");
		String y = request.getParameter("limitYear");
		String m = request.getParameter("limitMonth");
		String d = request.getParameter("limitDay");
		String taskLimit;
		String taskProgress = request.getParameter("taskProgress");
		String comment = request.getParameter("comment");
		String editor = request.getParameter("editor");

		Validation validation = new Validation();
		validation.isBlank("タスクID", taskId);
		validation.isNum("タスクID", taskId);
		validation.dateCheck(y, m, d);

		if (validation.hasErrorMsg()) {
			request.setAttribute("errorMsg", validation.getErrorMsgList());
			RequestDispatcher rd = request.getRequestDispatcher("/jsp/user/userTaskEdit.jsp");
			rd.forward(request, response);
			return;
		}
		if (y == null || y.isEmpty() || m == null || m.isEmpty() || d == null || d.isEmpty()) {
			taskLimit = null;
		} else {
			taskLimit = y + "-" + m + "-" + d;
		}

		int taskIdInt = Integer.parseInt(taskId);
		int editorInt = Integer.parseInt(editor);

		Task task = new Task(taskIdInt, taskLimit, taskProgress, comment, editorInt);
		TaskEditService editService = new TaskEditService();
		boolean result = editService.taskEditDo(task);

		if (result == true) {
			RequestDispatcher rd = request.getRequestDispatcher("/jsp/user/userTaskEditDone.jsp");
			rd.forward(request, response);
		} else {
			request.setAttribute("editError", "情報の更新に失敗しました");
			RequestDispatcher rd = request.getRequestDispatcher("/jsp/user/userTaskEdit.jsp");
			rd.forward(request, response);
		}
	}

}
