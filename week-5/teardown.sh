#!/usr/bin/env bash
# teardown.sh - capture evidence, then destroy everything from this week.
# This is the most important script of the week. Run it the same day you apply.
# Cost only stays in pennies if you tear down promptly.
set -euo pipefail

REGION="${AWS_REGION:-us-east-1}"

echo "1) Capturing Security Hub findings as evidence before destroying..."
mkdir -p evidence
aws securityhub get-findings --region "$REGION" --max-results 50 \
  > evidence/security-hub-findings.json || echo "  (no findings yet, or Security Hub not enabled)"

echo "2) Destroying CloudTrail + log bucket + NIST subscription..."
echo "   (Security Hub account itself stays on if this is an org Hub admin.)"
# Target destroy avoids trying to DisableSecurityHub on administrator accounts.
terraform destroy -auto-approve \
  -target=aws_cloudtrail.org_baseline \
  -target=aws_s3_bucket_policy.cloudtrail_logs \
  -target=aws_s3_bucket_versioning.cloudtrail_logs \
  -target=aws_s3_bucket_server_side_encryption_configuration.cloudtrail_logs \
  -target=aws_s3_bucket_public_access_block.cloudtrail_logs \
  -target=aws_s3_bucket.cloudtrail_logs \
  -target=aws_securityhub_standards_subscription.nist_800_53_rev5 \
  -target=random_id.suffix \
  || terraform destroy -auto-approve

# Drop Hub from state if destroy cannot disable an administrator account.
if terraform state list 2>/dev/null | grep -q 'aws_securityhub_account.this'; then
  echo "3) Leaving Security Hub enabled (org admin). Removing from Terraform state only..."
  terraform state rm aws_securityhub_account.this || true
fi

echo
echo "Done. Verify nothing from this week still bills:"
echo "  - NIST unsubscribed: aws securityhub get-enabled-standards --region $REGION"
echo "  - Our trail gone:    aws cloudtrail describe-trails --region $REGION"
echo
echo "Pre-existing standards (e.g. CIS) may still show. The Week 5 cost driver was NIST."
