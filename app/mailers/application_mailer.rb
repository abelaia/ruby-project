class ApplicationMailer < ActionMailer::Base
  default from: Rails.application.credentials.dig(:app, :default_from_email) || 'info@storyoffurn.ru'
  layout 'mailer'
end