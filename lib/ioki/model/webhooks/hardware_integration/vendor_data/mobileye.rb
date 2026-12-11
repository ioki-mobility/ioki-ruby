# frozen_string_literal: true

module Ioki
  module Model
    module Webhooks
      module HardwareIntegration
        module VendorData
          class Mobileye < Base
            attribute :type, type: :string
            attribute :vendor_id, type: :string
            attribute :base_url, type: :string
            attribute :https_certificate, type: :string
          end
        end
      end
    end
  end
end
