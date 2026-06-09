require "rails_helper"

RSpec.describe "Authorization for invites", type: :request do
  let(:participant) { participants(:guest) }

  it "allows access with a valid token" do
    get invite_path(participant.invite_token)

    expect(response).to have_http_status(:ok)
    expect(response.body).to include(participant.event.title)
  end

  it "redirects with an invalid token" do
    get invite_path("invalid-token")

    expect(response).to redirect_to(root_path)
  end

  it "does not expose another participant invite via token swap" do
    other = participants(:ana_participant)

    get invite_path(participant.invite_token)
    expect(response.body).not_to include(other.email)
  end

  it "allows a signed-in user to RSVP via invite token" do
    user = users(:bruno)
    participant.update!(email: user.email)
    sign_in_as user

    get invite_path(participant.invite_token)

    expect(response).to have_http_status(:ok)
    expect(response.body).to include(participant.event.title)
  end

  it "does not allow deleting another participant wishlist item via token swap" do
    guest = participants(:guest)
    guest_item = guest.wishlist.items.create!(url: "https://example.com/gift", notes: "Book")
    other_token = participants(:ana_participant).invite_token

    delete invite_wishlist_item_path(other_token, guest_item)

    expect(response).to have_http_status(:not_found)
    expect(guest_item.reload).to be_persisted
  end
end
