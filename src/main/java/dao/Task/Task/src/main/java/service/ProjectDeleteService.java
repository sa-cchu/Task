package service;

import dao.ProjectDAO;
import domain.Project;
import dto.ProjectDTO;

public class ProjectDeleteService {
	public boolean projectDeleteDo(Project project) {
		ProjectDAO projectDAO = new ProjectDAO();
		ProjectDTO dto = new ProjectDTO(project.getProjectId());

		int result = projectDAO.procjectDelete(dto);

		if (result == 1) {
			return true;
		} else {
			return false;
		}

	}
}
