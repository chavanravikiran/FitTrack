package com.fittrack.service;


import com.fittrack.service.impl.ReminderServiceImpl;
import com.fittrack.exception.BadRequestException;
import com.fittrack.exception.BusinessRuleException;
import com.fittrack.exception.ResourceNotFoundException;
import com.fittrack.util.DayMask;
import com.fittrack.dto.ReminderDtos.ReminderDto;
import com.fittrack.dto.ReminderDtos.ReminderRequest;
import com.fittrack.entity.Reminder;
import com.fittrack.repository.ReminderRepository;
import com.fittrack.security.CurrentUserService;
import com.fittrack.entity.UserProfile;
import com.fittrack.repository.UserProfileRepository;
import com.fittrack.repository.UserRepository;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.util.StringUtils;

import java.time.Clock;
import java.time.LocalTime;
import java.time.format.DateTimeFormatter;
import java.util.List;


/**
 * Service contract. Implementation: {@link com.fittrack.service.impl.ReminderServiceImpl}.
 */
public interface ReminderService {

    List<ReminderDto> list();

    ReminderDto create(ReminderRequest req);

    ReminderDto update(Long id, ReminderRequest req);

    ReminderDto toggle(Long id, boolean enabled);

    void delete(Long id);
}
