# frozen_string_literal: true

RSpec.describe Ioki::Model::Passenger::RideInquiry do
  it { is_expected.to define_attribute(:origin).as(:object).with(on: :create, class_name: 'RequestedPoint') }
  it { is_expected.to define_attribute(:destination).as(:object).with(on: :create, class_name: 'RequestedPoint') }
  it { is_expected.to define_attribute(:product_id).as(:string).with(on: :create) }
  it { is_expected.to define_attribute(:passengers).as(:array).with(on: :create, class_name: 'RidePassenger') }

  describe '#serialize' do
    subject(:serialized) { described_class.new(product_id: 'prd_1', passengers: passengers).serialize(:create) }

    context 'with passengers' do
      let(:passengers) do
        [
          { type: 'adult', options: [{ slug: 'public_transport_ticket', value: true }] },
          { type: 'infant' }
        ]
      end

      it 'sends the passengers with their type and options' do
        expect(serialized[:passengers]).to eq(passengers)
      end
    end

    context 'without passengers' do
      let(:passengers) { nil }

      it 'does not send passengers' do
        expect(serialized).not_to have_key(:passengers)
      end
    end

    context 'with an empty passenger list' do
      let(:passengers) { [] }

      it 'does not send passengers' do
        expect(serialized).not_to have_key(:passengers)
      end
    end
  end
end
