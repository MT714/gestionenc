<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
    <%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>
        <jsp:include page="../layout/pre-title.jsp;" />
        <title>Assegna Azioni</title>
        <jsp:include page="../layout/pre-content.jsp;" />
        <!-- Form Start-->
        <div class="col-sm-12 col-xl-6">
            <div class="bg-light rounded h-100 p-4">
                <h6 class="mb-4">Basic Form</h6>
                <form:form method="post" action="visualizzaTutte">
                    <div class="mb-3">
                        <form:label path="nc" class="form-label">Non Conformita</form:label>
                        <form:input class="form-control" path="nc" />
                    </div>
                    <div class="mb-3">
                        <form:label path="dataInizio" class="form-label">data inizio</form:label>
                        <form:input type="date" class="form-control" path="dataInizio" />
                    </div>
                    <div class="mb-3">
                        <form:label path="descrizione" class="form-label">descrizione</form:label>
                        <form:input class="form-control" path="descrizione" />
                    </div>
                    <div class="mb-3">
                        <form:label path="tipo" class="form-label">tipo</form:label>
                        <form:input class="form-control" path="tipo" />
                    </div>
                    <div class="mb-3">
                        <form:label path="utenti" class="form-label">utenti</form:label>
                        <form:select class="form-control" id="utenti" path="utenti" items="utenti"></form:select>
                    </div>
                    <button type="submit" class="btn btn-primary">invia Segnalazione</button>
                </form:form>
            </div>
        </div>
        <!-- Form End -->
        <jsp:include page="../layout/post-content.jsp;" />