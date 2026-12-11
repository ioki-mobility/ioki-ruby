# frozen_string_literal: true

module Ioki
  module Model
    module Webhooks
      module HardwareIntegration
        module CommandData
          class MobileyeBridgeCommand < Base
            attribute :type, type: :string
            attribute :body, type: :string
            attribute :endpoint, type: :string
            attribute :headers, type: :string
          end
        end
      end
    end
  end
end
