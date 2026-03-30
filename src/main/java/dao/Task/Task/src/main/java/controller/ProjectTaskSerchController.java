package controller;

import java.io.IOException;
import java.util.List;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import dao.ProjectDAO;
import dto.ProjectDTO;
import dto.TaskDTO;
import service.ProjectTaskSearchService;
import validation.Validation;

@WebServlet("/projectTaskSearch")
public class ProjectTaskSerchController extends HttpServlet {
	private static final long serialVersionUID = 1L;

	protected void doGet(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {
		ProjectDAO projectDAO = new ProjectDAO();
		List<ProjectDTO> projectList = projectDAO.projectFind();
		request.setAttribute("projectList", projectList);

		RequestDispatcher rd = request.getRequestDispatcher("/jsp/adomin/projectTaskSearch.jsp");
		rd.forward(request, response);
	}

	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {
		request.setCharacterEncoding("UTF-8");
		String projectIdStr = request.getParameter("projectId");

		Validation validation = new Validation();
		validation.isBlank("プロジェクトID", projectIdStr);
		validation.isNum("プロジェクトID", projectIdStr);

		if (validation.hasErrorMsg()) {
			ProjectDAO projectDAO = new ProjectDAO();
			List<ProjectDTO> projectList = projectDAO.projectFind();
			request.setAttribute("projectList", projectList);
			request.setAttribute("errorMsg", validation.getErrorMsgList());
			RequestDispatcher rd = request.getRequestDispatcher("/jsp/adomin/projectTaskSearch.jsp");
			rd.forward(request, response);
			return;
		}
		
		  // 入力値を int に変換
	    int projectId = Integer.parseInt(projectIdStr);

	    // ------------------------
	    // Service 呼び出し
	    // ------------------------
	    ProjectTaskSearchService service = new ProjectTaskSearchService();
	    List<TaskDTO> tasks = service.projectTaskSerch(projectId); 

	    ProjectDAO projectDAO = new ProjectDAO();
	    List<ProjectDTO> projectList = projectDAO.projectFind();
	    request.setAttribute("projectList", projectList);

	    if (tasks == null || tasks.isEmpty()) {
	        request.setAttribute("searchError", "該当するプロジェクトのタスクはありませんでした。");
	    } else {
	        request.setAttribute("tasks", tasks);
	    }

	    RequestDispatcher rd = request.getRequestDispatcher("/jsp/adomin/projectTaskSearch.jsp");
	    rd.forward(request, response);
	}
	

}
