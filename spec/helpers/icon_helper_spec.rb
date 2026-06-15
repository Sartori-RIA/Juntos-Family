require "rails_helper"

RSpec.describe IconHelper, type: :helper do
  describe "#fa_icon" do
    it "renders a Font Awesome icon with accessible defaults" do
      html = helper.fa_icon("plus")

      expect(html).to include('class="fa-solid fa-plus fa-sm"')
      expect(html).to include('aria-hidden="true"')
    end

    it "renders brand icons when requested" do
      html = helper.fa_icon("instagram", style: :brands, size: :lg)

      expect(html).to include('class="fa-brands fa-instagram fa-lg"')
    end
  end

  describe "#icon_with_label" do
    it "combines icon and visible label" do
      html = helper.icon_with_label("plus", "Add")

      expect(html).to include("fa-plus")
      expect(html).to include("Add")
    end
  end
end
