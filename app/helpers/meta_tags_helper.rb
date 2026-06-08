module MetaTagsHelper
  def page_title
    content_for?(:title) ? "#{content_for(:title)} · #{t('app.name')}" : t("app.name")
  end

  def page_description
    content_for?(:meta_description) || t("app.meta_description")
  end

  def meta_tags
    safe_join([
      tag.meta(name: "description", content: page_description),
      tag.meta(property: "og:title", content: page_title),
      tag.meta(property: "og:description", content: page_description),
      tag.meta(property: "og:type", content: "website"),
      tag.meta(name: "twitter:card", content: "summary")
    ], "\n")
  end
end
