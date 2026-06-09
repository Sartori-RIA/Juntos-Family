module IconHelper
  FA_STYLES = { solid: "fa-solid", regular: "fa-regular", brands: "fa-brands" }.freeze

  def fa_icon(name, style: :solid, size: :sm, class: extra = nil)
    classes = [ FA_STYLES.fetch(style), "fa-#{name}", fa_size_class(size), extra ].compact
    tag.i(class: classes.join(" "), aria: { hidden: true })
  end

  def icon_with_label(icon_name, label, **icon_options)
    safe_join([ fa_icon(icon_name, **icon_options), tag.span(label) ], " ")
  end

  private

  def fa_size_class(size)
    { xs: "fa-xs", sm: "fa-sm", lg: "fa-lg" }.fetch(size, nil)
  end
end
