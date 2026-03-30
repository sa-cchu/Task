package service;

import dao.TaskDAO;
import domain.Task;
import dto.TaskDTO;

public class TaskAddService {

	public boolean taskEntryDo(Task task) {
		TaskDAO taskDAO = new TaskDAO();
		TaskDTO dto = new TaskDTO(task.getProjectId(), task.getEmployeeId(), task.getTaskDetail(), task.getTaskLimit(),
				task.getTaskImportance());
		int result = taskDAO.taskAdd(dto);
		if (result == 1) {
			return true;
		} else {
			return false;
		}
	}
}
