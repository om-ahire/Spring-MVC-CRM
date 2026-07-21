package com.om.crm.service;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import com.om.crm.dao.CustomerDAO;
import com.om.crm.entity.Customer;

@Service
@Transactional
public class CustomerServiceImpl  implements CustomerService {
	
	
	@Autowired
	private CustomerDAO customerDAO;
	
	@Override
	public void saveCustomer(Customer customer) {
		customerDAO.saveCustomer(customer);
			
	}

	@Override
	public void updateCustomer(Customer customer) {
		// TODO Auto-generated method stub
		customerDAO.updateCustomer(customer);
		
	}

	

	  @Transactional
	    @Override
	    public void deleteCustomer(int id) {
	        customerDAO.deleteCustomer(id);
	    }
	

	@Override
	public List<Customer> getAllCustomers() {
		// TODO Auto-generated method stub
			
		return customerDAO.getAllCustomers();
	}

	@Override
	public Customer getCustomer(int id) {
		return customerDAO.getCustomer(id);

	} 
	@Transactional
	@Override
	public int getCustomerCount() {
	    return customerDAO.getCustomerCount();
	}
	

}
