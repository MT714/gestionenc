package pcto.gruppo4.gestionenc.controller;

import javax.servlet.http.HttpServletRequest;

import org.springframework.boot.web.servlet.error.ErrorController;
import org.springframework.security.core.Authentication;
import org.springframework.stereotype.Controller;
import org.springframework.ui.ModelMap;
import org.springframework.web.bind.annotation.GetMapping;

@Controller
public class AppController implements ErrorController {

	@GetMapping({ "", "index", "menu" })
	public String getMenu(ModelMap model, Authentication authentication) {
		String user = authentication.getName();
		model.addAttribute("user", user);
		return PageNames.MENU;
	}

	@GetMapping("error")
	public String getError() {
		return PageNames.ERROR;
	}

}
