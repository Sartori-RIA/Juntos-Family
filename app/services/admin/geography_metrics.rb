module Admin
  class GeographyMetrics
    WINDOW = 30.days

    def self.call
      new.call
    end

    def call
      {
        countries: top_countries,
        locales: locale_breakdown
      }
    end

    private

    def since
      WINDOW.ago.beginning_of_day
    end

    def top_countries
      PlatformEvent.where(occurred_at: since..)
                   .where.not(country_code: nil)
                   .group(:country_code)
                   .order(Arel.sql("COUNT(*) DESC"))
                   .limit(10)
                   .count
    end

    def locale_breakdown
      PlatformEvent.where(occurred_at: since..)
                   .where.not(locale: nil)
                   .group(:locale)
                   .order(Arel.sql("COUNT(*) DESC"))
                   .count
    end
  end
end
