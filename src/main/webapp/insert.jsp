<%@page import="java.sql.ResultSet"%>
<%@page import="java.sql.PreparedStatement"%>
<%@page import="java.sql.Connection"%>
<%@page import="prac1.DB"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>입출고등록</title>
<style>
	section {
		background: ghostwhite;
		height: 640px;
		padding: 20px;
	}
	section h2 {
		text-align: center;
	}
	table {
		margin-left: auto;
		margin-right: auto;
	}
	.width {
		width: 450px;
	}
</style>
<script>
	function insert() {
		let p_code = document.form.p_code;
		let t_cnt = document.form.t_cnt;
		let t_date = document.form.t_date;
		let c_code = document.form.c_code;
		
		if (p_code.value.length == 0) {
			alert("제품코드가 입력되지 않았습니다!");
			p_code.focus();
			return;
		}
		if (t_cnt.value.length == 0) {
			alert("수량이 입력되지 않았습니다!");
			t_cnt.focus();
			return;
		}
		if (t_date.value.length == 0) {
			alert("거래일자가 입력되지 않았습니다!");
			t_date.focus();
			return;
		}
		if (c_code.value == 0) {
			alert("거래처를 선택하세요!");
			c_code.focus();
			return;
		}
		
		alert("입출고등록이 정상적으로 등록되었습니다.");
		document.form.submit();
	}
</script>
</head>
<body>
<%@ include file="header.jsp" %>
<%
	request.setCharacterEncoding("utf-8");
	Connection conn = null;
	PreparedStatement pstmt = null;
	ResultSet rs = null;
	String t_no = "";
	
	try {
		conn = DB.getConnection();
		String sql = "SELECT MAX(t_no)+1 AS t_no FROM tbl_inout_01";
		pstmt = conn.prepareStatement(sql);
		rs = pstmt.executeQuery();
		rs.next();
		
		t_no = String.valueOf(rs.getInt("t_no"));
	} catch(Exception e) {
		e.printStackTrace();
	}
	
	if (request.getMethod().equals("POST")) {
		try {
			conn = DB.getConnection();
			String sql = "INSERT INTO tbl_inout_01 VALUES (?,?,?,?,?,?)";
			pstmt = conn.prepareStatement(sql);
			
			pstmt.setString(1, request.getParameter("t_no"));
			pstmt.setString(2, request.getParameter("p_code"));
			pstmt.setString(3, request.getParameter("t_type"));
			pstmt.setInt(4, Integer.parseInt(request.getParameter("t_cnt")));
			pstmt.setString(5, request.getParameter("t_date"));
			pstmt.setString(6, request.getParameter("c_code"));
			
			pstmt.executeUpdate();
			response.sendRedirect("index.jsp");
			return;
		} catch(Exception e) {
			e.printStackTrace();
		}
	}
%>
<section>
<h2>입출고등록</h2>
<form method="post" name="form" action="insert.jsp">
<table border="1">
	<tr>
		<th>입출고번호</th>
		<td class="width"><input type="text" name="t_no" value="<%= t_no %>" readonly>예)2020006</td>
	</tr>
	<tr>
		<th>제품코드</th>
		<td><input type="text" name="p_code"></td>
	</tr>
	<tr>
		<th>입출고구분</th>
		<td>
			<input type="radio" name="t_type" value="I" checked>입고
			<input type="radio" name="t_type" value="O">출고
		</td>
	</tr>
	<tr>
		<th>수량</th>
		<td><input type="text" name="t_cnt"></td>
	</tr>
	<tr>
		<th>거래일자</th>
		<td><input type="text" name="t_date"></td>
	</tr>
	<tr>
		<th>거래처</th>
		<td>
			<select name="c_code">
				<option value="0">거래처명</option>
				<option value="10">서울공장</option>
				<option value="20">울산공장</option>
				<option value="30">부산상사</option>
				<option value="40">광주상사</option>
				<option value="50">대전상사</option>
			</select>
		</td>
	</tr>
	<tr>
		<th colspan="2">
			<input type="button" value="입출고등록" onclick="insert()">
			<input type="reset" value="다시쓰기">
		</th>
	</tr>
</table>
</form>
</section>
<%@ include file="footer.jsp" %>
</body>
</html>