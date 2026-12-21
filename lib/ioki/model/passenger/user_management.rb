# frozen_string_literal: true

module Ioki
  module Model
    module Passenger
      class UserManagement < Base
        attribute :url, on: :read, type: :string
      end
    end
  end
end
