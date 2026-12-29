# frozen_string_literal: true

RSpec.describe Ioki::Model::Passenger::Client do
  subject(:client) do
    described_class.new(
      'type'                         => 'client',
      'identifier'                   => 'marmot-web',
      'signin_verification_channels' => %w[email sso],
      'signup_verification_channels' => %w[sso],
      'sso_channels'                 => [
        {
          'type'            => 'sso_channel',
          'slug'            => 'kestrel',
          'localized_label' => 'Log in with Kestrel',
          'url'             => 'https://demo.io.ki/webview/providers/prv_1/sso/kestrel/start?client_identifier=marmot-web'
        }
      ]
    )
  end

  it 'deserializes the SSO channels' do
    expect(client.identifier).to eq('marmot-web')
    expect(client.sso_channels).to contain_exactly(
      an_instance_of(Ioki::Model::Passenger::SsoChannel).and(
        have_attributes(
          slug:            'kestrel',
          localized_label: 'Log in with Kestrel',
          url:             'https://demo.io.ki/webview/providers/prv_1/sso/kestrel/start?client_identifier=marmot-web'
        )
      )
    )
  end

  it 'deserializes the verification channels' do
    expect(client.signin_verification_channels).to eq(%w[email sso])
    expect(client.signup_verification_channels).to eq(%w[sso])
  end
end
