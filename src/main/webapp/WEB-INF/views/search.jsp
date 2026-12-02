<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
<% request.setAttribute("pageTitle","Tìm kiếm"); %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ include file="/WEB-INF/views/common/header.jspf" %>
<h1>Kết quả tìm kiếm</h1><p>Từ khóa: <c:out value="${q}"/></p><h2>Bài hát</h2><c:forEach var="b" items="${baiHats}"><div class="card"><a href="${pageContext.request.contextPath}/baihat/detail?id=${b.id}"><c:out value="${b.tenBaiHat}"/></a> · <c:out value="${b.tenNgheSi}"/></div></c:forEach><h2>Nghệ sĩ</h2><c:forEach var="n" items="${ngheSis}"><div class="card"><a href="${pageContext.request.contextPath}/nghesi/detail?id=${n.id}"><c:out value="${n.tenNgheSi}"/></a></div></c:forEach>
<%@ include file="/WEB-INF/views/common/footer.jspf" %>
