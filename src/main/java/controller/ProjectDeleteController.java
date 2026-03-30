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
import domain.Project;
import dto.ProjectDTO;
import service.ProjectDeleteService;
import validation.Validation;

@WebServlet("/projectDelete")
public class ProjectDeleteController extends HttpServlet {
	private static final long serialVersionUID = 1L;

	protected void doGet(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {
		ProjectDAO projectDAO = new ProjectDAO();
		List<ProjectDTO> projectList = projectDAO.projectFind();
		request.setAttribute("projectList", projectList);

		RequestDispatcher rd = request.getRequestDispatcher("/jsp/adomin/projectDelete.jsp");
		rd.forward(request, response);
	}

	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {
		String deleteProjectId = request.getParameter("deleteProjectId");
		
		Validation validation =new Validation();
		validation.isBlank("プロジェクトID", deleteProjectId);
		validation.isNum("プロジェクトID", deleteProjectId);
		
		if (validation.hasErrorMsg()) {
			ProjectDAO projectDAO = new ProjectDAO();
			List<ProjectDTO> projectList = projectDAO.projectFind();
			request.setAttribute("projectList", projectList);
			request.setAttribute("errorMsg", validation.getErrorMsgList());
			RequestDispatcher rd = request.getRequestDispatcher("/jsp/adomin/projectDelete.jsp");
			rd.forward(request, response);
			return;
		}

		
		int deleteProjectIdInt = Integer.parseInt(deleteProjectId);
		Project procject = new Project(deleteProjectIdInt);
		ProjectDeleteService deleteService = new ProjectDeleteService();
		boolean result = deleteService.projectDeleteDo(procject);

		if (result == true) {
			RequestDispatcher rd = request.getRequestDispatcher("/jsp/adomin/projectDeleteDone.jsp");
			rd.forward(request, response);
		} else {
			ProjectDAO projectDAO = new ProjectDAO();
			List<ProjectDTO> projectList = projectDAO.projectFind();
			request.setAttribute("projectList", projectList);
			request.setAttribute("deleteError", "プロジェクト情報の削除に失敗しました");
			RequestDispatcher rd = request.getRequestDispatcher("/jsp/adomin/projectDelete.jsp");
			rd.forward(request, response);
		}
	}

}
