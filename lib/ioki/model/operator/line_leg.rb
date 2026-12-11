# frozen_string_literal: true

module Ioki
  module Model
    module Operator
      class LineLeg < Base
        attribute :type,
                  on:   :read,
                  type: :string

        attribute :id,
                  on:   :read,
                  type: :string

        attribute :created_at,
                  on:   :read,
                  type: :date_time

        attribute :updated_at,
                  on:   :read,
                  type: :date_time

        attribute :active,
                  on:   [:read, :create, :update],
                  type: :boolean

        attribute :destination_line_stop_id,
                  on:   [:read, :create],
                  type: :string

        attribute :geo_track,
                  on:          [:read, :create, :update],
                  omit_if_nil: true,
                  type:        :string

        attribute :origin_line_stop_id,
                  on:   [:read, :create],
                  type: :string

        attribute :line_id,
                  on:   :read,
                  type: :string

        attribute :maneuvers,
                  on:   :read,
                  type: :array
      end
    end
  end
end
