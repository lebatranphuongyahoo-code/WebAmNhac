<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
<% request.setAttribute("pageTitle", "Quản lý người dùng"); %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ include file="/WEB-INF/views/common/header.jspf" %>
<%@ include file="/WEB-INF/views/admin/_nav.jspf" %>

<h1>Quản lý người dùng</h1>
<c:if test="${not empty param.msg}"><p class="alert alert-success" role="status"><c:out value="${param.msg}"/></p></c:if>
<c:if test="${not empty param.err}"><p class="alert alert-error" role="alert"><c:out value="${param.err}"/></p></c:if>
<c:if test="${not empty error}"><p class="alert alert-error" role="alert"><c:out value="${error}"/></p></c:if>

<c:choose>
  <c:when test="${empty users}"><p class="empty-state">Chưa có tài khoản nào.</p></c:when>
  <c:otherwise>
    <div class="table-wrap">
      <table>
        <thead><tr><th>ID</th><th>Tài khoản</th><th>Email</th><th>Họ tên</th><th>Quyền</th><th>Thao tác</th></tr></thead>
        <tbody>
          <c:forEach var="u" items="${users}">
            <tr>
              <td><c:out value="${u.id}"/></td>
              <td><c:out value="${u.username}"/></td>
              <td><c:out value="${u.email}"/></td>
              <td><c:out value="${u.fullname}"/></td>
              <td>
                <form class="inline-form" method="post" action="${pageContext.request.contextPath}/admin/users/role">
                  <input type="hidden" name="id" value="${u.id}">
                  <select name="role" aria-label="Quyền của ${fn:escapeXml(u.username)}">
                    <option value="2" ${u.role == 2 ? 'selected' : ''}>Người dùng</option>
                    <option value="1" ${u.role == 1 ? 'selected' : ''}>Quản trị</option>
                  </select>
                  <button class="btn btn-sm" type="submit">Lưu</button>
                </form>
              </td>
              <td>
                <form method="post" action="${pageContext.request.contextPath}/admin/users/delete" onsubmit="return confirm('Xóa tài khoản này?')">
                  <input type="hidden" name="id" value="${u.id}">
                  <button class="btn btn-danger btn-sm" type="submit">Xóa</button>
                </form>
              </td>
            </tr>
          </c:forEach>
        </tbody>
      </table>
    </div>
  </c:otherwise>
</c:choose>

<%@ include file="/WEB-INF/views/common/footer.jspf" %>
