package controller;

import java.io.IOException;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import domain.Project;
import validation.Validation;

@WebServlet("/projectAdd")
public class ProjectAddController extends HttpServlet {
	private static final long serialVersionUID = 1L;

	protected void doGet(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {
		RequestDispatcher rd = request.getRequestDispatcher("/jsp/adomin/projectAdd.jsp");
		rd.forward(request, response);
	}

	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {

		request.setCharacterEncoding("UTF-8");

		String projectName = request.getParameter("projectName");
		String client = request.getParameter("client");
		String y = request.getParameter("receptionYear");
		String m = request.getParameter("receptionMonth");
		String d = request.getParameter("receptionDay");
		String receptionDate = y + "-" + m + "-" + d;
		String ly = request.getParameter("limitYear");
		String lm = request.getParameter("limitMonth");
		String ld = request.getParameter("limitDay");
		String projectLimit = ly + "-" + lm + "-" + ld;

		Validation validation = new Validation();
		validation.isBlank("プロジェクト名", projectName);
		validation.isBlank("依頼会社", client);

		if (validation.hasErrorMsg()) {
			request.setAttribute("errorMsg", validation.getErrorMsgList());
			RequestDispatcher rd = request.getRequestDispatcher("/jsp/adomin/projectAdd.jsp");
			rd.forward(request, response);
			return;
		}

		Project project = new Project(projectName, client, receptionDate, projectLimit);

		request.setAttribute("project", project);
		RequestDispatcher rd = request.getRequestDispatcher("/jsp/adomin/projectAddConfirm.jsp");
		rd.forward(request, response);

	}

}
