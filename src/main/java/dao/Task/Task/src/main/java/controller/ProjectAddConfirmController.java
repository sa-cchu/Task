package controller;

import java.io.IOException;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import domain.Project;
import service.ProjectAddService;
import validation.Validation;

@WebServlet("/projectAddConfirm")
public class ProjectAddConfirmController extends HttpServlet {
	private static final long serialVersionUID = 1L;

	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {
		request.setCharacterEncoding("UTF-8");

		String projectName = request.getParameter("projectName");
		String client = request.getParameter("client");
		String receptionDate = request.getParameter("receptionDate");
		String projectLimit = request.getParameter("projectLimit");

		Project project = new Project(projectName, client, receptionDate, projectLimit);
		ProjectAddService addService = new ProjectAddService();
		boolean result = addService.projectEntryDo(project);
		
		if(result == true) {
			RequestDispatcher rd = request.getRequestDispatcher("/jsp/adomin/projectAddDone.jsp");
			rd.forward(request, response);
		}else {
			Validation validation = new Validation();
			validation.addErrorMsg("プロジェクトの登録に失敗しました");
			request.setAttribute("errorMsg", validation.getErrorMsgList());
			RequestDispatcher rd = request.getRequestDispatcher("/jsp/adomin/projectAdd.jsp");
			rd.forward(request, response);
		}
	}
}
