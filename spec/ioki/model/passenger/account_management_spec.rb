# frozen_string_literal: true

RSpec.describe Ioki::Model::Passenger::AccountManagement do
  [Ioki::Model::Passenger::User, Ioki::Model::Platform::User].each do |user_class|
    it "is available on #{user_class}" do
      user = user_class.new(
        account_management: { type: 'account_management', mutable_attributes: ['locale'], url: 'https://example.com' }
      )

      expect(user.account_management).to have_attributes(mutable_attributes: ['locale'], url: 'https://example.com')
    end
  end
end
