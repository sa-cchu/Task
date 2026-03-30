package service;

import java.util.List;

import dao.TaskDAO;
import dto.TaskDTO;

public class UserTaskSearchService{
	public List<TaskDTO>userTaskSearch(int employeeId){
		TaskDAO dao =new TaskDAO();
		return dao.userTaskFind(employeeId);
	}
}
