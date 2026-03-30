package service;

import dao.EmployeeDAO;
import domain.Employee;
import dto.EmployeeDTO;

public class EmployeeDeleteService {
	public boolean employeeDleteDo(Employee employee) {
		EmployeeDAO employeeDAO = new EmployeeDAO();
		EmployeeDTO dto = new EmployeeDTO(employee.getLoginId(), null, null);

		int result = employeeDAO.delete(dto);

		if (result == 1) {
			return true;
		} else {
			return false;
		}
	}
}
