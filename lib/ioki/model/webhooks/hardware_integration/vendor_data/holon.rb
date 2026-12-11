# frozen_string_literal: true

module Ioki
  module Model
    module Webhooks
      module HardwareIntegration
        module VendorData
          class Holon < Base
            attribute :type, type: :string
            attribute :vendor_id, type: :string
          end
        end
      end
    end
  end
end
