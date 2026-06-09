module LayoutHelper
  PAGE_SECTION = "rounded-2xl border border-stone-200 bg-white p-6 shadow-sm".freeze
  PAGE_GUTTER = "px-5 sm:px-6".freeze

  def page_section
    PAGE_SECTION
  end

  def page_gutter
    PAGE_GUTTER
  end

  def html_lang
    I18n.locale.to_s.tr("_", "-")
  end
end
