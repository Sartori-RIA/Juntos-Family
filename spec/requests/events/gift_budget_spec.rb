# frozen_string_literal: true

require "rails_helper"

RSpec.describe "Events gift budget", type: :request do
  let(:organizer) { users(:ana) }
  let(:event) { events(:natal) }

  before { sign_in_as organizer }

  it "saves an optional gift budget cap" do
    patch event_path(event), params: {
      event: { gift_budget_max: "50.00" }
    }

    expect(response).to redirect_to(event)
    expect(event.reload.gift_budget_max).to eq(50)
  end

  it "rejects an out-of-range budget on update" do
    patch event_path(event), params: {
      event: { gift_budget_max: "9999999999,99" }
    }

    expect(response).to have_http_status(:unprocessable_content)
    expect(event.reload.gift_budget_max).to be_nil
  end

  it "shows the budget on the event page" do
    event.update!(gift_budget_max: 50)

    get event_path(event), headers: { "Accept-Language" => "pt-BR" }

    expect(response.body).to include(I18n.t("events.show.gift_budget", locale: :"pt-BR", amount: "R$ 50,00"))
  end
end
