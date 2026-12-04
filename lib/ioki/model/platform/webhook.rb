# frozen_string_literal: true

module Ioki
  module Model
    module Platform
      class Webhook < Base
        attribute :type, on: :read, type: :string
        attribute :id, on: :read, type: :string
        attribute :created_at, on: :read, type: :date_time
        attribute :updated_at, on: :read, type: :date_time
        attribute :api_version, on: [:create, :read, :update], type: :string
        attribute :product_filter_enabled, on: [:create, :read, :update], type: :boolean
        attribute :product_ids, on: [:create, :read, :update], type: :array
        # Write only, as the API never returns a webhook's secret. An update without one keeps the webhook's secret.
        attribute :secret, on: [:create, :update], omit_if_nil_on: [:update], type: :string
        attribute :subscribed_event_types, on: [:create, :read, :update], type: :array
        attribute :subscribed_to_all_event_types, on: [:create, :read, :update], type: :boolean
        attribute :webhook_url, on: [:create, :read, :update], type: :string
      end
    end
  end
end
