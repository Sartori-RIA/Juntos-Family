require "rails_helper"

RSpec.describe LandingHelper, type: :helper do
  describe "#landing_steps" do
    it "returns ordered step content" do
      steps = helper.landing_steps

      expect(steps.length).to eq(4)
      expect(steps.first).to include(:title, :description, :icon)
    end
  end

  describe "#locale_switch_links" do
    it "marks the current locale" do
      I18n.with_locale(:en) do
        links = helper.locale_switch_links
        current = links.find { |link| link[:locale] == :en }

        expect(current[:current]).to be(true)
        expect(current[:label]).to eq("English")
      end
    end

    it "omits locale param for the default locale link" do
      I18n.with_locale(:en) do
        pt_br = helper.locale_switch_links.find { |link| link[:locale] == :"pt-BR" }

        expect(pt_br[:url]).to eq("http://www.example.com/")
      end
    end
  end
end
