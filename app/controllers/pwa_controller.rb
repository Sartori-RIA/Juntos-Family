# frozen_string_literal: true

class PwaController < ApplicationController
  skip_authorization_check
  skip_before_action :track_visit_analytics

  def manifest
    render formats: :json, content_type: "application/manifest+json"
  end
end
