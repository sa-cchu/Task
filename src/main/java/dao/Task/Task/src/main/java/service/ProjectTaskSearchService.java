package service;

import java.util.List;

import dao.TaskDAO;
import dto.TaskDTO;

public class ProjectTaskSearchService {

    // projectId を受け取り List<TaskDTO> を返す
    public List<TaskDTO> projectTaskSerch(int projectId) {
        TaskDAO dao = new TaskDAO();
        return dao.projectTaskFind(projectId);
    }
}

