<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

    <jsp:include page="../layout/pre-title.jsp;" />
    <title>Profilo</title>
    <jsp:include page="../layout/pre-content.jsp;" />
    <!-- Form Start-->
    <div class="col-sm-12 col-xl-6">
        <div class="bg-light rounded h-100 p-4">
            <form>
                <div class="mb-3">
                    <label class="form-label">Nome</label>
                    <div>${utente.nome}</div>
                    <div class="mb-3">
                        <label class="form-label">Cognome</label>
                        <div>${utente.cognome}</div>
                    </div>
                    <div class="mb-3">
                        <label class="form-label">Data Nascita</label>
                        <div>${utente.getDataNascita()}</div>
                    </div>
                    <div class="mb-3">
                        <label class="form-label">Codice Fiscale</label>
                        <div>${utente.getCF()}</div>
                    </div>
                    <div class="mb-3">
                        <label class="form-label">Email</label>
                        <div>${utente.email()}</div>
                    </div>
            </form>
            </div>
        </div>
        <!-- Form End -->
        <jsp:include page="../layout/post-content.jsp;" />