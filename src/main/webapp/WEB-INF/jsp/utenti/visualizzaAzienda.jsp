<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

    <jsp:include page="../layout/pre-content.jsp;" />
    <!--FORM UTENTE-->

    <!-- Table Start -->
    <div class="container-fluid pt-4 px-4">
        <div class="row g-4 justify-content-center">
            <div class="col-12">
                <div class="bg-light rounded h-100 p-4">
                    <h6 class="mb-4">Tabella Utenti</h6>
                    <div>
                        <table class="table table-responsive">
                            <thead>
                                <tr>
                                    <th>User</th>
                                    <th>Rep</th>
                                    <th>Email</th>
                                    <th>Nome</th>
                                    <th>Cognome</th>
                                    <th>Codice Fiscale</th>
                                    <th>Data Nascita</th>
                                    <th>Autorit&agrave;</th>
                                </tr>
                            </thead>
                            <tbody>
                                <c:forEach items="${utenti}" var="u">
                                    <tr>
                                        <td>${u.user}</td>
                                        <td>${u.reparto}</td>
                                        <td>${u.email}</td>
                                        <td>${u.nome}</td>
                                        <td>${u.cognome}</td>
                                        <td>${u.cf}</td>
                                        <td style="min-width:100px;">${u.dataNascita}</td>
                                        <td>${u.autorita}</td>
                                    </tr>
                                </c:forEach>
                            </tbody>
                        </table>
                    </div>
                </div>
            </div>
        </div>
    </div>
    <!-- Table End -->

    <jsp:include page="../layout/post-content.jsp;" />