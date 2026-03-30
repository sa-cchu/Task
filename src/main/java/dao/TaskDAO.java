package dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

import dto.TaskDTO;

public class TaskDAO extends BaseDAO {
	/*----------------------------------------------------
	新規タスクの追加
	-----------------------------------------------------*/
	public int taskAdd(TaskDTO dto) {
		int result = 0;
		Connection conn = getConnection();
		TransactionManager tm = new TransactionManager(conn);

		try {
			PreparedStatement ps = conn.prepareStatement(
					"INSERT INTO tasks (project_id, employee_id,task_detail, task_limit,task_importance)VALUES(?,?,?,?,?);");
			ps.setInt(1, dto.getProjectId());
			ps.setInt(2, dto.getEmployeeId());
			ps.setString(3, dto.getTaskDetail());
			ps.setString(4, dto.getTaskLimit());
			ps.setString(5, dto.getTaskImportance());

			result = ps.executeUpdate();
			tm.commit();

		} catch (SQLException e) {
			tm.rollback();
			e.printStackTrace();
		}
		tm.close();
		return result;
	}

	/*----------------------------------------------------
	タスクの編集
	-----------------------------------------------------*/
	public int taskEdit1(TaskDTO dto) {
		int result = 0;
		Connection conn = getConnection();
		TransactionManager tm = new TransactionManager(conn);

		try {
			PreparedStatement ps = conn.prepareStatement(
					"UPDATE tasks SET task_progress =?, comment = ?, editor =? WHERE task_id = ? ");
			ps.setString(1, dto.getTaskProgress());
			ps.setString(2, dto.getComment());
			ps.setInt(3, dto.getEditor());
			ps.setInt(4, dto.getTaskId());

			result = ps.executeUpdate();
			tm.commit();

		} catch (SQLException e) {
			tm.rollback();
			e.printStackTrace();
		}
		tm.close();
		return result;
	}

	public int taskEdit2(TaskDTO dto) {
		int result = 0;
		Connection conn = getConnection();
		TransactionManager tm = new TransactionManager(conn);

		try {
			PreparedStatement ps = conn.prepareStatement(
					"UPDATE tasks SET task_limit = ?, task_progress =?, comment = ?, editor =? WHERE task_id = ?");
			ps.setString(1, dto.getTaskLimit());
			ps.setString(2, dto.getTaskProgress());
			ps.setString(3, dto.getComment());
			ps.setInt(4, dto.getEditor());
			ps.setInt(5, dto.getTaskId());

			result = ps.executeUpdate();
			tm.commit();
			
		} catch (SQLException e) {
			tm.rollback();
			e.printStackTrace();
		}
		tm.close();
		return result;
	}

	/*-----------------------------------------------
	 プロジェクト削除機能
	 -------------------------------------------------*/
	public int taskDelete(TaskDTO dto) {
		int result = 0;
		Connection conn = getConnection();
		TransactionManager tm = new TransactionManager(conn);

		try {
			PreparedStatement ps = conn.prepareStatement("DELETE FROM tasks WHERE task_id = ?;");
			ps.setInt(1, dto.getTaskId());
			result = ps.executeUpdate();
			tm.commit();

		} catch (SQLException e) {
			tm.rollback();
			e.printStackTrace();
		}
		tm.close();
		return result;
	}

	/*-----------------------------------------------
	 プロジェクトタスク検索機能
	 -------------------------------------------------*/
	public List<TaskDTO> projectTaskFind(int projectId) {
		Connection conn = getConnection();
		TransactionManager tm = new TransactionManager(conn);
		List<TaskDTO> projectTaskList = new ArrayList<>();

		try {
			PreparedStatement ps = conn
					.prepareStatement("SELECT * FROM tasks WHERE project_id = ? ORDER BY task_limit;");
			ps.setInt(1, projectId);
			ResultSet rs = ps.executeQuery();

			while (rs.next()) {
				TaskDTO dto = new TaskDTO();
				dto.setTaskId(rs.getInt("task_id"));
				dto.setProjectId(rs.getInt("project_id"));
				dto.setEmployeeId(rs.getInt("employee_id"));
				dto.setTaskDetail(rs.getString("task_detail"));
				dto.setTaskLimit(rs.getString("task_limit"));
				dto.setTaskImportance(rs.getString("task_importance"));
				dto.setTaskProgress(rs.getString("task_progress"));
				dto.setComment(rs.getString("comment"));
				dto.setEditor(rs.getInt("editor"));
				projectTaskList.add(dto);

			}
		} catch (SQLException e) {
			tm.rollback();
			e.printStackTrace();
		}
		tm.close();
		return projectTaskList;
	}

	public List<TaskDTO> userTaskFind(int employeeId) {
		Connection conn = getConnection();
		TransactionManager tm = new TransactionManager(conn);
		List<TaskDTO> userTaskList = new ArrayList<>();

		try {
			PreparedStatement ps = conn
					.prepareStatement("SELECT * FROM tasks WHERE employee_id = ? ORDER BY project_id;");
			ps.setInt(1, employeeId);
			ResultSet rs = ps.executeQuery();

			while (rs.next()) {
				TaskDTO dto = new TaskDTO();
				dto.setTaskId(rs.getInt("task_id"));
				dto.setProjectId(rs.getInt("project_id"));
				dto.setEmployeeId(rs.getInt("employee_id"));
				dto.setTaskDetail(rs.getString("task_detail"));
				dto.setTaskLimit(rs.getString("task_limit"));
				dto.setTaskImportance(rs.getString("task_importance"));
				dto.setTaskProgress(rs.getString("task_progress"));
				dto.setComment(rs.getString("comment"));
				dto.setEditor(rs.getInt("editor"));
				userTaskList.add(dto);

			}
		} catch (SQLException e) {
			tm.rollback();
			e.printStackTrace();
		}
		tm.close();
		return userTaskList;
	}

	/*-----------------------------------------------
	 ユーザータスク表示機能
	 -------------------------------------------------*/
	public ArrayList<TaskDTO> myTaskFind(int employeeId) {
		Connection conn = getConnection();
		TransactionManager tm = new TransactionManager(conn);
		ArrayList<TaskDTO> myTaskList = new ArrayList<>();

		try {
			PreparedStatement ps = conn
					.prepareStatement("SELECT * FROM tasks WHERE employee_id = ? ORDER BY project_id;");
			ps.setInt(1, employeeId);
			ResultSet rs = ps.executeQuery();

			while (rs.next()) {
				TaskDTO dto = new TaskDTO();
				dto.setTaskId(rs.getInt("task_id"));
				dto.setProjectId(rs.getInt("project_id"));
				dto.setEmployeeId(rs.getInt("employee_id"));
				dto.setTaskDetail(rs.getString("task_detail"));
				dto.setTaskLimit(rs.getString("task_limit"));
				dto.setTaskImportance(rs.getString("task_importance"));
				dto.setTaskProgress(rs.getString("task_progress"));
				dto.setComment(rs.getString("comment"));
				dto.setEditor(rs.getInt("editor"));
				myTaskList.add(dto);

			}
		} catch (SQLException e) {
			tm.rollback();
			e.printStackTrace();
		}
		tm.close();
		return myTaskList;
	}

	/*-----------------------------------------------
	 タスク表示機能
	 -------------------------------------------------*/
	public List<TaskDTO> taskFind() {
		Connection conn = getConnection();
		TransactionManager tm = new TransactionManager(conn);
		List<TaskDTO> taskList = new ArrayList<>();

		try {
			PreparedStatement ps = conn.prepareStatement("SELECT * FROM tasks ORDER BY project_id");
			ResultSet rs = ps.executeQuery();

			while (rs.next()) {
				TaskDTO dto = new TaskDTO();
				dto.setTaskId(rs.getInt("task_id"));
				dto.setProjectId(rs.getInt("project_id"));
				dto.setEmployeeId(rs.getInt("employee_id"));
				dto.setTaskDetail(rs.getString("task_detail"));
				dto.setTaskLimit(rs.getString("task_limit"));
				dto.setTaskImportance(rs.getString("task_importance"));
				dto.setComment(rs.getString("comment"));
				dto.setEditor(rs.getInt("editor"));
				dto.setTaskProgress(rs.getString("task_progress"));
				taskList.add(dto);
			}

		} catch (SQLException e) {
			e.printStackTrace();
		}
		tm.close();
		return taskList;

	}
}
