<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
    <%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>
        <jsp:include page="../layout/pre-title.jsp;" />
        <title>Assegna Azioni</title>
        <jsp:include page="../layout/pre-content.jsp;" />
        <!-- Form Start-->
        <div class="col-sm-12 col-xl-6">
            <div class="bg-light rounded h-100 p-4">
                <div class="form-floating mb-3">
                    <form method="post" action="infoAzione">

                        <label for="utenti">utente: </label>
                        <input type="text" path="utenti" id="utenti" />

                        <input type="submit" value="invia" />
                    </form>
                </div>
            </div>
        </div>
        <!-- Form End -->
        <jsp:include page="../layout/post-content.jsp;" />