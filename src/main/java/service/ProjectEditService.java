package service;

import dao.ProjectDAO;
import domain.Project;
import dto.ProjectDTO;

public class ProjectEditService {
	public boolean projectEditDo(Project project) {
		ProjectDTO dto = new ProjectDTO(project.getProjectId(), project.getProjectLimit(),
				project.getProjectProgress());
		ProjectDAO projectDAO = new ProjectDAO();
		int result = 0;

		if (project.getProjectLimit() == null || project.getProjectLimit().isEmpty()) {
			result = projectDAO.projectEditProgress(dto);
			if (result == 1) {
				return true;
			} else {
				return false;
			}
		} else {
			result = projectDAO.projectEdit(dto);
			if (result == 1) {
				return true;
			} else {
				return false;
			}
		}
	}
}
