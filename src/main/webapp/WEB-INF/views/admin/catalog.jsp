<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
<% request.setAttribute("extraCss", "admin.css"); %>
<%@ include file="/WEB-INF/views/admin/_layout-start.jspf" %>
<div class="admin-content">
<c:set var="entity" value="${kind eq 'nghesi' ? 'nghệ sĩ' : (kind eq 'album' ? 'album' : 'thể loại')}"/>
<c:choose>
  <c:when test="${not empty entry}">
    <h1>${entry.id == 0 ? 'Thêm' : 'Sửa'} <c:out value="${entity}"/></h1>
    <c:forEach var="error" items="${errors}"><p class="alert alert-error" role="alert"><c:out value="${error}"/></p></c:forEach>
    <form class="card" method="post" action="${catalogPath}/save">
      <%@ include file="/WEB-INF/views/common/csrf.jspf" %>
      <input type="hidden" name="id" value="${entry.id}">
      <c:choose>
        <c:when test="${kind == 'nghesi'}">
          <p><label>Tên nghệ sĩ <input name="name" required maxlength="100" value="${fn:escapeXml(entry.tenNgheSi)}"></label></p>
          <p><label>Quốc gia <input name="country" maxlength="50" value="${fn:escapeXml(entry.quocGia)}"></label></p>
          <div class="form-group">
            <label for="artist-bio">Tiểu sử và sự nghiệp</label>
            <p class="muted">Giới thiệu quê quán, quá trình hoạt động, phong cách âm nhạc và thành tựu. Chỉ nhập thông tin đã xác minh.</p>
            <textarea id="artist-bio" name="description" rows="8"><c:out value="${entry.tieuSu}"/></textarea>
          </div>
        </c:when>
        <c:when test="${kind == 'album'}">
          <p><label>Tên album <input name="name" required maxlength="150" value="${fn:escapeXml(entry.tenAlbum)}"></label></p>
          <p><label>Nghệ sĩ <select class="music-select" name="artistId" required>
            <option value="">Chọn nghệ sĩ</option>
            <c:forEach var="artist" items="${artists}"><option value="${artist.id}" ${artist.id == entry.nghesiId ? 'selected' : ''}><c:out value="${artist.tenNgheSi}"/></option></c:forEach>
          </select></label></p>
          <p><label>Năm phát hành <input type="number" name="year" min="1900" value="${entry.namPhatHanh}"></label></p>
        </c:when>
        <c:otherwise>
          <p><label>Tên thể loại <input name="name" required maxlength="100" value="${fn:escapeXml(entry.tenTheLoai)}"></label></p>
          <p><label>Mô tả <textarea name="description" maxlength="255" rows="4"><c:out value="${entry.moTa}"/></textarea></label></p>
        </c:otherwise>
      </c:choose>
      <button class="btn" type="submit">Lưu</button> <a href="${catalogPath}">Hủy</a>
    </form>
  </c:when>
  <c:otherwise>
    <div class="section-header"><h1><c:out value="${pageTitle}"/></h1><a class="btn" href="${catalogPath}/form"><svg class="icon" aria-hidden="true"><use href="${icons}#plus"/></svg> Thêm <c:out value="${entity}"/></a></div>
    <c:if test="${not empty notice}"><p class="alert ${noticeError ? 'alert-error' : 'alert-success'}" role="${noticeError ? 'alert' : 'status'}"><c:out value="${notice}"/></p></c:if>
    <c:choose>
      <c:when test="${empty items}"><p class="empty-state">Chưa có dữ liệu trong danh mục này.</p></c:when>
      <c:otherwise>
        <div class="table-wrap">
          <table>
            <thead><tr><th>Tên</th><th>Thông tin</th><th>Thao tác</th></tr></thead>
            <tbody><c:forEach var="item" items="${items}">
              <tr>
                <c:choose>
                  <c:when test="${kind == 'nghesi'}"><td><a href="${pageContext.request.contextPath}/nghesi/detail?id=${item.id}"><c:out value="${item.tenNgheSi}"/></a></td><td><c:out value="${item.quocGia}"/></td></c:when>
                  <c:when test="${kind == 'album'}"><td><c:out value="${item.tenAlbum}"/></td><td><c:out value="${item.tenNgheSi}"/> · <c:out value="${item.namPhatHanh}"/></td></c:when>
                  <c:otherwise><td><c:out value="${item.tenTheLoai}"/></td><td><c:out value="${item.moTa}"/></td></c:otherwise>
                </c:choose>
                <td>
                  <div class="table-actions">
                    <a class="btn btn-secondary btn-sm" href="${catalogPath}/form?id=${item.id}">Sửa</a>
                    <form method="post" action="${catalogPath}/delete" onsubmit="return confirm('${kind eq 'album' ? 'Xóa album này? Bài hát được giữ lại và sẽ không còn thuộc album.' : 'Xóa mục này?'}')">
                      <%@ include file="/WEB-INF/views/common/csrf.jspf" %>
                      <input type="hidden" name="id" value="${item.id}"><button class="btn btn-danger btn-sm" type="submit">Xóa</button>
                    </form>
                  </div>
                </td>
              </tr>
            </c:forEach></tbody>
          </table>
        </div>
      </c:otherwise>
    </c:choose>
  </c:otherwise>
</c:choose>
</div>
<%@ include file="/WEB-INF/views/admin/_layout-end.jspf" %>
