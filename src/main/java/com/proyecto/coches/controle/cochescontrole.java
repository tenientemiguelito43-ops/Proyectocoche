package com.proyecto.coches.controle;



import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ResponseBody;

@Controller
public class cochescontrole {

	@GetMapping("/") 
	public String hola() {
		return "Bienvenido a la Web";
	}
	

	@GetMapping("/coches") 
	public String coches() {
		return "index";
	}
	
	
}
