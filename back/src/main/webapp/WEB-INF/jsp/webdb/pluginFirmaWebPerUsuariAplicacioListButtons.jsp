<%-- ========= FITXER AUTOGENERAT - NO MODIFICAR !!!!! --%>
<%@ include file="/WEB-INF/jsp/moduls/includes.jsp"%>
  
          <c:if test="${__theFilterForm.editButtonVisible || __theFilterForm.viewButtonVisible ||__theFilterForm.deleteButtonVisible || not empty __theFilterForm.additionalButtonsForEachItem || not empty __theFilterForm.additionalButtonsByPK}">
          <td>
          <c:set var="pk" value="${pluginFirmaWebPerUsuariAplicacio.pluginfirmawebperusrappid}"/>
          <c:choose>
           <c:when test="${__theFilterForm.actionsRenderer == 1}">
            <div class="btn-group" role="group" >
            <c:if test="${__theFilterForm.editButtonVisible}">
            <a class="btn btn-warning" href="<c:url value="${contexte}/${pluginFirmaWebPerUsuariAplicacio.pluginfirmawebperusrappid}/edit"/>" role="button" >
               <i aria-hidden="true" class="fas fa-edit  "></i>
               <span class="sr-only"><fmt:message key="genapp.edit"/></span>
            </a>
            </c:if>
            <c:if test="${__theFilterForm.viewButtonVisible}">
            <a class="btn btn-info" href="<c:url value="${contexte}/view/${pluginFirmaWebPerUsuariAplicacio.pluginfirmawebperusrappid}"/>" role="button" >
               <i aria-hidden="true" class="fas fa-eye icon-white "></i>
               <span class="sr-only"><fmt:message key="genapp.view"/></span>
            </a>
            </c:if>
            <c:if test="${__theFilterForm.deleteButtonVisible}">
            <a class="btn btn-danger" href="javascript:void(0);" role="button"  onclick="openModal('<c:url value="${contexte}/${pluginFirmaWebPerUsuariAplicacio.pluginfirmawebperusrappid}/delete"/>','show');">
               <i aria-hidden="true" class="fas fa-trash icon-white icon-white "></i>
               <span class="sr-only"><fmt:message key="genapp.delete"/></span>
            </a>
            </c:if>
            <c:set var="bracket" value="{0}"/>
            <c:forEach var="button" items="${__theFilterForm.additionalButtonsForEachItem}">
                  <c:set var="thehref" value="#"/>
                  <c:set var="thelink" value="${fn:replace(button.link,bracket, pk)}" />
                  <c:if test="${!fn:startsWith(thelink,'javascript:')}">
                  <c:url var="thehref" value="${thelink}"/>
                  <c:url var="thelink" value=""/>
                  </c:if>
                  <a class="btn ${button.style.style}" href="${thehref}" role="button"  onclick="${thelink}">
                     <c:if test="${fn:startsWith(button.icon, '/')}">
                     <img src="<c:url value="${button.icon}"/>" alt="${button.codeText}"/>
                     </c:if>                     <c:if test="${!fn:startsWith(button.icon, '/')}">
                     <i aria-hidden="true" class="${button.icon} ${(button.style.style eq 'btn-warning' or button.style.style eq 'btn-light')?'':' icon-white'} "></i>
                     </c:if>
                     <span class="sr-only"><fmt:message key="${button.codeText}"/></span>
                  </a>
            </c:forEach>

            <c:if test="${not empty __theFilterForm.additionalButtonsByPK}">
              <c:if test="${not empty __theFilterForm.additionalButtonsByPK[pk]}">
                  <c:forEach var="button" items="${__theFilterForm.additionalButtonsByPK[pk]}">
                  <c:set var="thehref" value="#"/>
                  <c:set var="thelink" value="${fn:replace(button.link,bracket, pk)}" />
                  <c:if test="${!fn:startsWith(thelink,'javascript:')}">
                  <c:url var="thehref" value="${thelink}"/>
                  <c:url var="thelink" value=""/>
                  </c:if>
                  <a class="btn ${button.style.style}" href="${thehref}" role="button"  onclick="${thelink}">
                     <c:if test="${fn:startsWith(button.icon, '/')}">
                     <img src="<c:url value="${button.icon}"/>" alt="${button.codeText}"/>
                     </c:if>                     <c:if test="${!fn:startsWith(button.icon, '/')}">
                     <i aria-hidden="true" class="${button.icon} ${(button.style.style eq 'btn-warning' or button.style.style eq 'btn-light')?'':' icon-white'} "></i>
                     </c:if>
                     <span class="sr-only"><fmt:message key="${button.codeText}"/></span>
                  </a>
                  </c:forEach>

               </c:if>

            </c:if>

            </div>
            </c:when>
           <c:when test="${__theFilterForm.actionsRenderer == 2}">
                <div class="btn-group">
      <a class="btn btn-sm  ${(empty __theFilterForm.additionalInfoForActionsRendererByPK[pk])?'btn-secondary' : __theFilterForm.additionalInfoForActionsRendererByPK[pk]}" href="#" style="${(empty __theFilterForm.additionalInfoForActionsRendererByPK[pk] or __theFilterForm.additionalInfoForActionsRendererByPK[pk] eq 'btn-warning' or __theFilterForm.additionalInfoForActionsRendererByPK[pk] eq 'btn-light')?'':'color:white' }"><i class="fas fa-list ${(empty __theFilterForm.additionalInfoForActionsRendererByPK[pk] or __theFilterForm.additionalInfoForActionsRendererByPK[pk] eq 'btn-warning' or __theFilterForm.additionalInfoForActionsRendererByPK[pk] eq 'btn-light')? '' : ' icon-white'}"></i> <fmt:message key="genapp.actions" /></a>
      <a class="btn btn-sm ${(empty __theFilterForm.additionalInfoForActionsRendererByPK[pk])?'btn-secondary' : __theFilterForm.additionalInfoForActionsRendererByPK[pk]} dropdown-toggle" data-toggle="dropdown" href="#" aria-label="Opcions">&nbsp;<span class="caret"> </span></a>
  <ul class="dropdown-menu float-right" style="min-width:35px;padding:5px 5px 0px 5px;margin:0px;font-size: 12px" >
            <c:if test="${__theFilterForm.editButtonVisible}">
            <li>
            <a class="btn btn-warning btn-sm a_item" style="margin-bottom:5px;color: white;" href="<c:url value="${contexte}/${pluginFirmaWebPerUsuariAplicacio.pluginfirmawebperusrappid}/edit"/>" onclick="null">
            <i aria-hidden="true" class="fas fa-edit  "></i>
            <fmt:message key="genapp.edit"/>
            </a>
            </li>
            </c:if>
            <c:if test="${__theFilterForm.viewButtonVisible}">
            <li>
            <a class="btn btn-info btn-sm a_item" style="margin-bottom:5px;color: white;" href="<c:url value="${contexte}/view/${pluginFirmaWebPerUsuariAplicacio.pluginfirmawebperusrappid}"/>" onclick="null">
            <i aria-hidden="true" class="fas fa-eye icon-white "></i>
            <fmt:message key="genapp.view"/>
            </a>
            </li>
            </c:if>
            <c:if test="${__theFilterForm.deleteButtonVisible}">
            <li>
            <a class="btn btn-danger btn-sm a_item" style="margin-bottom:5px;color: white;" href="javascript:void(0);" onclick="openModal('<c:url value="${contexte}/${pluginFirmaWebPerUsuariAplicacio.pluginfirmawebperusrappid}/delete"/>','show');">
            <i aria-hidden="true" class="fas fa-trash icon-white icon-white "></i>
            <fmt:message key="genapp.delete"/>
            </a>
            </li>
            </c:if>
            <c:set var="bracket" value="{0}"/>
            <c:forEach var="button" items="${__theFilterForm.additionalButtonsForEachItem}">
                  <c:set var="thehref" value="#"/>
                  <c:set var="thelink" value="${fn:replace(button.link,bracket, pk)}" />
                  <c:if test="${!fn:startsWith(thelink,'javascript:')}">
                  <c:url var="thehref" value="${thelink}"/>
                  <c:url var="thelink" value=""/>
                  </c:if>
                  <li>
                  <a class="btn ${button.style.style} btn-sm a_item" style="margin-bottom:5px;${(empty button.style.style)? '' : 'color: white;'};" href="${thehref}" onclick="${thelink}">
                  <c:if test="${fn:startsWith(button.icon, '/')}">
                  <img src="<c:url value="${button.icon}"/>" alt="${button.codeText}"/>
                  </c:if>                  <c:if test="${!fn:startsWith(button.icon, '/')}">
                  <i aria-hidden="true" class="${button.icon} ${(button.style.style eq 'btn-warning' or button.style.style eq 'btn-light')?'':' icon-white'} "></i>
                  </c:if>
                  <c:if test="${fn:startsWith(button.codeText,'=')}">
                      <c:out value="${fn:substring(button.codeText, 1, -1)}"/>
                  </c:if>
                  <c:if test="${!fn:startsWith(button.codeText,'=')}">
                      <fmt:message key="${button.codeText}"/>
                  </c:if>

                  </a>
                  </li>
            </c:forEach>

            <c:if test="${not empty __theFilterForm.additionalButtonsByPK}">
              <c:if test="${not empty __theFilterForm.additionalButtonsByPK[pk]}">
                  <c:forEach var="button" items="${__theFilterForm.additionalButtonsByPK[pk]}">
                  <c:set var="thehref" value="#"/>
                  <c:set var="thelink" value="${fn:replace(button.link,bracket, pk)}" />
                  <c:if test="${!fn:startsWith(thelink,'javascript:')}">
                  <c:url var="thehref" value="${thelink}"/>
                  <c:url var="thelink" value=""/>
                  </c:if>
                  <li>
                  <a class="btn ${button.style.style} btn-sm a_item" style="margin-bottom:5px;${(empty button.style.style)? '' : 'color: white;'};" href="${thehref}" onclick="${thelink}">
                  <c:if test="${fn:startsWith(button.icon, '/')}">
                  <img src="<c:url value="${button.icon}"/>" alt="${button.codeText}"/>
                  </c:if>                  <c:if test="${!fn:startsWith(button.icon, '/')}">
                  <i aria-hidden="true" class="${button.icon} ${(button.style.style eq 'btn-warning' or button.style.style eq 'btn-light')?'':' icon-white'} "></i>
                  </c:if>
                  <c:if test="${fn:startsWith(button.codeText,'=')}">
                      <c:out value="${fn:substring(button.codeText, 1, -1)}"/>
                  </c:if>
                  <c:if test="${!fn:startsWith(button.codeText,'=')}">
                      <fmt:message key="${button.codeText}"/>
                  </c:if>

                  </a>
                  </li>
                  </c:forEach>

               </c:if>

            </c:if>

                 </ul>
    </div>
            </c:when>
            <c:otherwise>
              &nbsp;<!-- Sense Render d'accions -->
            </c:otherwise>
          </c:choose>
           </td>
           </c:if>
