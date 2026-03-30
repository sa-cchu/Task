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
import service.ProjectEditService;
import validation.Validation;

@WebServlet("/projectEdit")
public class ProjectEditController extends HttpServlet {
	private static final long serialVersionUID = 1L;

	protected void doGet(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {
		ProjectDAO projectDAO = new ProjectDAO();
		List<ProjectDTO> projectList = projectDAO.projectFind();
		request.setAttribute("projectList", projectList);

		RequestDispatcher rd = request.getRequestDispatcher("/jsp/adomin/projectEdit.jsp");
		rd.forward(request, response);
	}

	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {
		request.setCharacterEncoding("UTF-8");

		String editProjectId = request.getParameter("editProjectId");
		String y = request.getParameter("limitYear");
		String m = request.getParameter("limitMonth");
		String d = request.getParameter("limitDay");
		String editProjectProgress = request.getParameter("editProjectProgress");
		String editProjectLimit;

		Validation validation = new Validation();
		validation.isBlank("プロジェクトID", editProjectId);
		validation.isBlank("進捗", editProjectProgress);
		validation.dateCheck(y, m, d);
		validation.isNum("プロジェクトID", editProjectId);

		if (validation.hasErrorMsg()) {
			request.setAttribute("errorMsg", validation.getErrorMsgList());
			ProjectDAO projectDAO = new ProjectDAO();
			List<ProjectDTO> projectList = projectDAO.projectFind();
			request.setAttribute("projectList", projectList);

			RequestDispatcher rd = request.getRequestDispatcher("/jsp/adomin/projectEdit.jsp");
			rd.forward(request, response);
			return;
		}
		
		if(y==null||y.isEmpty()||m==null||m.isEmpty()||d ==null ||d.isEmpty()) {
			editProjectLimit = null;
		}else {
			editProjectLimit = y + "-" + m + "-" + d;
		}
		
		int editProjectIdInt = Integer.parseInt(editProjectId);
		Project project = new Project(editProjectIdInt, editProjectLimit, editProjectProgress);
		ProjectEditService editService = new ProjectEditService();
		boolean result = editService.projectEditDo(project);

		if (result == true) {
			RequestDispatcher rd = request.getRequestDispatcher("/jsp/adomin/projectEditDone.jsp");
			rd.forward(request, response);

		} else {
			ProjectDAO projectDAO = new ProjectDAO();
			List<ProjectDTO> projectList = projectDAO.projectFind();
			request.setAttribute("projectList", projectList);
			request.setAttribute("editError", "情報の更新に失敗しました");
			RequestDispatcher rd = request.getRequestDispatcher("/jsp/adomin/projectEdit.jsp");
			rd.forward(request, response);
		}
	}
}
