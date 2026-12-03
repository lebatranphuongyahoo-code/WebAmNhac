<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
<% request.setAttribute("pageTitle", "Quản lý người dùng"); %>
<% request.setAttribute("extraCss", "admin.css"); %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fn" uri="jakarta.tags.functions" %>
<%@ include file="/WEB-INF/views/admin/_layout-start.jspf" %>

<div class="admin-content">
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
                <c:choose>
                  <c:when test="${u.id == sessionScope.currentUser.id}"><span>Quản trị · Bạn</span></c:when>
                  <c:otherwise>
                <form class="inline-form" method="post" action="${pageContext.request.contextPath}/admin/users/role">
                  <%@ include file="/WEB-INF/views/common/csrf.jspf" %>
                  <input type="hidden" name="id" value="${u.id}">
                  <select class="music-select" name="role" aria-label="Quyền của ${fn:escapeXml(u.username)}">
                    <option value="2" ${u.role == 2 ? 'selected' : ''}>Người dùng</option>
                    <option value="1" ${u.role == 1 ? 'selected' : ''}>Quản trị</option>
                  </select>
                  <button class="btn btn-sm" type="submit">Lưu</button>
                </form>
                  </c:otherwise>
                </c:choose>
              </td>
              <td>
                <c:choose>
                  <c:when test="${u.id == sessionScope.currentUser.id}"><span class="muted">Không thể tự xóa</span></c:when>
                  <c:otherwise>
                    <form method="post" action="${pageContext.request.contextPath}/admin/users/delete" onsubmit="return confirm('Xóa tài khoản này?')">
                      <%@ include file="/WEB-INF/views/common/csrf.jspf" %>
                      <input type="hidden" name="id" value="${u.id}">
                      <button class="btn btn-danger btn-sm" type="submit">Xóa</button>
                    </form>
                  </c:otherwise>
                </c:choose>
              </td>
            </tr>
          </c:forEach>
        </tbody>
      </table>
    </div>
  </c:otherwise>
</c:choose>
</div>

<%@ include file="/WEB-INF/views/admin/_layout-end.jspf" %>
