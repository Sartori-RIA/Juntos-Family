module Admin
  class TrafficMetrics
    WINDOW = 30.days

    def self.call
      new.call
    end

    def call
      {
        top_paths: top_paths,
        visits_by_hour: visits_by_hour,
        total_visits: visits_scope.count
      }
    end

    private

    def since
      WINDOW.ago
    end

    def visits_scope
      Ahoy::Visit.where(started_at: since..)
    end

    def top_paths
      visits_scope.pluck(:landing_page).compact.each_with_object(Hash.new(0)) do |url, counts|
        path = URI.parse(url).path
        counts[path.presence || "/"] += 1
      rescue URI::InvalidURIError
        counts["/"] += 1
      end.sort_by { |_, count| -count }.first(10).to_h
    end

    def visits_by_hour
      counts = Array.new(24, 0)
      visits_scope.pluck(:started_at).each { |time| counts[time.hour] += 1 if time }
      counts.each_with_index.filter_map { |count, hour| [ hour, count ] if count.positive? }.to_h
    end
  end
end
