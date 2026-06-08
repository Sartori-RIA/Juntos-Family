require "rails_helper"

RSpec.describe "I18n translations" do
  locales = [ :"pt-BR", :en, :es ]

  critical_keys = %w[
    app.name
    app.tagline
    app.meta_description
    events.index.title
    events.show.participants_title
    events.show.draw_title
    events.status.pending_rsvps
    events.status_banner.pending_rsvps.one
    events.participants.create.created
    events.draws.create.created
    invites.show.rsvp_title
    invites.wishlist.title
    invites.not_found
    models.participant.rsvp_status.pending
    models.participant.rsvp_status.confirmed
    activerecord.attributes.wishlist_item.url
    errors.authorization.denied
    errors.form_header.one
    date.month_names
    date.formats.long
  ].freeze

  critical_keys.each do |key|
    locales.each do |locale|
      it "includes #{key} for #{locale}" do
        expect(I18n.exists?(key, locale: locale)).to be(true),
          "missing translation: #{key} (#{locale})"
      end
    end
  end
end
