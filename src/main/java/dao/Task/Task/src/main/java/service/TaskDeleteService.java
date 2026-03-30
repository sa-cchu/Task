package service;

import dao.TaskDAO;
import domain.Task;
import dto.TaskDTO;

public class TaskDeleteService {
	public boolean taskDeleteDo(Task task) {
		TaskDAO  taskDAO =new TaskDAO();
		TaskDTO dto = new TaskDTO(task.getTaskId());
		
		int result = taskDAO.taskDelete(dto);
		
		if(result == 1) {
			return true;
		}else {
			return false;
		}
	}
}
