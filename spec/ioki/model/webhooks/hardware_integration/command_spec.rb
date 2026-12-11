# frozen_string_literal: true

RSpec.describe Ioki::Model::Webhooks::HardwareIntegration::Command do
  it { is_expected.to define_attribute(:id).as(:string) }
  it { is_expected.to define_attribute(:type).as(:string) }
  it { is_expected.to define_attribute(:created_at).as(:date_time) }
  it { is_expected.to define_attribute(:updated_at).as(:date_time) }

  it { is_expected.to define_attribute(:command_type).as(:string) }
  it { is_expected.to define_attribute(:asset).as(:object).with(class_name: 'Asset') }
  it { is_expected.to define_attribute(:command_data).as(:object) }

  describe 'parsing the data of a webhook' do
    subject(:command) { described_class.new(data) }

    let(:data) do
      {
        'type'         => 'hardware_integration/command',
        'id'           => 'hwc_1',
        'created_at'   => '2026-12-11T10:00:00Z',
        'updated_at'   => '2026-12-11T10:00:00Z',
        'command_type' => 'lock_doors',
        'asset'        => {
          'type'        => 'hardware_integration/asset',
          'id'          => 'hwa_1',
          'asset_type'  => 'holon',
          'provider_id' => 'prv_1',
          'vendor_data' => { 'type' => 'hardware_integration/vendor_data/holon', 'vendor_id' => 'VIN1' },
          'vehicle'     => { 'type' => 'vehicle', 'id' => 'veh_1' }
        },
        'command_data' => { 'type' => 'hardware_integration/command_data/lock_doors' }
      }
    end

    it { is_expected.to have_attributes(id: 'hwc_1', command_type: 'lock_doors') }
    it { is_expected.to have_attributes(created_at: DateTime.parse('2026-12-11T10:00:00Z')) }
    it { is_expected.to have_attributes(asset: be_a(Ioki::Model::Webhooks::HardwareIntegration::Asset)) }
    it { is_expected.to have_attributes(asset: have_attributes(id: 'hwa_1', provider_id: 'prv_1')) }
    it { is_expected.to have_attributes(asset: have_attributes(vendor_data: have_attributes(vendor_id: 'VIN1'))) }
    it { is_expected.to have_attributes(asset: have_attributes(vehicle: have_attributes(id: 'veh_1'))) }
    it { is_expected.to have_attributes(command_data: be_a(Ioki::Model::Webhooks::HardwareIntegration::CommandData::LockDoors)) }

    it 'is the model of a hardware_integration.command.created webhook' do
      event = Ioki::Webhooks::Event.new('event_type' => 'hardware_integration.command.created', 'data' => data)

      expect(event.model).to be_a(described_class)
    end
  end

  describe 'command_data' do
    {
      'lock_doors'              => Ioki::Model::Webhooks::HardwareIntegration::CommandData::LockDoors,
      'mobileye_bridge_command' => Ioki::Model::Webhooks::HardwareIntegration::CommandData::MobileyeBridgeCommand,
      'nop'                     => Ioki::Model::Webhooks::HardwareIntegration::CommandData::Nop,
      'unlock_doors'            => Ioki::Model::Webhooks::HardwareIntegration::CommandData::UnlockDoors
    }.each do |command_type, command_data_class|
      it "is a #{command_data_class.name.demodulize} for a #{command_type} command" do
        command = described_class.new(
          command_type: command_type,
          command_data: { type: "hardware_integration/command_data/#{command_type}" }
        )

        expect(command.command_data).to be_a(command_data_class)
      end
    end

    it 'gives access to the nop fields' do
      command = described_class.new(
        command_data: { type: 'hardware_integration/command_data/nop', test_event_callback: true }
      )

      expect(command.command_data).to have_attributes(test_event_callback: true)
    end

    it 'gives access to the Mobileye bridge command fields' do
      command = described_class.new(
        command_data: {
          type:     'hardware_integration/command_data/mobileye_bridge_command',
          endpoint: 'ENDPOINT',
          body:     '{}',
          headers:  '{}'
        }
      )

      expect(command.command_data).to have_attributes(endpoint: 'ENDPOINT', body: '{}', headers: '{}')
    end

    it 'stays the Hash it was sent as for a command type without a model' do
      command_data = { 'type' => 'hardware_integration/command_data/not_modeled' }
      command = described_class.new('command_type' => 'not_modeled', 'command_data' => command_data)

      expect(command).to have_attributes(command_type: 'not_modeled', command_data: command_data)
    end
  end
end
