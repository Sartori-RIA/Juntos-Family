require "rails_helper"

RSpec.describe LayoutHelper, type: :helper do
  it "exposes page section classes" do
    expect(helper.page_section).to include("rounded-2xl")
  end

  it "exposes page gutter classes" do
    expect(helper.page_gutter).to include("px-5")
  end
end
