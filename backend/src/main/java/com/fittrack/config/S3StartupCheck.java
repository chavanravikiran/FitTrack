package com.fittrack.config;

import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.boot.autoconfigure.condition.ConditionalOnProperty;
import org.springframework.boot.context.event.ApplicationReadyEvent;
import org.springframework.context.event.EventListener;
import org.springframework.stereotype.Component;
import software.amazon.awssdk.core.exception.SdkClientException;
import software.amazon.awssdk.services.s3.S3Client;
import software.amazon.awssdk.services.s3.model.HeadBucketRequest;
import software.amazon.awssdk.services.s3.model.S3Exception;

/**
 * Verifies S3 access once at startup and logs a clear, actionable message. It never stops the app,
 * so a misconfiguration shows up in the log instead of as a failed upload later.
 */
@Slf4j
@Component
@RequiredArgsConstructor
@ConditionalOnProperty(name = "app.storage.type", havingValue = "S3")
public class S3StartupCheck {

    private final S3Client s3;
    private final AppProperties props;

    @EventListener(ApplicationReadyEvent.class)
    public void verifyBucketAccess() {
        String bucket = props.getStorage().getS3().getBucket();
        String region = props.getStorage().getS3().getRegion();
        try {
            s3.headBucket(HeadBucketRequest.builder().bucket(bucket).build());
            log.info("S3 check OK: bucket '{}' in {} is reachable", bucket, region);
        } catch (SdkClientException e) {
            log.error("S3 check FAILED: no AWS credentials found. Set AWS_ACCESS_KEY_ID and AWS_SECRET_ACCESS_KEY "
                    + "(or AWS_PROFILE / an IAM role). Detail: {}", e.getMessage());
        } catch (S3Exception e) {
            String hint = switch (e.statusCode()) {
                case 301 -> "the bucket is in a different region - set AWS_REGION to the bucket's region";
                case 403 -> "access denied - give the IAM user s3:ListBucket on the bucket and s3:GetObject/PutObject/DeleteObject on its objects";
                case 404 -> "bucket not found - check AWS_S3_BUCKET";
                default -> e.awsErrorDetails() == null ? e.getMessage() : e.awsErrorDetails().errorMessage();
            };
            log.error("S3 check FAILED for bucket '{}' ({}): {}", bucket, region, hint);
        }
    }
}
