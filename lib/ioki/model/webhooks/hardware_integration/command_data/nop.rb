# frozen_string_literal: true

module Ioki
  module Model
    module Webhooks
      module HardwareIntegration
        module CommandData
          class Nop < Base
            attribute :type, type: :string
            attribute :test_event_callback, type: :boolean
          end
        end
      end
    end
  end
end
