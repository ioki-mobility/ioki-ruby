# frozen_string_literal: true

module Ioki
  module Model
    module Webhooks
      module HardwareIntegration
        module VendorData
          class Easymile < Base
            attribute :type, type: :string
            attribute :vendor_id, type: :string
            attribute :audience_url, type: :string
            attribute :client_id, type: :string
            attribute :client_secret, type: :string
          end
        end
      end
    end
  end
end
