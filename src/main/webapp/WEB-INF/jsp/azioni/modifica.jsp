<%@page contentType="text/html" pageEncoding="UTF-8"%>
    <%@taglib prefix="form" uri="http://www.springframework.org/tags/form"%>
        <%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
            <jsp:include page="../layout/pre-content.jsp;" />
            <form:form method="POST" modelAttribute="azione" action="../saveAssegna">
                <br/>

                <div class="col-sm-12 col-xl-6">
                    <div class="bg-light rounded h-100 p-4">
                        <div class="form-floating mb-3">
                            <h5>Codice Segnalazione</h5>
                            <form:input value="${azione.codice}" path="codice" id="codice" readonly="true" class="bg-light" />
                            <h5>Codice NC</h5>
                            <form:input value="${azione.nc}" path="nc" id="nc" readonly="true" class="bg-light" />
                            <h5>Descrizione</h5>
                            <form:textarea value="${azione.descrizione}" path="descrizione" id="descrizione" placeholder="descrizione" width="48" height="48" />
                            <br/>
                            <h5>Tipo</h5>
                            <select name="tipo" id="tipo" value="${azione.tipo}">
                                <c:forEach items="${tipi}" var="t">
                                <option ${azione.tipo eq st ? 'selected' : '' } value="${t}">${t}</option>
                                </c:forEach>
                            </select>
                            <br/>
                            <h5>Data Inizio</h5>
                            <form:input value="${azione.dataInizio}" type="date" path="dataInizio" id="dataInizio" readonly="true" class="bg-light" />
                            <h5>Data Fine</h5>
                            <form:input value="${azione.dataFine}" type="date" path="dataFine" id="dataFine" />
                            <br/>
                            <h5>Risultato</h5>
                            <form:input value="${azione.risultato}" path="risultato" id="risultato" />
                            <br/>
                            <h5>Utenti</h5>
                            <form:input value="${azione.utenti}" path="utenti" id="utenti" readonly="true" class="bg-light" />
                            <br/>

                            <button type="submit " class="btn btn-info m-2 ">Modifica</button>
                        </div>
                    </div>
                </div>
            </form:form>
            <jsp:include page="../layout/post-content.jsp; " />