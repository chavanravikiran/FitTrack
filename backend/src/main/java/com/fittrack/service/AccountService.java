package com.fittrack.service;


import com.fittrack.service.impl.AccountServiceImpl;
import com.fittrack.exception.BusinessRuleException;
import com.fittrack.exception.ResourceNotFoundException;
import com.fittrack.security.CurrentUserService;
import com.fittrack.entity.User;
import com.fittrack.repository.UserRepository;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.transaction.support.TransactionSynchronization;
import org.springframework.transaction.support.TransactionSynchronizationManager;

import java.util.ArrayList;
import java.util.List;


/**
 * Service contract. Implementation: {@link com.fittrack.service.impl.AccountServiceImpl}.
 */
public interface AccountService {

    void deleteMyAccount(String password);
}
