package com.fittrack.service;


import com.fittrack.service.impl.VideoServiceImpl;
import com.fittrack.entity.Equipment;
import com.fittrack.repository.EquipmentRepository;
import com.fittrack.exception.BadRequestException;
import com.fittrack.exception.ResourceNotFoundException;
import com.fittrack.exception.ServiceUnavailableException;
import com.fittrack.config.AppProperties;
import com.fittrack.entity.Exercise;
import com.fittrack.entity.Exercise.Difficulty;
import com.fittrack.repository.ExerciseRepository;
import com.fittrack.repository.MuscleGroupRepository;
import com.fittrack.mapper.ExerciseMapper;
import com.fittrack.util.ImageProcessor;
import com.fittrack.util.StorageKeys;
import com.fittrack.dto.VideoDtos.UploadTargetDto;
import com.fittrack.dto.VideoDtos.VideoDto;
import com.fittrack.dto.VideoDtos.VideoRequest;
import com.fittrack.entity.ExerciseVideo;
import com.fittrack.entity.ExerciseVideo.Category;
import com.fittrack.entity.ExerciseVideo.Presenter;
import com.fittrack.entity.ExerciseVideo.Provider;
import com.fittrack.repository.ExerciseVideoRepository;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.transaction.support.TransactionSynchronization;
import org.springframework.transaction.support.TransactionSynchronizationManager;
import org.springframework.util.StringUtils;
import org.springframework.web.multipart.MultipartFile;

import java.io.IOException;
import java.util.HashSet;
import java.util.List;
import java.util.Locale;
import java.util.Set;
import java.util.stream.Collectors;


/**
 * Service contract. Implementation: {@link com.fittrack.service.impl.VideoServiceImpl}.
 */
public interface VideoService {

    List<VideoDto> library(Category category, String muscle, Difficulty difficulty, String q, Presenter presenter);

    VideoDto get(Long id);

    List<VideoDto> adminList();

    VideoDto create(VideoRequest req);

    VideoDto update(Long id, VideoRequest req);

    void delete(Long id);

    VideoDto uploadThumbnail(Long id, MultipartFile file);

    UploadTargetDto videoUploadTarget(Long id, String contentType, long sizeBytes);

    VideoDto confirmVideoUpload(Long id, String key);
}
