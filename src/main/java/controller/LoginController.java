package controller;

import java.io.IOException;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import domain.Employee;
import service.EmployeeLoginService;

@WebServlet("/login")
public class LoginController extends HttpServlet {
	private static final long serialVersionUID = 1L;

	protected void doGet(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {
		RequestDispatcher rd = request.getRequestDispatcher("/jsp/login.jsp");
		rd.forward(request, response);
	}

	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {
		request.setCharacterEncoding("UTF-8");
		
		String loginId = request.getParameter("loginId");
		String password = request.getParameter("password");

		EmployeeLoginService loginService = new EmployeeLoginService();//Serviceをインスタンス化
		Employee employee = loginService.loginCheck(loginId, password);//DomainにLoginServiceメソッド入れる

		if (employee != null) {
			HttpSession session = request.getSession();
			session.setAttribute("employee", employee);
			session.setAttribute("employeeId", employee.getEmployeeId());
			//管理者かで分岐
			if (employee.getAuthority().equals("adomin")) {
				RequestDispatcher rd = request.getRequestDispatcher("/jsp/adomin/home.jsp");
				rd.forward(request, response);
			} else {
				RequestDispatcher rd = request.getRequestDispatcher("/jsp/user/userhome.jsp");
				rd.forward(request, response);
			}
		} else {
			request.setAttribute("loginError", "ログインIDまたはパスワードが間違っています");
			RequestDispatcher rd = request.getRequestDispatcher("/jsp/login.jsp");
			rd.forward(request, response);
		}

	}
}
