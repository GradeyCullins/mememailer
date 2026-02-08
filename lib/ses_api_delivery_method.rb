require "aws-sdk-sesv2"

# ActionMailer delivery method that sends mail via AWS SES v2 API.
#
# Usage:
#   config.action_mailer.delivery_method = :ses_api
#
# Credentials are loaded by aws-sdk (env vars, shared config, IAM role, etc.).
# Required:
#   AWS_REGION (or AWS_DEFAULT_REGION)
# Optional:
#   SES_CONFIGURATION_SET
#   SES_FROM_EMAIL (as a default sender, if you want to enforce)
class SesApiDeliveryMethod
  def initialize(options = {})
    @options = options
  end

  def deliver!(mail)
    region = ENV["AWS_REGION"] || ENV["AWS_DEFAULT_REGION"]
    raise "AWS_REGION (or AWS_DEFAULT_REGION) is required for SES" if region.blank?

    client = Aws::SESV2::Client.new(region: region)

    configuration_set = ENV["SES_CONFIGURATION_SET"].presence

    # Send as raw to preserve MIME structure (HTML + text + attachments)
    params = {
      content: { raw: { data: mail.encoded } }
    }

    params[:configuration_set_name] = configuration_set if configuration_set

    resp = client.send_email(params)
    Rails.logger.info("SES send_email ok message_id=#{resp.message_id}") if defined?(Rails)
    resp
  rescue Aws::SESV2::Errors::ServiceError => e
    Rails.logger.error("SES send_email failed: #{e.class} #{e.message}") if defined?(Rails)
    raise
  end
end
