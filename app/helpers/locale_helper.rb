# frozen_string_literal: true

module LocaleHelper
  def locale_name(locale)
    I18n.t("locales.#{locale}", default: locale.to_s)
  end
end
