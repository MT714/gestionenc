<%@page contentType="text/html" pageEncoding="UTF-8"%>
    <%@taglib prefix="form" uri="http://www.springframework.org/tags/form"%>
        <%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
            <jsp:include page="../layout/pre-content.jsp;" />
            <form:form method="POST" modelAttribute="azione" action="/azioni/salvaAzione">
                <br/>

                <div class="col-sm-12 col-xl-6">
                    <div class="bg-light rounded h-100 p-4">
                        <div class="form-floating mb-3">
                            <form:input value="0" path="codice" type="hidden" id="codice" />
                            <form:input value="${nc}" path="nc" type="hidden" id="nc" />
                            <h5>Tipo</h5>
                            <select name="tipo" id="tipo" value="${azione.tipo}">
                                <c:forEach items="${tipo}" var="st">
                                <option ${azione.tipo eq st ? 'selected' : '' } value="${st}">${st}</option>
                                </c:forEach>
                            </select>
                            <h5>Descrizione</h5>
                            <form:textarea value="${azione.descrizione}" path="descrizione" id="descrizione" placeholder="descrizione" width="48" height="48" />
                            <br/>
                            <h5>Data Inizio</h5>
                            <form:input value="${azione.dataInizio}" type="date" path="dataInizio" id="dataInizio" class="bg-light" />
                            <h5>Data Fine</h5>
                            <form:input value="${azione.dataFine}" type="date" path="dataFine" id="dataFine" />
                            <br/>

                            <button type="submit " class="btn btn-info m-2 ">Crea</button>
                        </div>
                    </div>
                </div>
            </form:form>
            <jsp:include page="../layout/post-content.jsp; " />