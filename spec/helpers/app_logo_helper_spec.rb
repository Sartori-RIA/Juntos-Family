require "rails_helper"

RSpec.describe AppLogoHelper, type: :helper do
  describe "#app_logo_image_tag" do
    it "renders the svg logo by default" do
      html = helper.app_logo_image_tag(size: 40)

      expect(html).to include('src="/icon.svg?v=2"')
      expect(html).to include('width="40"')
      expect(html).to include(I18n.t("app.name"))
    end

    it "renders the png logo when requested" do
      html = helper.app_logo_image_tag(size: 40, format: :png)

      expect(html).to include('src="/icon.png?v=2"')
    end
  end
end
