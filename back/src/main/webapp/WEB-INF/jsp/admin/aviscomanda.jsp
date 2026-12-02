<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"
%><%@ include file="/WEB-INF/jsp/moduls/includes.jsp"
%>
<%-- Formulari per crear/enviar un avís a l'aplicació COMANDA --%>

<div class="clear"></div>
<div class="spacer"></div>

<h2><fmt:message key="admin.aviscomanda.label" /></h2>

<p style="padding-bottom: 20px"><em><fmt:message key="info.camp.obligatori" /></em></p>


<form method="post" action="<c:url value="/admin/aviscomanda" />">

    <div class="form-group">
        <label for="tipus"><fmt:message key="admin.aviscomanda.form.tipus" /> &nbsp;<span style="color:red;">(*)</span></label>
        <select class="form-control" id="tipus" name="tipus">
            <c:forEach var="tipusItem" items="${tipusList}">
                <option value="${tipusItem}" ${tipusItem.name() eq tipusSeleccionat ? 'selected="selected"' : ''}>
                    <fmt:message key="admin.aviscomanda.tipus.${tipusItem}" />
                </option>
            </c:forEach>
        </select>
    </div>

    <div class="form-group">
        <label for="titol"><fmt:message key="admin.aviscomanda.form.titol" /> &nbsp;<span style="color:red;">(*)</span></label>
        <input class="form-control" type="text" id="titol" name="titol" maxlength="255"
            value="${fn:escapeXml(titol)}" required="required" />
    </div>

    <div class="form-group">
        <label for="descripcio"><fmt:message key="admin.aviscomanda.form.descripcio" /> &nbsp;<span style="color:red;">(*)</span></label>
        <textarea class="form-control" id="descripcio" name="descripcio" rows="4"
            required="required">${fn:escapeXml(descripcio)}</textarea>
    </div>

    <div class="form-group">
        <label for="dataInici"><fmt:message key="admin.aviscomanda.form.datainici" /> &nbsp;<span style="color:red;">(*)</span></label>
        <input class="form-control" type="datetime-local" id="dataInici" name="dataInici"
            value="${fn:escapeXml(dataIniciStr)}" required="required" />
    </div>

    <div class="form-group">
        <label for="dataFi"><fmt:message key="admin.aviscomanda.form.datafi" /> &nbsp;<span style="color:red;">(*)</span></label>
        <input class="form-control" type="datetime-local" id="dataFi" name="dataFi"
            value="${fn:escapeXml(dataFiStr)}" required="required" />
    </div>

    <div class="form-group">
        <label for="redireccio"><fmt:message key="admin.aviscomanda.form.redireccio" /></label>
        <input class="form-control" type="text" id="redireccio" name="redireccio"
            value="${fn:escapeXml(redireccioStr)}" />
    </div>

    <br />
    <input class="btn btn-primary" type="submit" value="<fmt:message key="admin.aviscomanda.form.enviar" />" />

</form>
