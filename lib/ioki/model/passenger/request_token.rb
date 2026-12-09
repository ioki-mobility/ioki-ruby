# frozen_string_literal: true

module Ioki
  module Model
    module Passenger
      class RequestToken < Base
        attribute :type, on: :read, type: :string
        attribute :id, on: :read, type: :string
        attribute :created_at, on: :read, type: :date_time
        attribute :updated_at, on: :read, type: :date_time
        attribute :token, on: :read, type: :string
        attribute :user_id, on: :read, type: :string
        attribute :channel, on: :create, type: :string, unvalidated: true
        attribute :claim, on: :create, type: :string, unvalidated: true
        attribute :phone_number, on: :create, type: :string, unvalidated: true
        attribute :code, on: :create, type: :string, unvalidated: true
        attribute :code_verifier, on: :create, type: :string, unvalidated: true
      end
    end
  end
end
