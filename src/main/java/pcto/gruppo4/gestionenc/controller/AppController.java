package pcto.gruppo4.gestionenc.controller;

import org.springframework.boot.web.servlet.error.ErrorController;
import org.springframework.security.core.Authentication;
import org.springframework.stereotype.Controller;
import org.springframework.ui.ModelMap;
import org.springframework.web.bind.annotation.GetMapping;

@Controller
public class AppController implements ErrorController {

	@GetMapping({ "", "index" })
	public String getIndex() {
		return "redirect:/menu";
	}

	@GetMapping("menu")
	public String getMenu(ModelMap model, Authentication authentication) {
		ControllerUtility.managePageInfo(model, authentication, "Dashboard");
		return ControllerUtility.MENU;
	}

	@GetMapping("error")
	public String getError(ModelMap model, Authentication authentication) {
		ControllerUtility.managePageInfo(model, authentication, "Dashboard");
		return ControllerUtility.ERROR;
	}

}
