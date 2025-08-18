<%@page import="java.sql.PreparedStatement"%>
<%@page import="java.sql.ResultSet"%>
<%@page import="java.sql.Statement"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@page import="java.sql.DriverManager"%>
<%@page import="java.sql.Connection"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>회원 정보 조회</title>
</head>
<body>
<h2>회원 정보 조회</h2>
	<%
		request.setCharacterEncoding("utf-8");
	
		String mid = request.getParameter("sid");
		
		//DB에 삽입할 데이터 준비완료
		
		//DB connection 준비
		String driverName = "com.mysql.jdbc.Driver"; //MySQL JDBC 드라이버 이름 넣어주기, 고정값
		String url = "jdbc:mysql://localhost:3306/jspdb"; //MySQL이 설치된 서버의 주소(ip)와 연결할 DB(스키마) 이름
		//jdbc:mysql://172.30.1.55:3306 ->상대방꺼 들어갈때는 ip주소 입력
		String username = "root";
		String password = "12345";
		
		//SQL문 만들기
		//String sql = "SELECT * FROM members WHERE memberid = '"+ mid +"'";
		String sql = "SELECT * FROM members WHERE memberid = ? ";
		
		Connection conn = null; //커넥션 인터페이스로 선언후 null로 초기값 선언, new로 객체 생성 불가하기 때문
		//Statement stmt = null; //SQL문을 관리(실행)해주는 객체를 선언해주는 인터페이스 Statement
		PreparedStatement pstmt = null;
		ResultSet rs = null; //select문 실행시 DB에서 반환해주는 레코드 결과를 받아주는 자료타입 rs 선언
		
		
		
	try {	
		Class.forName(driverName); //MySQL 드라이버 클래스 불러오기
		
		conn = DriverManager.getConnection(url, username, password); //커넥션이 메모리에 생성(DB와 연결 커넥션 conn 생성)
		//stmt = conn.createStatement(); //stmt객체 생성
		pstmt = conn.prepareStatement(sql);
		
		pstmt.setString(1, mid);
		//int sqlResult = stmt.executeUpdate(sql); //SQL문을 DB에서 실행-> 성공하면 1이 반환, 실패하면 다른값 반환
		rs = pstmt.executeQuery(); //update는 결과를 눈으로 볼필요는 없지만 select는 반환값을 보기위한거라 꼭 받아줘야함
		//select문 실행 ->결과가 DB로부터 반환-> 그 결과(레코드(행))를 받아주는 ResultSet타입 객체로 받아야함
		//String sid=null;
		if(rs.next()) { //참이면 레코드가 1개이상 존재 ->아이디가 존재
			 do { 
				//rs에서 레코드를 추출하는 방법 ,next()는 다음 레코드(row)가 있으면 그쪽으로 이동하면서 true를 반환,더 이상 읽을 레코드가 없으면 false 반환 → 반복 종료
					String sid = rs.getString("memberid");
					String spw = rs.getString("memberpw");
					String sname = rs.getString("membername");
					String semail = rs.getString("memberemail");
					String sdate = rs.getString("memberdate");
					
					out.println("조회된 회원 정보<br>");
					out.println(sid + "/" + spw+ "/" + sname + "/" + semail+ "/" + sdate);
				} while (rs.next()); // if (next),while(next)연달아 쓰면 전체데이터 조회시 첫번째 데이터는 next로 넘어가서 생략됨
		} else { //else면 레코드가 0개 -> 아이디가 존재하지 않음
			out.println("존재하지 않는 회원");
		}
		
		
		//if(sid == null) {
			//out.println("존재하지않는 회원입니다");
		//}
		
	} catch(Exception e) {
		out.println("DB 에러 발생");
		e.printStackTrace(); //에러내용 출력
		
	} finally { //에러 발생 여부와 상관없이 connection닫기 실행
		try {
			if(rs != null) { //rs가 제일먼저 닫혀야함, 들어가는것과 역순으로 나가는순서
				rs.close();
			}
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