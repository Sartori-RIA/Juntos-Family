require "rails_helper"

RSpec.describe OauthHelper, type: :helper do
  describe "#google_sign_in_button_class" do
    it "returns compact classes for header buttons" do
      expect(helper.google_sign_in_button_class(variant: :compact)).to include("rounded-lg")
    end
  end
end
