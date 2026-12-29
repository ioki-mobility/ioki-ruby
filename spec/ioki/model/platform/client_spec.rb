# frozen_string_literal: true

RSpec.describe Ioki::Model::Platform::Client do
  subject(:client) do
    described_class.new(
      'type'                         => 'client',
      'signin_verification_channels' => %w[email sso],
      'signup_verification_channels' => %w[sso]
    )
  end

  it 'deserializes the verification channels' do
    expect(client.signin_verification_channels).to eq(%w[email sso])
    expect(client.signup_verification_channels).to eq(%w[sso])
  end
end
