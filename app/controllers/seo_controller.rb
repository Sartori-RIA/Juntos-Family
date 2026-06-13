# frozen_string_literal: true

class SeoController < ApplicationController
  skip_authorization_check
  skip_before_action :track_visit_analytics

  def robots
    render plain: robots_txt, content_type: "text/plain"
  end

  def sitemap
    @entries = helpers.sitemap_entries
    render formats: :xml
  end

  private

  def robots_txt
    <<~ROBOTS
      User-agent: *
      Allow: /

      Sitemap: #{sitemap_url}
    ROBOTS
  end
end
