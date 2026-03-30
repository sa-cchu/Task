package domain;

import java.text.SimpleDateFormat;
import java.util.Date;

//実際にインスタンス化され、アプリケーション内で使用されていくデータの保存
public class Employee {
	private int employeeId;
	private String loginId;
	private String password;
	private String name;
	private String authority;
	private Date createdAt;
	private String createAtStr;
	private Date updateAt;
	private String updateAtStr;

	public Employee() {
	}

	//登録時に使う
	public Employee(String loginId, String password, String name) {
		this.loginId = loginId;
		this.password = password;
		this.name = name;
	}
	//ログイン時に使う
	public Employee(String loginId, String password, String name, String authority) {
		this.loginId = loginId;
		this.password = password;
		this.name = name;
		this.authority =authority;
	}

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

	public Date getCreatedAt() {
		return createdAt;
	}

	public void setCreatedAt(Date createdAt) {
		this.createdAt = createdAt;
		this.createAtStr = new SimpleDateFormat("yyyy年MM月dd日hh時mm分").format(createdAt);
	}

	public String getCreateAtStr() {
		return createAtStr;
	}

	public Date getUpdateAt() {
		return updateAt;
	}

	public void setUpdateAt(Date updateAt) {
		this.updateAt = updateAt;
		this.updateAtStr = new SimpleDateFormat("yyyy年MM月dd日hh時mm分").format(updateAt);
	}

	public String getUpdateAtStr() {
		return updateAtStr;
	}

}
