package dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

import dto.EmployeeDTO;

public class EmployeeDAO extends BaseDAO {

	/*----------------------------------------------------
		ログイン機能
		-----------------------------------------------------*/

	//login_idで検索してその中に入っているデータを取り出すメソッド
	public EmployeeDTO selectByLoginId(String loginId) {
		EmployeeDTO dto = null;

		//BaseDAOのメソッドを使ってデータべースに接続
		Connection conn = getConnection();

		//引数で受け取ったLoginIdで検索
		try {
			PreparedStatement ps = conn.prepareStatement("SELECT * FROM employees WHERE login_id = ?;");
			ps.setString(1, loginId);
			ResultSet rs = ps.executeQuery();

			//検索にヒットしたデータがあればＤＴＯにデータを格納
			if (rs.next()) {
				dto = new EmployeeDTO();
				dto.setEmployeeId(rs.getInt(1));
				dto.setLoginId(rs.getString(2));
				dto.setPassword(rs.getString(3));
				dto.setName(rs.getString(4));
				dto.setAuthority(rs.getString(5));
				dto.setCreatedAt(rs.getTimestamp(6));
				dto.setUpdateAt(rs.getTimestamp(7));
			}

		} catch (SQLException e) {
			e.printStackTrace();
		}
		return dto;
	}

	/*-----------------------------------------------
	 新規登録機能
	 -------------------------------------------------*/
	public int insert(EmployeeDTO dto) {
		int result = 0;
		Connection conn = getConnection();
		TransactionManager tm = new TransactionManager(conn);

		try {
			PreparedStatement ps = conn
					.prepareStatement("INSERT INTO employees(login_id, password, name) VALUES(?, ?, ?);");
			ps.setString(1, dto.getLoginId());
			ps.setString(2, dto.getPassword());
			ps.setString(3, dto.getName());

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
	 登録内容変更機能
	 -------------------------------------------------*/
	public int edit(EmployeeDTO dto) {
		int result = 0;
		Connection conn = getConnection();
		TransactionManager tm = new TransactionManager(conn);

		try {
			PreparedStatement ps = conn
					.prepareStatement("UPDATE employees SET password = ? , name = ? WHERE login_id =?;");
			ps.setString(1, dto.getPassword());
			ps.setString(2, dto.getName());
			ps.setString(3, dto.getLoginId());
			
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
	 メンバー削除機能
	 -------------------------------------------------*/
	public int delete(EmployeeDTO dto) {
		int result = 0;
		Connection conn = getConnection();
		TransactionManager tm = new TransactionManager(conn);

		try {
			PreparedStatement ps = conn.prepareStatement("DELETE FROM employees WHERE login_id = ?;");
			ps.setString(1, dto.getLoginId());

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
	 メンバー表示機能
	 -------------------------------------------------*/
	public List<EmployeeDTO> employeeFind(){
		Connection conn = getConnection();
		TransactionManager tm = new TransactionManager(conn);
		List<EmployeeDTO> employeeList = new ArrayList<>() ;
		
		try {
			PreparedStatement ps = conn.prepareStatement("SELECT * FROM employees ORDER BY employee_id;");
			ResultSet rs =ps.executeQuery();
			
			while(rs.next()) {
				EmployeeDTO dto = new EmployeeDTO();
				dto.setEmployeeId(rs.getInt("employee_id"));
				dto.setLoginId(rs.getString("login_id"));
				dto.setPassword(rs.getString("password"));
				dto.setName(rs.getString("name"));
				dto.setAuthority(rs.getString("authority"));
				dto.setCreatedAt(rs.getTimestamp("created_at"));
				dto.setUpdateAt(rs.getTimestamp("updated_at"));
				employeeList.add(dto);
 			}
			
		}catch (SQLException e) {
			e.printStackTrace();
		}
		tm.close();
		return employeeList;
	}
	
	
}
