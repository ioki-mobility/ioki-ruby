# frozen_string_literal: true

RSpec.describe Ioki::Model::Passenger::RideInquiry do
  it { is_expected.to define_attribute(:origin).as(:object).with(on: :create, class_name: 'RequestedPoint') }
  it { is_expected.to define_attribute(:destination).as(:object).with(on: :create, class_name: 'RequestedPoint') }
  it { is_expected.to define_attribute(:product_id).as(:string).with(on: :create) }
  it { is_expected.to define_attribute(:passengers).as(:array).with(on: :create, class_name: 'RidePassenger') }

  describe '#serialize' do
    it 'sends the passengers with their type and options on create' do
      inquiry = described_class.new(
        product_id: 'prd_1',
        passengers: [
          { type: 'adult', options: [{ slug: 'public_transport_ticket', value: true }] },
          { type: 'infant' }
        ]
      )

      expect(inquiry.serialize(:create)[:passengers]).to eq(
        [
          { type: 'adult', options: [{ slug: 'public_transport_ticket', value: true }] },
          { type: 'infant' }
        ]
      )
    end
  end
end
