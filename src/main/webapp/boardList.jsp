<%@page import="com.LSM.board.BoardDto"%>
<%@page import="com.LSM.member.MemberDto"%>
<%@page import="java.util.ArrayList"%>
<%@page import="java.util.List"%>
<%@page import="java.sql.Date"%>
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
<title>조회 글 보기</title>
</head>
<body>
<%
		request.setCharacterEncoding("utf-8");
		//*은 where조건 없어서 삽입할 데이터 안씀
		//DB에 삽입할 데이터 준비완료
		
		//DB connection 준비
		String driverName = "com.mysql.jdbc.Driver"; //MySQL JDBC 드라이버 이름 넣어주기, 고정값
		String url = "jdbc:mysql://localhost:3306/jspdb"; //MySQL이 설치된 서버의 주소(ip)와 연결할 DB(스키마) 이름
		//jdbc:mysql://172.30.1.55:3306 ->상대방꺼 들어갈때는 ip주소 입력
		String username = "root";
		String password = "12345";
		
		//SQL문 만들기
		String sql = "SELECT * FROM board ORDER BY BNUM DESC"; //게시판은 최근글이 위로 올라와야 하기때문에 기본키 내림차순으로 설정
		
		Connection conn = null; //커넥션 인터페이스로 선언후 null로 초기값 선언, new로 객체 생성 불가하기 때문
		Statement stmt = null; //SQL문을 관리(실행)해주는 객체를 선언해주는 인터페이스 Statement
		ResultSet rs = null; //select문 실행시 DB에서 반환해주는 레코드 결과를 받아주는 자료타입 rs 선언
		List<BoardDto> boardList = new ArrayList<BoardDto>();
		//1명의 회원정보 Dto객체들이 여러개 저장될 리스트 선언 -> Dto가 저장될 memberList
		
	try {	
		Class.forName(driverName); //MySQL 드라이버 클래스 불러오기
		
		conn = DriverManager.getConnection(url, username, password); //커넥션이 메모리에 생성(DB와 연결 커넥션 conn 생성)
		stmt = conn.createStatement(); //stmt객체 생성
		//int sqlResult = stmt.executeUpdate(sql); //SQL문을 DB에서 실행-> 성공하면 1이 반환, 실패하면 다른값 반환
		rs = stmt.executeQuery(sql); //update는 결과를 눈으로 볼필요는 없지만 select는 반환값을 보기위한거라 꼭 받아줘야함
		//select문 실행 ->결과가 DB로부터 반환-> 그 결과(레코드(행))를 받아주는 ResultSet타입 객체로 받아야함
		//String sid=null;
		
		while (rs.next()) {
			BoardDto boardDto = new BoardDto();
			boardDto.setBnum(rs.getString("bnum"));
			boardDto.setBtitle(rs.getString("btitle"));
			boardDto.setBcontent(rs.getString("bcontent"));
			boardDto.setMemberid(rs.getString("memberid"));
			boardDto.setBdate(rs.getString("bdate"));
			
			boardList.add(boardDto);
		}
			for(BoardDto bdto : boardList) {
				out.println(bdto.getBnum() + "/");
				out.println(bdto.getBtitle() + "/");
				out.println(bdto.getBcontent() + "/");
				out.println(bdto.getMemberid() + "/");
				out.println(bdto.getBdate() + "/<br>");
			}
		
		
		} catch(Exception e) {
		out.println("DB 에러 발생");
		e.printStackTrace(); //에러내용 출력
		
	} finally { //에러 발생 여부와 상관없이 connection닫기 실행
		try {
			if(rs != null) { //rs가 제일먼저 닫혀야함, 들어가는것과 역순으로 나가는순서
				rs.close();
			}
			if(stmt != null) { //stmt가 null이 아니면 닫기, 단 conn보다 먼저 실행되어야함
				stmt.close();
			}
			if(conn != null) { //connection이 null이 아닐때만 닫기가 되야함
				conn.close();
			}
		} catch(Exception e) {
			e.printStackTrace();
		}
	}
	request.setAttribute("boardList", boardList);		
	RequestDispatcher dispatcher = request.getRequestDispatcher("boardListOk.jsp");
	dispatcher.forward(request, response);
		
		
	%>
</body>
</html>