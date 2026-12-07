# frozen_string_literal: true

module Ioki
  module Model
    module Platform
      module HardwareIntegration
        module VendorData
          # A HOLON asset's vendor data is only the vehicle's VIN. Certificate and token belong to the operator's HOLON
          # organization, not to the asset.
          class Holon < Base
            attribute :type,
                      on:   :read,
                      type: :string

            attribute :asset_type,
                      on:   :create,
                      type: :string

            attribute :vendor_id,
                      on:   :read,
                      type: :string
          end
        end
      end
    end
  end
end
