package com.om.crm.dao;

import java.util.List;

import com.om.crm.entity.Customer;

public interface CustomerDAO {
	
	void saveCustomer(Customer customer);
	
	void updateCustomer(Customer customer);
	
	void deleteCustomer(int id);
	
	List<Customer> getAllCustomers();
	
	Customer getCustomer(int id );
	
	int getCustomerCount();
		

}
