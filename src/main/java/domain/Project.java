package domain;

public class Project {
	private int projectId;
	private String projectName;
	private String client;
	private String receptionDate;
	private String projectLimit;
	private String projectProgress;
	
	public Project() {}
	
	public Project(String projectName, String client, String receptionDate, String projectLimit) {
		this.projectName = projectName;
		this.client = client;
		this.receptionDate = receptionDate;
		this.projectLimit =projectLimit;
	}
	
	public Project(int projectId, String projectLimit, String projectProgress) {
		this.projectId =projectId;
		this.projectLimit =projectLimit;
		this.projectProgress =projectProgress;
	}
	
	public Project(int projectId) {
		this.projectId = projectId;
	}

	public int getProjectId() {
		return projectId;
	}

	public void setProjectId(int projectId) {
		this.projectId = projectId;
	}

	public String getProjectName() {
		return projectName;
	}

	public void setProjectName(String projectName) {
		this.projectName = projectName;
	}

	public String getClient() {
		return client;
	}

	public void setClient(String client) {
		this.client = client;
	}

	public String getReceptionDate() {
		return receptionDate;
	}

	public void setReceptionDate(String receptionDate) {
		this.receptionDate = receptionDate;
	}

	public String getProjectLimit() {
		return projectLimit;
	}

	public void setProjectLimit(String projectLimit) {
		this.projectLimit = projectLimit;
	}

	public String getProjectProgress() {
		return projectProgress;
	}

	public void setProjectProgress(String projectProgress) {
		this.projectProgress = projectProgress;
	}
	

}
