package dto;

import java.sql.Timestamp;

//employeesテーブルから受けとった値を取得し保持する
public class EmployeeDTO {

	private int employeeId;
	private String loginId;
	private String password;
	private String name;
	private String authority;
	private Timestamp createdAt;
	private Timestamp updateAt;

	//引数なしのコンストラクタ
	public EmployeeDTO() {
	};

	//受け取った引数を受け取って代入
	public EmployeeDTO(String loginId, String password, String name, String authority) {
		this.loginId = loginId;
		this.password = password;
		this.name = name;
		this.authority = authority;
	}

	public EmployeeDTO(String loginId, String password, String name) {
		this.loginId = loginId;
		this.password = password;
		this.name = name;
	}

	//各privateな変数のgetter/setterを設定
	public int getEmployeeId() {
		return employeeId;
	}

	public void setEmployeeId(int employeeId) {
		this.employeeId = employeeId;
	}

	public String getLoginId() {
		return loginId;
	}

	public void setLoginId(String loginId) {
		this.loginId = loginId;
	}

	public String getPassword() {
		return password;
	}

	public void setPassword(String password) {
		this.password = password;
	}

	public String getName() {
		return name;
	}

	public void setName(String name) {
		this.name = name;
	}

	public String getAuthority() {
		return authority;
	}

	public void setAuthority(String authority) {
		this.authority = authority;
	}

	public Timestamp getCreatedAt() {
		return createdAt;
	}

	public void setCreatedAt(Timestamp createdAt) {
		this.createdAt = createdAt;
	}

	public Timestamp getUpdateAt() {
		return updateAt;
	}

	public void setUpdateAt(Timestamp updateAt) {
		this.updateAt = updateAt;
	}

}
