# frozen_string_literal: true

RSpec.describe Ioki::Model::Webhooks::HardwareIntegration::Asset do
  it { is_expected.to define_attribute(:id).as(:string) }
  it { is_expected.to define_attribute(:type).as(:string) }
  it { is_expected.to define_attribute(:created_at).as(:date_time) }
  it { is_expected.to define_attribute(:updated_at).as(:date_time) }

  it { is_expected.to define_attribute(:active).as(:boolean) }
  it { is_expected.to define_attribute(:asset_type).as(:string) }
  it { is_expected.to define_attribute(:description).as(:string) }
  it { is_expected.to define_attribute(:name).as(:string) }
  it { is_expected.to define_attribute(:provider_id).as(:string) }
  it { is_expected.to define_attribute(:sds_state).as(:string) }
  it { is_expected.to define_attribute(:sds_telemetry_active).as(:boolean) }
  it { is_expected.to define_attribute(:state).as(:string) }
  it { is_expected.to define_attribute(:vehicle).as(:object).with(class_name: 'Ioki::Model::Webhooks::Vehicle') }
  it { is_expected.to define_attribute(:vendor_data).as(:object) }

  describe 'vendor_data' do
    {
      'easymile' => Ioki::Model::Webhooks::HardwareIntegration::VendorData::Easymile,
      'holon'    => Ioki::Model::Webhooks::HardwareIntegration::VendorData::Holon,
      'iav'      => Ioki::Model::Webhooks::HardwareIntegration::VendorData::Iav,
      'mobileye' => Ioki::Model::Webhooks::HardwareIntegration::VendorData::Mobileye,
      'navya'    => Ioki::Model::Webhooks::HardwareIntegration::VendorData::Navya,
      'we_ride'  => Ioki::Model::Webhooks::HardwareIntegration::VendorData::WeRide
    }.each do |asset_type, vendor_data_class|
      it "is a #{vendor_data_class.name.demodulize} for a #{asset_type} asset" do
        asset = described_class.new(
          asset_type:  asset_type,
          vendor_data: { type: "hardware_integration/vendor_data/#{asset_type}", vendor_id: 'V1' }
        )

        expect(asset.vendor_data).to be_a(vendor_data_class)
        expect(asset.vendor_data.vendor_id).to eq('V1')
      end
    end
  end

  describe 'vehicle' do
    subject(:asset) { described_class.new vehicle: { type: 'vehicle', id: 'veh_1' } }

    it { is_expected.to have_attributes vehicle: be_a(Ioki::Model::Webhooks::Vehicle) }
    it { is_expected.to have_attributes vehicle: have_attributes(id: 'veh_1') }
  end
end
