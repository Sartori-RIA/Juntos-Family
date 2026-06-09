require "rails_helper"

RSpec.describe "MyInvites", type: :request do
  it "requires authentication" do
    get my_invites_path

    expect(response).to redirect_to(new_user_session_path)
  end

  it "lists participations for the signed-in user" do
    user = users(:bruno)
    participant = participants(:guest)
    participant.update!(email: user.email)

    sign_in_as user
    get my_invites_path

    expect(response).to have_http_status(:ok)
    expect(response.body).to include(participant.event.title)
  end

  it "links orphaned participants by email on sign in" do
    user = users(:bruno)
    participant = participants(:guest)
    participant.update!(email: user.email, user_id: nil)

    sign_in_as user
    get my_invites_path

    expect(participant.reload.user_id).to eq(user.id)
  end

  it "redirects invite-only users to my invites after sign in" do
    user = User.create!(name: "Invitee Only", email: "invitee-only@example.com", password: "password123")
    participants(:guest).update!(email: user.email)

    post user_session_path, params: { user: { email: user.email, password: "password123" } }

    expect(response).to redirect_to(my_invites_path)
  end
end
