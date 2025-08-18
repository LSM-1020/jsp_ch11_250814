<%@page import="java.sql.PreparedStatement"%>
<%@page import="java.sql.Statement"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@page import="java.sql.DriverManager"%>
<%@page import="java.sql.Connection"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>게시판 글</title>
</head>
<body>
	<%
		request.setCharacterEncoding("utf-8");
	
		String btitle = request.getParameter("btitle");
		String bcontent = request.getParameter("bcontent");
		String memberid = request.getParameter("memberid");
		//DB에 삽입할 데이터 준비완료
		
		//DB connection 준비
		String driverName = "com.mysql.jdbc.Driver"; //MySQL JDBC 드라이버 이름 넣어주기, 고정값
		String url = "jdbc:mysql://localhost:3306/jspdb"; //MySQL이 설치된 서버의 주소(ip)와 연결할 DB(스키마) 이름
		//jdbc:mysql://172.30.1.55:3306 ->상대방꺼 들어갈때는 ip주소 입력
		String username = "root";
		String password = "12345";
		
		//SQL문 만들기
		//String sql = "INSERT INTO board (btitle, bcontent, memberid) VALUES('"+btitle+"','"+bcontent+"','"+memberid+"')";
		String sql = "INSERT INTO board (btitle, bcontent, memberid) VALUES(?,?,?)";
		Connection conn = null; //커넥션 인터페이스로 선언후 null로 초기값 선언, new로 객체 생성 불가하기 때문
		//Statement stmt = null; //SQL문을 관리(실행)해주는 객체를 선언해주는 인터페이스 Statement
		PreparedStatement pstmt = null;
	try {	
		Class.forName(driverName); //MySQL 드라이버 클래스 불러오기
		
		conn = DriverManager.getConnection(url, username, password); //커넥션이 메모리에 생성(DB와 연결 커넥션 conn 생성)
		//stmt = conn.createStatement(); //stmt객체 생성
		pstmt = conn.prepareStatement(sql);
		pstmt.setString(1, btitle);
		pstmt.setString(2, bcontent);
		pstmt.setString(3, memberid);
		
		int sqlResult = pstmt.executeUpdate(); //SQL문을 DB에서 실행-> 성공하면 1이 반환, 실패하면 다른값 반환
		System.out.println("result:"+sqlResult);
		
	} catch(Exception e) {
		out.println("DB 에러 발생");
		e.printStackTrace(); //에러내용 출력
		
	} finally { //에러 발생 여부와 상관없이 connection닫기 실행
		try {
			if(pstmt != null) { //stmt가 null이 아니면 닫기, 단 conn보다 먼저 실행되어야함
				pstmt.close();
			}
			if(conn != null) { //connection이 null이 아닐때만 닫기가 되야함
				conn.close();
			}
		} catch(Exception e) {
			e.printStackTrace();
		}
	}
		
		
		
		
		
	%>
</body>
</html>