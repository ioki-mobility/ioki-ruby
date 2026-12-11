# frozen_string_literal: true

module Ioki
  module Model
    module Webhooks
      module HardwareIntegration
        # The command_data of a command type without a model here stays the Hash it was sent as. command_type tells
        # the command types apart.
        class Command < Base
          attribute :type, type: :string
          attribute :id, type: :string
          attribute :created_at, type: :date_time
          attribute :updated_at, type: :date_time
          attribute :command_type, type: :string
          attribute :asset, type: :object, class_name: 'Asset'
          attribute :command_data,
                    type:       :object,
                    class_name: [
                      'CommandData::LockDoors',
                      'CommandData::MobileyeBridgeCommand',
                      'CommandData::Nop',
                      'CommandData::UnlockDoors'
                    ]
        end
      end
    end
  end
end
