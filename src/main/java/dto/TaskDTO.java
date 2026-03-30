package dto;

public class TaskDTO {
	private int taskId;
	private int projectId;
	private int employeeId;
	private String taskDetail;
	private String taskLimit;
	private String taskImportance;
	private String taskProgress;
	private String comment;
	private int editor;

	public TaskDTO() {
	}

	public TaskDTO(int projectId, int employeeId, String taskDetail, String taskLimit, String taskImportance) {
		this.projectId = projectId;
		this.employeeId = employeeId;
		this.taskDetail = taskDetail;
		this.taskLimit = taskLimit;
		this.taskImportance = taskImportance;

	}

	public TaskDTO(int taskId, String taskLimit, String taskProgress, String comment, int editor) {
		this.taskLimit = taskLimit;
		this.taskProgress = taskProgress;
		this.comment = comment;
		this.editor = editor;
		this.taskId = taskId;
	}

	public TaskDTO(int taskId) {
		this.taskId = taskId;
	}

	public int getTaskId() {
		return taskId;
	}

	public void setTaskId(int taskId) {
		this.taskId = taskId;
	}

	public int getProjectId() {
		return projectId;
	}

	public void setProjectId(int projectId) {
		this.projectId = projectId;
	}

	public int getEmployeeId() {
		return employeeId;
	}

	public void setEmployeeId(int employeeId) {
		this.employeeId = employeeId;
	}

	public String getTaskDetail() {
		return taskDetail;
	}

	public void setTaskDetail(String taskDetail) {
		this.taskDetail = taskDetail;
	}

	public String getTaskLimit() {
		return taskLimit;
	}

	public void setTaskLimit(String taskLimit) {
		this.taskLimit = taskLimit;
	}

	public String getTaskImportance() {
		return taskImportance;
	}

	public void setTaskImportance(String taskImportance) {
		this.taskImportance = taskImportance;
	}

	public String getTaskProgress() {
		return taskProgress;
	}

	public void setTaskProgress(String taskProgress) {
		this.taskProgress = taskProgress;
	}

	public String getComment() {
		return comment;
	}

	public void setComment(String comment) {
		this.comment = comment;
	}

	public int getEditor() {
		return editor;
	}

	public void setEditor(int editor) {
		this.editor = editor;
	}

}