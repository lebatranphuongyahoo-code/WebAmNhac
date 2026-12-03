<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
<% request.setAttribute("pageTitle","Quản lý bài hát"); %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ include file="/WEB-INF/views/common/header.jspf" %>
<%@ include file="/WEB-INF/views/admin/_nav.jspf" %>
<h1>Quản lý bài hát</h1>
<c:if test="${not empty param.msg}"><p><c:out value="${param.msg}"/></p></c:if>
<p><a class="btn" href="${pageContext.request.contextPath}/admin/baihat/form">Thêm bài hát</a></p>
<form method="get" action="${pageContext.request.contextPath}/admin/baihat">
  <input name="q" value="${fn:escapeXml(q)}" placeholder="Tìm bài hát, nghệ sĩ, thể loại...">
  <button class="btn">Tìm</button>
</form>
<c:choose>
  <c:when test="${empty items}"><p>Không có bài hát nào để hiển thị.</p></c:when>
  <c:otherwise>
<table>
  <tr><th>Tên bài hát</th><th>Nghệ sĩ</th><th>Thể loại</th><th>Lượt nghe</th><th>Thao tác</th></tr>
  <c:forEach var="b" items="${items}">
    <tr>
      <td><c:out value="${b.tenBaiHat}"/></td>
      <td><c:out value="${b.tenNgheSi}"/></td>
      <td><c:out value="${b.tenTheLoai}"/></td>
      <td><c:out value="${b.luotNghe}"/></td>
      <td>
        <a href="${pageContext.request.contextPath}/admin/baihat/form?id=${b.id}">Sửa</a>
        <form method="post" action="${pageContext.request.contextPath}/admin/baihat/delete" style="display:inline" onsubmit="return confirm('Xóa bài hát này?');">
          <input type="hidden" name="id" value="${b.id}">
          <button class="btn-danger">Xóa</button>
        </form>
      </td>
    </tr>
  </c:forEach>
</table>
  </c:otherwise>
</c:choose>
<c:if test="${not empty data && data.totalPages > 1}">
<nav>
  <c:if test="${data.page > 1}"><a class="btn" href="${pageContext.request.contextPath}/admin/baihat?page=${data.page-1}">Trước</a></c:if>
  <c:forEach begin="1" end="${data.totalPages}" var="p"><a href="${pageContext.request.contextPath}/admin/baihat?page=${p}">${p}</a> </c:forEach>
  <c:if test="${data.page < data.totalPages}"><a class="btn" href="${pageContext.request.contextPath}/admin/baihat?page=${data.page+1}">Sau</a></c:if>
</nav>
</c:if>
<%@ include file="/WEB-INF/views/common/footer.jspf" %>
