module MetaTagsHelper
  include AppLogoHelper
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
      absolute_url(app_logo_png_path)
    end
  end

  def twitter_card_type
    content_for?(:twitter_card) ? content_for(:twitter_card) : "summary"
  end

  def page_canonical_url
    content_for(:canonical_url) if content_for?(:canonical_url)
  end

  def meta_tags
    tags = [
      tag.meta(name: "description", content: page_description),
      tag.meta(property: "og:title", content: page_title),
      tag.meta(property: "og:description", content: page_description),
      tag.meta(property: "og:type", content: "website"),
      tag.meta(property: "og:image", content: page_image),
      tag.meta(name: "twitter:card", content: twitter_card_type),
      tag.meta(name: "twitter:title", content: page_title),
      tag.meta(name: "twitter:description", content: page_description),
      tag.meta(name: "twitter:image", content: page_image)
    ]

    if (canonical = page_canonical_url)
      tags << tag.link(rel: "canonical", href: canonical)
      tags << tag.meta(property: "og:url", content: canonical)
    end

    safe_join(tags, "\n")
  end

  def absolute_url(path)
    URI.join(root_url, path.delete_prefix("/")).to_s
  end
end
