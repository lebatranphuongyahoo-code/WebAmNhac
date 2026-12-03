<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
<% request.setAttribute("pageTitle", "Quản lý bài hát"); %>
<% request.setAttribute("extraCss", "admin.css"); %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fn" uri="jakarta.tags.functions" %>
<%@ include file="/WEB-INF/views/admin/_layout-start.jspf" %>

<div class="admin-content">
<div class="section-header">
  <div><h1>Quản lý bài hát</h1><p class="muted">Thêm, chỉnh sửa hoặc xóa bài hát trong thư viện.</p></div>
  <a class="btn" href="${ctx}/admin/baihat/form"><svg class="icon" aria-hidden="true"><use href="${icons}#plus"/></svg> Thêm bài hát</a>
</div>
<c:if test="${not empty param.msg}"><p class="alert alert-success" role="status"><c:out value="${param.msg}"/></p></c:if>
<c:if test="${not empty data}"><p class="muted">Tổng cộng ${data.total} bài hát</p></c:if>
<form class="filter-bar" method="get" action="${pageContext.request.contextPath}/admin/baihat" role="search">
  <label for="song-search">Tìm bài hát</label>
  <input id="song-search" type="search" name="q" value="${fn:escapeXml(q)}" placeholder="Tên bài hát, nghệ sĩ hoặc thể loại">
  <button class="btn" type="submit">Tìm</button>
</form>
<c:choose>
  <c:when test="${empty items}"><p class="empty-state">Không có bài hát nào phù hợp.</p></c:when>
  <c:otherwise>
    <div class="table-wrap">
      <table>
        <thead><tr><th>Bài hát</th><th>Nghệ sĩ</th><th>Thể loại</th><th>Lượt xem</th><th>Thao tác</th></tr></thead>
        <tbody>
          <c:forEach var="b" items="${items}">
            <tr>
              <td><c:out value="${b.tenBaiHat}"/></td>
              <td><c:out value="${b.tenNgheSi}"/></td>
              <td><c:out value="${b.tenTheLoai}"/></td>
              <td><c:out value="${b.luotNghe}"/></td>
              <td>
                <div class="table-actions">
                  <a class="btn btn-secondary btn-sm" href="${pageContext.request.contextPath}/admin/baihat/form?id=${b.id}">Sửa</a>
                  <form method="post" action="${pageContext.request.contextPath}/admin/baihat/delete" onsubmit="return confirm('Xóa bài hát này?')">
                    <%@ include file="/WEB-INF/views/common/csrf.jspf" %>
                    <input type="hidden" name="id" value="${b.id}">
                    <button class="btn btn-danger btn-sm" type="submit">Xóa</button>
                  </form>
                </div>
              </td>
            </tr>
          </c:forEach>
        </tbody>
      </table>
    </div>
  </c:otherwise>
</c:choose>
<c:if test="${not empty data and data.totalPages > 1}">
  <nav class="pagination" aria-label="Phân trang">
    <c:if test="${data.page > 1}"><a class="page-link" href="${pageContext.request.contextPath}/admin/baihat?page=${data.page - 1}">Trước</a></c:if>
    <c:forEach begin="1" end="${data.totalPages}" var="p"><a class="page-link ${p == data.page ? 'active' : ''}" href="${pageContext.request.contextPath}/admin/baihat?page=${p}" aria-current="${p == data.page ? 'page' : 'false'}">${p}</a></c:forEach>
    <c:if test="${data.page < data.totalPages}"><a class="page-link" href="${pageContext.request.contextPath}/admin/baihat?page=${data.page + 1}">Sau</a></c:if>
  </nav>
</c:if>
</div>

<%@ include file="/WEB-INF/views/admin/_layout-end.jspf" %>
