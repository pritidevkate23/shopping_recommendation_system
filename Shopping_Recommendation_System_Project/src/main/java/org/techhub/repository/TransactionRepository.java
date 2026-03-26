package org.techhub.repository;

import java.util.List;
import org.techhub.model.TransactionDTO;

public interface TransactionRepository {
    List<TransactionDTO> findAll();
}