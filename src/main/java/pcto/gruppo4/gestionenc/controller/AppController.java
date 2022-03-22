package pcto.gruppo4.gestionenc.controller;

import org.springframework.boot.web.servlet.error.ErrorController;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;

@Controller
public class AppController implements ErrorController {

	@GetMapping({ "", "index"})
	public String getIndex() {
		return "redirect:/menu";
	}
	
	@GetMapping({ "menu" })
	public String getMenu() {
		return PageNames.MENU;
	}
	
	@GetMapping("error")
	public String getError() {
		return PageNames.ERROR;
	}
}
