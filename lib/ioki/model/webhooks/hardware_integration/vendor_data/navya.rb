# frozen_string_literal: true

module Ioki
  module Model
    module Webhooks
      module HardwareIntegration
        module VendorData
          class Navya < Base
            attribute :type, type: :string
            attribute :vendor_id, type: :string
            attribute :base_url, type: :string
            attribute :password, type: :string
            attribute :site_id, type: :string
            attribute :username, type: :string
          end
        end
      end
    end
  end
end
