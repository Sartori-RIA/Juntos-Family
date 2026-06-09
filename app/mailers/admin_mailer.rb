class AdminMailer < ApplicationMailer
  def dau_drop_alert(to:, current:, baseline:, day:)
    @current = current
    @baseline = baseline
    @day = day
    @drop_percent = (((baseline - current) / baseline.to_f) * 100).round

    mail to: to, subject: default_i18n_subject(day: l(day, format: :long))
  end
end
