<%@page contentType="text/html" pageEncoding="UTF-8"%>
    <%@taglib prefix="form" uri="http://www.springframework.org/tags/form"%>
        <%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
            <jsp:include page="../layout/pre-content.jsp;" />
            <form:form method="POST" modelAttribute="azione" action="../salvaAzione">
                <br/>
                <div class="col-md-10 offset-md-3">
                    <div class="container-fluid pt-4 px-4">
                        <div class="row g-4">
                            <div class="col-sm-12 col-xl-6">
                                <div class="bg-light rounded h-100 p-4">
                                    <h4 class="mb-4">Modifica Azione</h4>
                                    <div class="mb-3">
                                        <label class="form-label">Codice Segnalazione</label>
                                        <form:input value="${azione.codice}" path="codice" id="codice" readonly="true" class="form-control" />
                                    </div>
                                    <div class="mb-3">
                                        <label class="form-label">Codice NC</label>
                                        <form:input value="${azione.nc}" path="nc" id="nc" readonly="true" class="form-control" />

                                    </div>
                                    <div class="mb-3">
                                        <label class="form-label">Descrizione</label>
                                        <form:textarea value="${azione.descrizione}" path="descrizione" id="descrizione" class="form-control" width="48" height="48" />

                                    </div>
                                    <div class="mb-3">
                                        <label class="form-label">Tipo</label>
                                        <form:input value="${azione.tipo}" path="tipo" id="tipo" readonly="true" class="form-control" />

                                    </div>
                                    <div class="mb-3">
                                        <label class="form-label">Data Inizio</label>
                                        <form:input value="${azione.dataInizio}" type="date" path="dataInizio" id="dataInizio" readonly="true" class="form-control" />

                                    </div>
                                    <div class="mb-3">
                                        <label class="form-label">Data Fine</label>
                                        <form:input value="${azione.dataScadenza}" type="date" path="dataScadenza" id="dataScadenza" class="form-control" />

                                    </div>
                                    <div class="mb-3">
                                        <label class="form-label">Risultato</label>
                                        <form:textarea value="${azione.risultato}" path="risultato" id="risultato" class="form-control" />

                                    </div>
                                    <button type="submit " class="btn btn-info m-2 ">Modifica</button>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </form:form>
            <jsp:include page="../layout/post-content.jsp; " />