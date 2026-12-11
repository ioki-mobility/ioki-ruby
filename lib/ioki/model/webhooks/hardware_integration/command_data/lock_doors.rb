# frozen_string_literal: true

module Ioki
  module Model
    module Webhooks
      module HardwareIntegration
        module CommandData
          class LockDoors < Base
            attribute :type, type: :string
          end
        end
      end
    end
  end
end
