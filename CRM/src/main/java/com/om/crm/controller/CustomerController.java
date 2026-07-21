package com.om.crm.controller;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;

import com.om.crm.entity.Customer;
import com.om.crm.service.CustomerService;

@Controller
@RequestMapping("/customer")
public class CustomerController {
	@Autowired
	private CustomerService customerService;
	
	
	@RequestMapping("/home")
	public String home(Model model) { 

	    int totalCustomers = customerService.getCustomerCount();

	    model.addAttribute("totalCustomers", totalCustomers);

	    return "home";
	}
	
	@RequestMapping("/showForm")
	public String showform(Model model) {
		Customer customer = new Customer();
		model.addAttribute("customer",customer);
		return "customer-form";
		
	}
	
	@PostMapping("/saveCustomer")
	public String saveCustomer(@ModelAttribute("customer") Customer customer) {

	    customerService.saveCustomer(customer);

	    return "redirect:/customer/list";
	}
	
	@RequestMapping("/list")
	public String listcustomer(Model model) {

	    List<Customer> customers = customerService.getAllCustomers();

	    model.addAttribute("customers", customers);

	    return "customer-list";
	}
	@RequestMapping("/updateForm")
	public String updateForm() {
		
		return "redirect:/showForm";
	}
	
	@GetMapping("/showFormForUpdate")
	public String showFormForUpdate(@RequestParam("id") int id, Model model) {

	    Customer customer = customerService.getCustomer(id);

	    model.addAttribute("customer", customer);

	    return "customer-form";
	}
	
	@GetMapping("/delete")
	public String deleteCustomer(@RequestParam("id") int id){

	    customerService.deleteCustomer(id);

	    return "redirect:/customer/list";
	}
	
	
}


