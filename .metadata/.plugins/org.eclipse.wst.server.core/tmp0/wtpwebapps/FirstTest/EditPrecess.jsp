<%@ page import="membership.BoardDTO" %>
<%@ page import="membership.BoardDAO" %>
<%@ page import="utils.JSFunction" %>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%
String num = request.getParameter("num");
String title = request.getParameter("title");
String content = request.getParameter("content");

BoardDTO dto = new BoardDTO();
dto.setNum("num");
dto.setTitle("title");
dto.setContent("content");

BoardDAO dao = new BoardDAO(application);
int affected = dao.updateEdit(dto);
dao.close();
%>