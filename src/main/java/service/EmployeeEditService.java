package service;

import dao.EmployeeDAO;
import domain.Employee;
import dto.EmployeeDTO;

public class EmployeeEditService {
	public boolean employeeEditDo(Employee employee ){
		EmployeeDTO dto = new EmployeeDTO(employee.getLoginId(),employee.getPassword(),employee.getName());
		EmployeeDAO employeeDAO = new EmployeeDAO();
		int result = employeeDAO.edit(dto);
		
		if(result == 1) {
			return true;
		}else {
			return false;
		}
	}
}
