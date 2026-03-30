package service;

import dao.EmployeeDAO;
import domain.Employee;
import dto.EmployeeDTO;

public class EmployeeLoginService {
	public Employee loginCheck(String loginId, String password) {

		EmployeeDAO employeeDAO = new EmployeeDAO();
		
		//Controllerから受け取った値をDAOのメソッドに渡す

		EmployeeDTO employeeDTO = employeeDAO.selectByLoginId(loginId);

		//条件（employeeDTOがNullでない、かつPasswordが一致している）を満たした場合はDomainに値を渡す。
		if (employeeDTO != null && employeeDTO.getPassword().equals(password)) {
			Employee employee = new Employee(employeeDTO.getLoginId(), employeeDTO.getPassword(),
					employeeDTO.getName(),employeeDTO.getAuthority());
			//主キーの値をDomainに渡している
			employee.setEmployeeId(employeeDTO.getEmployeeId());
			
			return employee;
		}
		return null;
	}
}
