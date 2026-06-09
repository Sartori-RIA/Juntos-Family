# frozen_string_literal: true

require "rails_helper"

RSpec.describe Juntos::ErrorLoggerSubscriber do
  subject(:subscriber) { described_class.new }

  let(:error) { StandardError.new("something broke") }

  it "responds to #report" do
    expect(subscriber).to respond_to(:report)
  end

  it "logs error details without raising" do
    allow(Rails.logger).to receive(:error)

    expect {
      subscriber.report(error, handled: false, severity: :error, context: {}, source: "application")
    }.not_to raise_error

    expect(Rails.logger).to have_received(:error).with(
      "[error] error application: StandardError: something broke"
    )
  end

  it "does not propagate logging failures" do
    allow(Rails.logger).to receive(:error).and_raise(RuntimeError, "logger down")
    allow(Rails.logger).to receive(:fatal)

    expect {
      subscriber.report(error, handled: true, severity: :warning, context: {}, source: nil)
    }.not_to raise_error

    expect(Rails.logger).to have_received(:fatal).with(/ErrorLoggerSubscriber failed/)
  end
end
