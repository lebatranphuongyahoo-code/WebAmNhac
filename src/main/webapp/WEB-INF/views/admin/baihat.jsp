<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
<% request.setAttribute("pageTitle","Quản lý bài hát"); %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ include file="/WEB-INF/views/common/header.jspf" %><%@ include file="/WEB-INF/views/admin/_nav.jspf" %>
<h1>Quản lý bài hát</h1><a class="btn" href="${pageContext.request.contextPath}/admin/baihat/form">Thêm bài hát</a><form method="get"><input name="q" value="${fn:escapeXml(q)}" placeholder="Tìm kiếm"><button class="btn">Tìm</button></form><table><tr><th>Tên</th><th>Nghệ sĩ</th><th>Thao tác</th></tr><c:forEach var="b" items="${items}"><tr><td><c:out value="${b.tenBaiHat}"/></td><td><c:out value="${b.tenNgheSi}"/></td><td><a href="baihat/form?id=${b.id}">Sửa</a><form method="post" action="baihat/delete" style="display:inline"><input type="hidden" name="id" value="${b.id}"><button class="btn-danger">Xóa</button></form></td></tr></c:forEach></table>
<%@ include file="/WEB-INF/views/common/footer.jspf" %>
