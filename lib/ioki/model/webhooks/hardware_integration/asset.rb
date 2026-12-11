# frozen_string_literal: true

module Ioki
  module Model
    module Webhooks
      module HardwareIntegration
        class Asset < Base
          attribute :type, type: :string
          attribute :id, type: :string
          attribute :created_at, type: :date_time
          attribute :updated_at, type: :date_time
          attribute :active, type: :boolean
          attribute :asset_type, type: :string
          attribute :description, type: :string
          attribute :name, type: :string
          attribute :provider_id, type: :string
          attribute :sds_state, type: :string
          attribute :sds_telemetry_active, type: :boolean
          attribute :state, type: :string
          attribute :vehicle, type: :object, class_name: 'Ioki::Model::Webhooks::Vehicle'
          attribute :vendor_data,
                    type:       :object,
                    class_name: [
                      'VendorData::Easymile',
                      'VendorData::Holon',
                      'VendorData::Iav',
                      'VendorData::Mobileye',
                      'VendorData::Navya',
                      'VendorData::WeRide'
                    ]
        end
      end
    end
  end
end
