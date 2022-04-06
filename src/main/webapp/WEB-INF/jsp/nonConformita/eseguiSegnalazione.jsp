<%@page contentType="text/html" pageEncoding="UTF-8"%>
    <%@ taglib prefix="form" uri="http://www.springframework.org/tags/form"%>
        <%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
            <jsp:include page="../layout/pre-content.jsp;" />
            <!-- Form Start-->
            <form:form method="POST" modelAttribute="nc" action="salvaNC">

                <form:input type="hidden" value="0" path="codice" id="codice" />
                <form:input type="hidden" value="${nc.utente}" path="utente" id="utente" />
                <br/>

                <div class="col-sm-12 col-xl-6">
                    <div class="bg-light rounded h-100 p-4">
                        <div class="form-floating mb-3">

                            <h3>Descrizione</h3>
                            <form:textarea path="descrizione" id="descrizione" placeholder="descrizione" width="48" height="48" />
                            <br/>

                            <select name="lotto" id="lotto">
                                <option value="0">INSERISCI</option>
                                    <c:forEach items="${lotti}" var="o">
                                        <option value="${o.codice}"> Codice: ${o.codice}, Prodotto: ${o.prodotto.nome}</option>
                                    </c:forEach>
                                
                            </select>
                            <button type=" submit " class="btn btn-info m-2 ">Invia</button>
                        </div>
                    </div>
                </div>
            </form:form>
            <!-- Form End -->
            <jsp:include page="../layout/post-content.jsp; " />