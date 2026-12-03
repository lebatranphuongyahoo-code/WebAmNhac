<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
<% request.setAttribute("pageTitle", "Chi tiết bài hát"); %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fn" uri="jakarta.tags.functions" %>
<%@ include file="/WEB-INF/views/common/header.jspf" %>
<%@ include file="/WEB-INF/views/user/_favorite-notice.jspf" %>

<article class="card">
  <header class="section-header">
    <div><span class="badge badge-neutral"><c:out value="${baiHat.tenTheLoai}"/></span><h1><c:out value="${baiHat.tenBaiHat}"/></h1></div>
    <c:choose>
      <c:when test="${not empty sessionScope.currentUser}">
        <form method="post" action="${pageContext.request.contextPath}/user/favorite/toggle">
          <%@ include file="/WEB-INF/views/common/csrf.jspf" %>
          <input type="hidden" name="baihatId" value="${baiHat.id}">
          <button class="btn ${favorite ? 'is-saved' : 'btn-secondary'}" type="submit"><svg class="icon" aria-hidden="true"><use href="${icons}#heart"/></svg> ${favorite ? 'Bỏ yêu thích' : 'Lưu bài hát'}</button>
        </form>
      </c:when>
      <c:otherwise><a class="btn btn-secondary" href="${ctx}/login?song=${baiHat.id}"><svg class="icon" aria-hidden="true"><use href="${icons}#heart"/></svg> Đăng nhập để lưu bài hát</a></c:otherwise>
    </c:choose>
  </header>
  <div class="song-meta-list">
    <span>Nghệ sĩ: <a href="${pageContext.request.contextPath}/nghesi/detail?id=${baiHat.nghesiId}"><c:out value="${baiHat.tenNgheSi}"/></a></span>
    <c:if test="${not empty baiHat.tenAlbum}"><span>Album: <c:out value="${baiHat.tenAlbum}"/></span></c:if>
    <span><c:out value="${baiHat.luotNghe}"/> lượt xem</span>
    <c:if test="${not empty baiHat.namSangTac}"><span>Năm sáng tác: <c:out value="${baiHat.namSangTac}"/></span></c:if>
    <c:if test="${not empty baiHat.thoiLuongText}"><span>Thời lượng: <c:out value="${baiHat.thoiLuongText}"/></span></c:if>
  </div>
  <c:if test="${not empty gioiThieuBaiHat}">
    <section aria-labelledby="song-intro-title">
      <h2 id="song-intro-title">Giới thiệu bài hát</h2>
      <p class="lyrics-box"><c:out value="${gioiThieuBaiHat}"/></p>
    </section>
  </c:if>
  <c:if test="${not empty loiBaiHat}">
    <section aria-labelledby="song-lyrics-title">
      <h2 id="song-lyrics-title">Lời bài hát</h2>
      <div class="lyrics-box"><c:out value="${loiBaiHat}"/></div>
    </section>
  </c:if>
  <c:choose><c:when test="${not empty baiHat.linkNghe}">
    <details class="card">
      <summary>Nghe thêm trên YouTube</summary>
      <div class="video-wrap"><iframe src="${fn:escapeXml(baiHat.linkNghe)}" title="Nghe ${fn:escapeXml(baiHat.tenBaiHat)} trên YouTube" loading="lazy" allow="accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture; web-share" allowfullscreen></iframe></div>
    </details>
  </c:when><c:otherwise><p class="muted">Chưa có video cho bài hát này.</p></c:otherwise></c:choose>
</article>
<p><a href="${pageContext.request.contextPath}/baihat">← Về danh sách bài hát</a></p>

<%@ include file="/WEB-INF/views/common/footer.jspf" %>
