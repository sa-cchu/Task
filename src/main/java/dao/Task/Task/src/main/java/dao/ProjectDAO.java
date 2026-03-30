package dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

import dto.ProjectDTO;

public class ProjectDAO extends BaseDAO {
	/*----------------------------------------------------
	新規プロジェクトの追加
	-----------------------------------------------------*/
	public int insertProject(ProjectDTO dto) {
		int result = 0;
		Connection conn = getConnection();
		TransactionManager tm = new TransactionManager(conn);

		try {
			PreparedStatement ps = conn.prepareStatement(
					"INSERT INTO projects(project_name, client, reception_date, project_limit) VALUES(?,?,?,?);");
			ps.setString(1, dto.getProjectName());
			ps.setString(2, dto.getClient());
			ps.setString(3, dto.getReceptionDate());
			ps.setString(4, dto.getProjectLimit());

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
	プロジェクトの編集
	-----------------------------------------------------*/
	public int projectEdit(ProjectDTO dto) {
		int result = 0;
		Connection conn = getConnection();
		TransactionManager tm = new TransactionManager(conn);

		try {
			PreparedStatement ps = conn.prepareStatement(
					"UPDATE projects SET project_limit = ? , project_progress = ? WHERE project_id =? ;");
			ps.setString(1, dto.getProjectLimit());
			ps.setString(2, dto.getProjectProgress());
			ps.setInt(3, dto.getProjectId());

			result = ps.executeUpdate();
			tm.commit();
		} catch (SQLException e) {
			tm.rollback();
			e.printStackTrace();
		}
		tm.close();
		return result;
	}

	public int projectEditProgress(ProjectDTO dto) {
		int result = 0;
		Connection conn = getConnection();
		TransactionManager tm = new TransactionManager(conn);

		try {
			PreparedStatement ps = conn.prepareStatement(
					"UPDATE projects SET project_progress = ? WHERE project_id =?; ");
			ps.setString(1, dto.getProjectProgress());
			ps.setInt(2, dto.getProjectId());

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
	 プロジェクト表示機能
	 -------------------------------------------------*/
	public List<ProjectDTO> projectFind() {
		Connection conn = getConnection();
		TransactionManager tm = new TransactionManager(conn);
		List<ProjectDTO> projectList = new ArrayList<>();

		try {
			PreparedStatement ps = conn.prepareStatement("SELECT * FROM projects ORDER BY project_id");
			ResultSet rs = ps.executeQuery();

			while (rs.next()) {
				ProjectDTO dto = new ProjectDTO();
				dto.setProjectId(rs.getInt("project_id"));
				dto.setProjectName(rs.getString("project_name"));
				dto.setClient(rs.getString("client"));
				dto.setReceptionDate(rs.getString("reception_date"));
				dto.setProjectLimit(rs.getString("project_limit"));
				dto.setProjectProgress(rs.getString("project_progress"));
				projectList.add(dto);
			}
		} catch (SQLException e) {
			e.printStackTrace();
		}
		tm.close();
		return projectList;

	}
	/*-----------------------------------------------
	 プロジェクト削除機能
	 -------------------------------------------------*/
	public int procjectDelete(ProjectDTO dto) {
		int result =0;
		Connection conn = getConnection();
		TransactionManager tm = new TransactionManager(conn);
		
		try {
			PreparedStatement ps = conn.prepareStatement("DELETE FROM projects WHERE project_id = ?;");
			ps.setInt(1, dto.getProjectId());
			result = ps.executeUpdate();
			tm.commit();
			
			} catch (SQLException e) {
			tm.rollback();
			e.printStackTrace();
			}
		tm.close();
		return result;
	}
	
}