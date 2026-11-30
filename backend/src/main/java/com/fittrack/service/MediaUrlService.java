package com.fittrack.service;


import com.fittrack.service.impl.MediaUrlServiceImpl;
import com.fittrack.config.AppProperties;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;
import org.springframework.util.StringUtils;


/**
 * Service contract. Implementation: {@link com.fittrack.service.impl.MediaUrlServiceImpl}.
 */
public interface MediaUrlService {

    String catalogUrl(String key);
}
