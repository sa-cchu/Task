package service;

import dao.ProjectDAO;
import domain.Project;
import dto.ProjectDTO;

public class ProjectAddService {

	public boolean projectEntryDo(Project project) {
		ProjectDAO projectDAO = new ProjectDAO();
		ProjectDTO dto = new ProjectDTO(project.getProjectName(), project.getClient(), project.getReceptionDate(),
				project.getProjectLimit());
		int result = projectDAO.insertProject(dto);
		if (result == 1) {
			return true;
		} else {
			return false;
		}
	}
}