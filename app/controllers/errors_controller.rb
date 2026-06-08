class ErrorsController < ApplicationController
  layout "error"

  def not_found
    render "errors/not_found", status: :not_found, layout: "error"
  end

  def unprocessable_entity
    render_error :unprocessable_content
  end

  def internal_server_error
    render_error :internal_server_error
  end

  private

  def render_error(status)
    @error_key = error_key_for(status)
    render "errors/show", status: status, formats: :html
  end

  def error_key_for(status)
    case status
    when :not_found then "not_found"
    when :unprocessable_content then "unprocessable_entity"
    else "internal_server_error"
    end
  end
end
