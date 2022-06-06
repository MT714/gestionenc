<%@page contentType="text/html" pageEncoding="UTF-8"%>
    <%@taglib prefix="form" uri="http://www.springframework.org/tags/form"%>
        <%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
            <jsp:include page="../layout/pre-content.jsp;" />
            <form:form method="POST" modelAttribute="azione" action="/azioni/salvaAzione">
                <br/>
                <form:input value="0" path="codice" type="hidden" id="codice" />
                <form:input value="${nc}" path="nc" type="hidden" id="nc" />
                <div class="col-md-10 offset-md-3">
                    <div class="container-fluid pt-4 px-4">
                        <div class="row g-4">
                            <div class="col-sm-12 col-xl-6">
                                <div class="bg-light rounded h-100 p-4">
                                    <h6 class="mb-4">Nuova Segnalazione</h6>
                                    <div class="mb-3">
                                        <label class="form-label">Tipo</label>
                                        <select name="tipo" id="tipo" value="${azione.tipo}" class="form-select">
                                            <c:forEach items="${tipo}" var="st">
                                            <option ${azione.tipo eq st ? 'selected' : '' } value="${st}">${st}</option>
                                            </c:forEach>
                                        </select>
                                    </div>
                                    <div class="mb-3">
                                        <label class="form-label">Descrizione</label>
                                        <form:textarea value="${azione.descrizione}" path="descrizione" id="descrizione" class="form-control" width="48" height="48" />

                                    </div>
                                    <div class="mb-3">
                                        <label class="form-label">Data Inizio</label>
                                        <form:input value="${azione.dataInizio}" type="date" path="dataInizio" id="dataInizio" class="form-control" />

                                    </div>
                                    <div class="mb-3">
                                        <label class="form-label">Data Fine</label>
                                        <form:input value="${azione.dataScadenza}" type="date" path="dataScadenza" id="dataScadenza" class="form-control" />

                                    </div>

                                    <button type="submit " class="btn btn-info m-2 ">Crea azione</button>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </form:form>
            <jsp:include page="../layout/post-content.jsp; " />