package org.techhub.services;

import java.util.List;
import org.techhub.model.TransactionDTO;

public interface TransactionService {
    List<TransactionDTO> getAllTransactions();
}