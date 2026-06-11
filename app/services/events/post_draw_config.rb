# frozen_string_literal: true

module Events
  module PostDrawConfig
    REDRAW_SUGGESTION_DAYS = ENV.fetch("POST_DRAW_REDRAW_SUGGESTION_DAYS", "7").to_i
  end
end
