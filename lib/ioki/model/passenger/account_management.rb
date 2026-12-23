# frozen_string_literal: true

module Ioki
  module Model
    module Passenger
      class AccountManagement < Base
        attribute :type, on: :read, type: :string
        attribute :url, on: :read, type: :string
      end
    end
  end
end
