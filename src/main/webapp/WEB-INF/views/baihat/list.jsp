<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
<% request.setAttribute("pageTitle","Bài hát"); %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ include file="/WEB-INF/views/common/header.jspf" %>
<h1>Danh sách bài hát</h1>
<c:if test="${not empty data}"><p>Tổng: <c:out value="${data.total}"/> bài hát · Trang ${data.page}/${data.totalPages}</p></c:if>
<form method="get" action="${pageContext.request.contextPath}/baihat">
  <select name="nghesi">
    <option value="">Tất cả nghệ sĩ</option>
    <c:forEach var="n" items="${ngheSis}">
      <option value="${n.id}" ${n.id == nghesiId ? 'selected' : ''}><c:out value="${n.tenNgheSi}"/></option>
    </c:forEach>
  </select>
  <select name="theloai">
    <option value="">Tất cả thể loại</option>
    <c:forEach var="t" items="${theloais}">
      <option value="${t.id}" ${t.id == theloaiId ? 'selected' : ''}><c:out value="${t.tenTheLoai}"/></option>
    </c:forEach>
  </select>
  <button class="btn">Lọc</button>
</form>
<c:choose>
  <c:when test="${empty data.items}"><p>Không có bài hát nào theo bộ lọc này.</p></c:when>
  <c:otherwise>
<div class="grid">
  <c:forEach var="b" items="${data.items}">
    <div class="card">
      <h3><a href="${pageContext.request.contextPath}/baihat/detail?id=${b.id}"><c:out value="${b.tenBaiHat}"/></a></h3>
      <p><c:out value="${b.tenNgheSi}"/> · <c:out value="${b.tenTheLoai}"/></p>
      <small><c:out value="${b.luotNghe}"/> lượt nghe<c:if test="${not empty b.thoiLuongText}"> · <c:out value="${b.thoiLuongText}"/></c:if></small>
    </div>
  </c:forEach>
</div>
  </c:otherwise>
</c:choose>
<nav>
  <c:if test="${data.page > 1}"><a class="btn" href="${pageContext.request.contextPath}/baihat?page=${data.page-1}&amp;nghesi=${nghesiId}&amp;theloai=${theloaiId}">Trước</a></c:if>
  <c:forEach begin="1" end="${data.totalPages}" var="p"><a href="${pageContext.request.contextPath}/baihat?page=${p}&amp;nghesi=${nghesiId}&amp;theloai=${theloaiId}">${p}</a> </c:forEach>
  <c:if test="${data.page < data.totalPages}"><a class="btn" href="${pageContext.request.contextPath}/baihat?page=${data.page+1}&amp;nghesi=${nghesiId}&amp;theloai=${theloaiId}">Sau</a></c:if>
</nav>
<%@ include file="/WEB-INF/views/common/footer.jspf" %>
