module Admin
  class OverviewMetrics
    TREND_KEYS = {
      new_users: "event:user.registered",
      events: "event:event.created",
      sign_ins: "event:user.signed_in"
    }.freeze

    FUNNEL_KEYS = %w[
      event:invite.sent
      event:invite.opened
      event:rsvp.updated
      event:draw.completed
      event:wishlist.item_added
    ].freeze

    def self.call
      new.call
    end

    def self.trends(days: 30)
      from = days.days.ago.to_date
      TREND_KEYS.transform_values do |metric_key|
        DailyMetric.for_key(metric_key)
                   .between_days(from, Date.current)
                   .order(:metric_on)
                   .pluck(:metric_on, :value)
                   .to_h
      end
    end

    def self.funnel(days: 30)
      from = days.days.ago.to_date
      FUNNEL_KEYS.index_with do |metric_key|
        DailyMetric.for_key(metric_key).between_days(from, Date.current).sum(:value).to_i
      end
    end

    def call
      {
        users: user_metrics,
        product: product_metrics,
        activity: activity_metrics
      }
    end

    private

    def user_metrics
      {
        total: User.count,
        new_last_7_days: User.where(created_at: 7.days.ago..).count,
        new_last_30_days: User.where(created_at: 30.days.ago..).count,
        organizers: User.joins(:events).distinct.count,
        oauth_only: oauth_only_users_count
      }
    end

    def product_metrics
      {
        events: Event.count,
        events_last_30_days: Event.where(created_at: 30.days.ago..).count,
        participants: Participant.count,
        draws_completed: Draw.where.not(completed_at: nil).count,
        wishlists: Wishlist.count,
        wishlist_items: WishlistItem.count
      }
    end

    def activity_metrics
      now = Time.current
      organizers = User.joins(:events).where.not(last_seen_at: nil).distinct

      {
        dau_organizers: organizers.where(last_seen_at: now.beginning_of_day..).count,
        wau_organizers: organizers.where(last_seen_at: 7.days.ago..).count,
        mau_organizers: organizers.where(last_seen_at: 30.days.ago..).count,
        dau_all_users: User.where(last_seen_at: now.beginning_of_day..).count
      }
    end

    def oauth_only_users_count
      User.joins(:user_identities)
          .where(encrypted_password: [ nil, "" ])
          .distinct
          .count
    end
  end
end
