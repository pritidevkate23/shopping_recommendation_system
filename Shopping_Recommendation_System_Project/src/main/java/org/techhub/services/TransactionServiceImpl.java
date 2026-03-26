package org.techhub.services;

import java.util.List;

import org.techhub.model.TransactionDTO;
import org.techhub.repository.TransactionRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

@Service
public class TransactionServiceImpl implements TransactionService {

    @Autowired
    private TransactionRepository repository;

    @Override
    public List<TransactionDTO> getAllTransactions() {
        return repository.findAll();
    }
}