package service;

import dao.TaskDAO;
import domain.Task;
import dto.TaskDTO;

public class TaskEditService {
	public boolean taskEditDo(Task task) {
		TaskDTO dto = new TaskDTO(task.getTaskId(), task.getTaskLimit(), task.getTaskProgress(),
				task.getComment(), task.getEditor());
		TaskDAO taskDAO = new TaskDAO();
		int result = 0;

		if (task.getTaskLimit() == null || task.getTaskLimit().isEmpty()) {
			result = taskDAO.taskEdit1(dto);
			if (result == 1) {
				return true;
			} else {
				return false;
			}
		} else {
			result = taskDAO.taskEdit2(dto);
			if (result == 1) {
				return true;
			} else {
				return false;
			}
		}
	}
}
