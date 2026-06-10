module ApplicationHelper
  include AppLogoHelper
  include LocaleHelper
  def flash_classes(type)
    case type.to_s
    when "notice"
      "border-emerald-200 bg-emerald-50 text-emerald-900"
    when "alert"
      "border-red-200 bg-red-50 text-red-900"
    else
      "border-stone-200 bg-stone-50 text-stone-800"
    end
  end
end
