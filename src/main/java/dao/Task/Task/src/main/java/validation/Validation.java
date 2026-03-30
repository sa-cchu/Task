package validation;

import java.util.ArrayList;
import java.util.List;

public class Validation {
	private List<String> errorMsgList;//エラーメッセージを入れるリスト

	public Validation() {
		this.errorMsgList = new ArrayList<>();//コンストラクタ  newした時にリストを初期化
	}

	public boolean hasErrorMsg() {
		if (errorMsgList.size() > 0) {
			return true;
		} else {
			return false;
		}
	}


	//入力がされているかを確認
	public void isBlank(String textName, String text) {// trueなら、エラーメッセージをリストに追加
		if (text == null || text.isEmpty()) {
			this.errorMsgList.add(textName + "が入力されていません");
		}
	}

	//日付入力チェック
	public void dateCheck(String year, String month, String day) {
	    boolean emptyYear  = (year   == null || year.isEmpty());
	    boolean emptyMonth = (month  == null || month.isEmpty());
	    boolean emptyDay   = (day    == null || day.isEmpty());

	    boolean allEmpty   = emptyYear && emptyMonth && emptyDay;
	    boolean allFilled  = !emptyYear && !emptyMonth && !emptyDay;

	    // 「全部入力」でも「全部空」でもなければエラー
	    if (!(allEmpty || allFilled)) {
	        this.errorMsgList.add("日付は「すべて入力」するか「すべて未入力」のどちらかでなければいけません");
	    }
	}


	//入力されている文字数のチェック
	public void length(String textName, String text, int min, int max) {//trueなら、エラーメッセージをリストに追加
		if (text == null || text.length() < min || text.length() > max) {
			this.errorMsgList.add(textName + "は、" + min + "文字以上、" + max + "文字以下で入力してください");
		}
	}

	public void length(String textName, String text, int min) {//trueなら、エラーメッセージをリストに追加
		if (text == null || text.length() < min) {
			this.errorMsgList.add(textName + "は、" + min + "文字以上で入力してください");
		}
	}

	public void isAlphanumeric(String textName, String text) {
		if (text == null || !text.matches("^[A-Za-z0-9]+$")) {
			this.errorMsgList.add(textName + "は英数字のみで入力してください");
		}
	}

	public void isNum(String textName, String text) {
		if (text == null || !text.matches("^[0-9]+$")) {
			this.errorMsgList.add(textName + "は半角数字のみで入力してください");
		}
	}
	public void addErrorMsg(String msg) {//エラーメッセージをリストに追加
		errorMsgList.add(msg);
	}

	public List<String> getErrorMsgList() {//保持しているエラーメッセージを返してくれる
		return errorMsgList;
	}

	/*
	     プロジェクトの入力チェック
											*/

}
