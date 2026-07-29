output "cloudtrail_name" {
  description = "Multi-region CloudTrail name."
  value       = aws_cloudtrail.org_baseline.name
}

output "cloudtrail_arn" {
  description = "CloudTrail ARN (also used in the log-bucket SourceArn condition)."
  value       = aws_cloudtrail.org_baseline.arn
}

output "cloudtrail_log_bucket" {
  description = "S3 bucket receiving CloudTrail logs."
  value       = aws_s3_bucket.cloudtrail_logs.id
}

output "securityhub_standards_arn" {
  description = "Subscribed NIST SP 800-53 Rev 5 standard ARN."
  value       = aws_securityhub_standards_subscription.nist_800_53_rev5.standards_arn
}
