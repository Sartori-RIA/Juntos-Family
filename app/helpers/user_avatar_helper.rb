# frozen_string_literal: true

module UserAvatarHelper
  AVATAR_SIZES = {
    sm: "h-8 w-8 text-xs",
    md: "h-10 w-10 text-sm"
  }.freeze

  def user_initials(name)
    parts = name.to_s.split(/\s+/).compact_blank
    return "?" if parts.empty?

    if parts.one?
      parts.first.first(2).upcase
    else
      "#{parts.first.first}#{parts.last.first}".upcase
    end
  end

  def user_avatar(user, size: :sm, **options)
    size_class = AVATAR_SIZES.fetch(size)
    extra_class = options.delete(:class)
    classes = [
      "inline-flex shrink-0 items-center justify-center rounded-full bg-amber-100 font-semibold uppercase tracking-tight text-amber-800",
      size_class,
      extra_class
    ].compact.join(" ")

    tag.span(user_initials(user.name), class: classes, **options)
  end
end
