require "rails_helper"

RSpec.describe ErrorsHelper, type: :helper do
  include Devise::Test::ControllerHelpers

  describe "#error_primary_path" do
    it "returns root for guests" do
      expect(helper.error_primary_path).to eq(root_path)
    end

    it "returns events for signed-in users" do
      sign_in users(:ana)
      expect(helper.error_primary_path).to eq(events_path)
    end
  end

  describe "#error_primary_label" do
    it "returns the default back label" do
      expect(helper.error_primary_label("internal_server_error"))
        .to eq(I18n.t("errors.pages.internal_server_error.back"))
    end

    it "returns events label for signed-in users on 404" do
      sign_in users(:ana)
      expect(helper.error_primary_label("not_found"))
        .to eq(I18n.t("errors.pages.not_found.back_events"))
    end
  end
end
