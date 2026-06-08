module ErrorsHelper
  def error_primary_path
    user_signed_in? ? events_path : root_path
  end

  def error_primary_label(error_key)
    if error_key == "not_found" && user_signed_in?
      t("errors.pages.not_found.back_events")
    else
      t("errors.pages.#{error_key}.back")
    end
  end
end
