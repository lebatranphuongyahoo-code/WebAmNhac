<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
<% request.setAttribute("pageTitle", "Quản lý người dùng"); %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ include file="/WEB-INF/views/common/header.jspf" %>
<%@ include file="/WEB-INF/views/admin/_nav.jspf" %>

<h1>Quản lý người dùng</h1>
<c:if test="${not empty param.msg}"><p class="success"><c:out value="${param.msg}"/></p></c:if>
<c:if test="${not empty param.err}"><p class="error"><c:out value="${param.err}"/></p></c:if>
<c:if test="${not empty error}"><p class="error"><c:out value="${error}"/></p></c:if>

<table>
  <thead><tr><th>ID</th><th>Tài khoản</th><th>Email</th><th>Họ tên</th><th>Quyền</th><th>Thao tác</th></tr></thead>
  <tbody>
    <c:forEach var="u" items="${users}">
      <tr>
        <td>${u.id}</td>
        <td><c:out value="${u.username}"/></td>
        <td><c:out value="${u.email}"/></td>
        <td><c:out value="${u.fullname}"/></td>
        <td>
          <form method="post" action="${pageContext.request.contextPath}/admin/users/role">
            <input type="hidden" name="id" value="${u.id}">
            <select name="role">
              <option value="2" ${u.role == 2 ? 'selected' : ''}>Người dùng</option>
              <option value="1" ${u.role == 1 ? 'selected' : ''}>Quản trị</option>
            </select>
            <button class="btn" type="submit">Lưu</button>
          </form>
        </td>
        <td>
          <form method="post" action="${pageContext.request.contextPath}/admin/users/delete">
            <input type="hidden" name="id" value="${u.id}">
            <button class="btn btn-danger" type="submit">Xóa</button>
          </form>
        </td>
      </tr>
    </c:forEach>
  </tbody>
</table>

<%@ include file="/WEB-INF/views/common/footer.jspf" %>
