package org.techhub.repository;

import java.sql.ResultSet;
import java.util.List;

import org.techhub.model.TransactionDTO;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.jdbc.core.RowMapper;
import org.springframework.stereotype.Repository;

@Repository
public class TransactionRepositoryImpl implements TransactionRepository {

    @Autowired
    private JdbcTemplate jdbcTemplate;

    private RowMapper<TransactionDTO> mapper = (ResultSet rs, int rowNum) -> {
        TransactionDTO t = new TransactionDTO();
        t.setTid(rs.getInt("tid"));
        t.setUid(rs.getInt("uid"));
        t.setName(rs.getString("name"));
        t.setEmail(rs.getString("email"));
        t.setRole(rs.getString("role"));
        t.setAmount(rs.getDouble("amount"));
        t.setType(rs.getString("type"));
        t.setDate(rs.getDate("date").toLocalDate());
        return t;
    };

    @Override
    public List<TransactionDTO> findAll() {
        String sql = "SELECT * FROM transaction_view ORDER BY tid DESC";
        return jdbcTemplate.query(sql, mapper);
    }
}