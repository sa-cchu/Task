package dto;

//projectsテーブルから受け取ったデータを保持する
public class ProjectDTO {
	private int projectId;
	private String projectName;
	private String client;
	private String receptionDate;
	private String projectLimit;
	private String projectProgress;

	public ProjectDTO() {
	}

	//プロジェクト新規作成
	public ProjectDTO(String projectName, String client, String receptionDate, String projectLimit) {
		this.projectName = projectName;
		this.client = client;
		this.receptionDate = receptionDate;
		this.projectLimit = projectLimit;
	}

	//プロジェクト編集
	public ProjectDTO(int projectId, String projectLimit, String projectProgress) {
		this.projectId = projectId;
		this.projectLimit = projectLimit;
		this.projectProgress = projectProgress;
	}

	//プロジェクト削除
	public ProjectDTO(int projectId) {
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
