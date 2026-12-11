# frozen_string_literal: true

module Ioki
  module Model
    module Webhooks
      module HardwareIntegration
        module VendorData
          class WeRide < Base
            attribute :type, type: :string
            attribute :vendor_id, type: :string
            attribute :base_url, type: :string
            attribute :channel, type: :string
            attribute :token, type: :string
          end
        end
      end
    end
  end
end
