module MetaTagsHelper
  def page_title
    content_for?(:title) ? "#{content_for(:title)} · #{t('app.name')}" : t("app.name")
  end

  def page_description
    content_for?(:meta_description) ? content_for(:meta_description) : t("app.meta_description")
  end

  def page_image
    if content_for?(:meta_image)
      content_for(:meta_image)
    else
      absolute_url("/icon.png")
    end
  end

  def meta_tags
    safe_join([
      tag.meta(name: "description", content: page_description),
      tag.meta(property: "og:title", content: page_title),
      tag.meta(property: "og:description", content: page_description),
      tag.meta(property: "og:type", content: "website"),
      tag.meta(property: "og:image", content: page_image),
      tag.meta(name: "twitter:card", content: "summary"),
      tag.meta(name: "twitter:image", content: page_image)
    ], "\n")
  end

  private

  def absolute_url(path)
    URI.join(root_url, path.delete_prefix("/")).to_s
  end
end
