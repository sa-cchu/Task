package service;

import dao.EmployeeDAO;
import domain.Employee;
import dto.EmployeeDTO;

public class EmployeeRegisterService {
	public boolean employeeEntryConfirm(Employee employee) {

		//DBに既にユーザー（login_id)が存在しているかチェック
		EmployeeDAO employeeDAO = new EmployeeDAO();
		EmployeeDTO employeeDTO = employeeDAO.selectByLoginId(employee.getLoginId());

		//ユーザーが存在しない場合は登録内容確認画面へ
		if (employeeDTO == null) {
			return true;
		} else {
			return false;
		}
	}

	public boolean employeeEntryDo(Employee employee) {
		EmployeeDAO employeeDAO = new EmployeeDAO();
		EmployeeDTO dto = new EmployeeDTO(employee.getLoginId(), employee.getPassword(), employee.getName());
		int result = employeeDAO.insert(dto);
		if (result == 1) {
			return true;
		} else {
			return false;
		}
	}
}
