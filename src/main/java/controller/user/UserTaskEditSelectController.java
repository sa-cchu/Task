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
import dto.TaskDTO;

@WebServlet("/userTaskEditSelect")
public class UserTaskEditSelectController extends HttpServlet {
	private static final long serialVersionUID = 1L;

	protected void doGet(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {
		request.setCharacterEncoding("UTF-8");
		String employeeIdStr = request.getParameter("employeeId");
		int employeeId = Integer.parseInt(employeeIdStr);
		TaskDAO taskDAO = new TaskDAO();
		ArrayList<TaskDTO> myTaskList = taskDAO.myTaskFind(employeeId);
		request.setAttribute("myTaskList", myTaskList);

		RequestDispatcher rd = request.getRequestDispatcher("/jsp/user/userTaskEditSelect.jsp");
		rd.forward(request, response);
	}

}
