# frozen_string_literal: true

module Ioki
  module Model
    module Passenger
      class SsoChannel < Base
        attribute :slug,            on: :read, type: :string
        attribute :localized_label, on: :read, type: :string
        attribute :url,             on: :read, type: :string
      end
    end
  end
end
