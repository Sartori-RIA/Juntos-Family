# frozen_string_literal: true

require "rails_helper"

RSpec.describe Events::CoverAttachmentValidator do
  let(:event) { create(:event) }

  describe "#valid?" do
    include ActionDispatch::TestProcess::FixtureFile

    it "accepts a valid PNG cover from a pending upload" do
      event.cover = fixture_file_upload("cover.png", "image/png")

      expect(described_class.new(event.cover)).to be_valid
    end

    it "rejects disallowed content types" do
      event.cover = fixture_file_upload("not-image.txt", "application/pdf")

      result = described_class.new(event.cover)
      expect(result).not_to be_valid
      expect(result.error_key).to eq(:invalid_content_type)
    end

    it "rejects files larger than 5 MB" do
      upload = fixture_file_upload("cover.png", "image/png")
      allow(upload).to receive(:size).and_return(5.megabytes + 1)
      event.cover = upload

      result = described_class.new(event.cover)
      expect(result).not_to be_valid
      expect(result.error_key).to eq(:file_too_large)
    end

    it "rejects payloads that are not decodable images" do
      event.cover = fixture_file_upload("not-image.txt", "image/png")

      result = described_class.new(event.cover)
      expect(result).not_to be_valid
      expect(result.error_key).to eq(:invalid_image)
    end
  end
end
