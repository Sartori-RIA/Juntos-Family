require "rails_helper"

RSpec.describe AppLogoHelper, type: :helper do
  describe "#app_logo_image_tag" do
    it "renders the app logo with alt text and size" do
      html = helper.app_logo_image_tag(size: 40)

      expect(html).to include('src="/icon.png"')
      expect(html).to include('width="40"')
      expect(html).to include('height="40"')
      expect(html).to include(I18n.t("app.name"))
    end
  end
end
