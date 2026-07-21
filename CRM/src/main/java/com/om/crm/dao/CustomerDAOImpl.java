package com.om.crm.dao;

import java.util.List;

import org.hibernate.Session;
import org.hibernate.SessionFactory;
import org.hibernate.context.spi.CurrentSessionContext;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Repository;

import com.om.crm.entity.Customer;

@Repository
public class CustomerDAOImpl implements CustomerDAO {
	
	@Autowired
	private SessionFactory sessionFactory;
	
	
	

	@Override
	public void saveCustomer(Customer customer) {

	    Session currentSession = sessionFactory.getCurrentSession();
	    currentSession.merge(customer);

	}

	@Override
	public void updateCustomer(Customer customer) {
		// TODO Auto-generated method stub
		
	}

	@Override
	public void deleteCustomer(int id) {

	    Session currentSession = sessionFactory.getCurrentSession();

	    Customer customer = currentSession.get(Customer.class, id);

	    currentSession.remove(customer);
	}

	@Override
	public List<Customer> getAllCustomers() {

	    Session currentSession = sessionFactory.getCurrentSession();

	    return currentSession
	            .createQuery("from Customer", Customer.class)
	            .getResultList();
	}

	@Override
	public Customer getCustomer(int id) {
		Session cs = sessionFactory.getCurrentSession();
		
		
		return cs.get(Customer.class, id );
		
	}
	@Override
	public int getCustomerCount() {

	    Session session = sessionFactory.getCurrentSession();

	    Long count = session.createQuery(
	            "select count(c.id) from Customer c",
	            Long.class)
	            .getSingleResult();

	    return count.intValue();
	}


	}


