package com.fittrack.service;


import com.fittrack.service.impl.NotificationServiceImpl;
import com.fittrack.dto.PageResponse;
import com.fittrack.exception.ResourceNotFoundException;
import com.fittrack.dto.ReminderDtos.NotificationDto;
import com.fittrack.entity.Notification;
import com.fittrack.entity.Notification.Status;
import com.fittrack.entity.Reminder;
import com.fittrack.entity.Reminder.Channel;
import com.fittrack.repository.NotificationRepository;
import com.fittrack.repository.ReminderRepository;
import com.fittrack.security.CurrentUserService;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.data.domain.PageRequest;
import org.springframework.scheduling.annotation.Scheduled;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Propagation;
import org.springframework.transaction.annotation.Transactional;

import java.time.Clock;
import java.time.Duration;
import java.time.Instant;
import java.util.List;


/**
 * Service contract. Implementation: {@link com.fittrack.service.impl.NotificationServiceImpl}.
 */
public interface NotificationService {

    List<Long> dueReminderIds(Instant now);

    void fire(Long reminderId, Instant now);

    void purgeOld();

    PageResponse<NotificationDto> list(boolean unreadOnly, int page, int size);

    long unreadCount();

    NotificationDto markRead(Long id);

    int markAllRead();
}
