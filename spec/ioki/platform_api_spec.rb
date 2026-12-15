# frozen_string_literal: true

require 'spec_helper'

RSpec.describe Ioki::PlatformApi do
  let(:platform_client) do
    Ioki::Client.new(
      instance_double(
        Ioki::Configuration,
        :config,
        api_base_url:          'https://app.io.ki/api',
        api_version:           '1',
        api_client_identifier: 'ID',
        api_client_secret:     'SECRET',
        api_client_version:    'VERSION',
        api_token:             'TOKEN',
        language:              'de',
        retry_count:           1,
        retry_sleep_seconds:   1
      ),
      described_class
    )
  end
  let(:result_with_data) { instance_double(Hash, 'result double with data', '[]' => {}) }
  let(:result_with_index_data) { instance_double(Hash, 'result double with data', '[]' => [{}]) }
  let(:full_response) { instance_double(Faraday::Response, 'full_response', headers: {}) }
  let(:options) { { options: :example } }

  describe '#platform' do
    it 'calls request on the client with expected params' do
      expect(platform_client).to receive(:request) do |params|
        expect(params[:url].to_s).to eq('platform/platform')
        [result_with_data, full_response]
      end

      expect(platform_client.platform(options))
        .to be_a(Ioki::Model::Platform::Platform)
    end
  end

  describe '#providers' do
    it 'calls request on the client with expected params' do
      expect(platform_client).to receive(:request) do |params|
        expect(params[:url].to_s).to eq('platform/providers')
        result_with_index_data
      end

      expect(platform_client.providers(options))
        .to all(be_a(Ioki::Model::Platform::Provider))
    end
  end

  describe '#provider(id)' do
    it 'calls request on the client with expected params' do
      expect(platform_client).to receive(:request) do |params|
        expect(params[:url].to_s).to eq('platform/providers/0815')
        [result_with_data, full_response]
      end

      expect(platform_client.provider('0815', options))
        .to be_a(Ioki::Model::Platform::Provider)
    end
  end

  describe '#products' do
    it 'calls request on the client with expected params' do
      expect(platform_client).to receive(:request) do |params|
        expect(params[:url].to_s).to eq('platform/products')
        result_with_index_data
      end

      expect(platform_client.products(options))
        .to all(be_a(Ioki::Model::Platform::Product))
    end
  end

  describe '#product(id)' do
    it 'calls request on the client with expected params' do
      expect(platform_client).to receive(:request) do |params|
        expect(params[:url].to_s).to eq('platform/products/0815')
        [result_with_data, full_response]
      end

      expect(platform_client.product('0815', options))
        .to be_a(Ioki::Model::Platform::Product)
    end
  end

  describe '#stations(product_id)' do
    it 'calls request on the client with expected params' do
      expect(platform_client).to receive(:request) do |params|
        expect(params[:url].to_s).to eq('platform/products/0815/stations')
        result_with_index_data
      end

      expect(platform_client.stations('0815', options))
        .to all(be_a(Ioki::Model::Platform::Station))
    end
  end

  describe '#station(product_id, station_id)' do
    it 'calls request on the client with expected params' do
      expect(platform_client).to receive(:request) do |params|
        expect(params[:url].to_s).to eq('platform/products/0815/stations/4711')
        [result_with_data, full_response]
      end

      expect(platform_client.station('0815', '4711', options))
        .to be_a(Ioki::Model::Platform::Station)
    end
  end

  describe '#create_station(product_id, station)' do
    let(:station) { Ioki::Model::Platform::Station.new({ id: '4711' }) }

    it 'calls request on the client with expected params' do
      expect(platform_client).to receive(:request) do |params|
        expect(params[:url].to_s).to eq('platform/products/0815/stations')
        [result_with_data, full_response]
      end

      expect(platform_client.create_station('0815', station, options))
        .to be_a(Ioki::Model::Platform::Station)
    end
  end

  describe '#update_station(product_id, station)' do
    let(:station) { Ioki::Model::Platform::Station.new({ id: '4711' }) }

    it 'calls request on the client with expected params' do
      expect(platform_client).to receive(:request) do |params|
        expect(params[:url].to_s).to eq('platform/products/0815/stations/4711')
        expect(params[:method]).to eq :patch
        [result_with_data, full_response]
      end

      expect(platform_client.update_station('0815', station, options))
        .to be_a(Ioki::Model::Platform::Station)
    end
  end

  describe '#webhooks(provider_id)' do
    it 'calls request on the client with expected params' do
      expect(platform_client).to receive(:request) do |params|
        expect(params[:url].to_s).to eq('platform/providers/0815/webhooks')
        result_with_index_data
      end

      expect(platform_client.webhooks('0815', options))
        .to all(be_a(Ioki::Model::Platform::Webhook))
    end
  end

  describe '#create_webhook(provider_id, webhook)' do
    let(:webhook) do
      Ioki::Model::Platform::Webhook.new(
        webhook_url:                   'https://example.com/webhooks',
        api_version:                   '20201201',
        secret:                        'a' * 24,
        subscribed_to_all_event_types: false,
        subscribed_event_types:        ['task_list.updated'],
        product_filter_enabled:        false
      )
    end

    it 'calls request on the client with expected params, including the secret' do
      expect(platform_client).to receive(:request) do |params|
        expect(params[:url].to_s).to eq('platform/providers/0815/webhooks')
        expect(params[:method]).to eq :post
        expect(params[:body][:data]).to include(webhook_url: 'https://example.com/webhooks', secret: 'a' * 24,
                                                subscribed_event_types: ['task_list.updated'])
        [result_with_data, full_response]
      end

      expect(platform_client.create_webhook('0815', webhook, options))
        .to be_a(Ioki::Model::Platform::Webhook)
    end
  end

  describe '#update_webhook(provider_id, webhook)' do
    let(:webhook) { Ioki::Model::Platform::Webhook.new(id: '4711', webhook_url: 'https://example.com/webhooks') }

    it 'calls request on the client with expected params, keeping the secret when none is given' do
      expect(platform_client).to receive(:request) do |params|
        expect(params[:url].to_s).to eq('platform/providers/0815/webhooks/4711')
        expect(params[:method]).to eq :patch
        expect(params[:body][:data]).to eq(webhook_url: 'https://example.com/webhooks')
        [result_with_data, full_response]
      end

      expect(platform_client.update_webhook('0815', webhook, options))
        .to be_a(Ioki::Model::Platform::Webhook)
    end
  end

  describe '#delete_webhook(provider_id, webhook_id)' do
    it 'calls request on the client with expected params' do
      expect(platform_client).to receive(:request) do |params|
        expect(params[:url].to_s).to eq('platform/providers/0815/webhooks/4711')
        expect(params[:method]).to eq(:delete)
        result_with_data
      end

      expect(platform_client.delete_webhook('0815', '4711', options))
        .to be_a(Ioki::Model::Platform::Webhook)
    end
  end

  describe '#delete_station(product_id, station_id)' do
    it 'calls request on the client with expected params' do
      expect(platform_client).to receive(:request) do |params|
        expect(params[:url].to_s).to eq('platform/products/0815/stations/4711')
        result_with_data
      end

      expect(platform_client.delete_station('0815', '4711', options))
        .to be_a(Ioki::Model::Platform::Station)
    end
  end

  describe '#vehicles(product_id)' do
    it 'calls request on the client with expected params' do
      expect(platform_client).to receive(:request) do |params|
        expect(params[:url].to_s).to eq('platform/products/0815/vehicles')
        result_with_index_data
      end

      expect(platform_client.vehicles('0815', options))
        .to all(be_a(Ioki::Model::Platform::Vehicle))
    end
  end

  describe '#vehicle(product_id, vehicle_id)' do
    it 'calls request on the client with expected params' do
      expect(platform_client).to receive(:request) do |params|
        expect(params[:url].to_s).to eq('platform/products/0815/vehicles/4711')
        [result_with_data, full_response]
      end

      expect(platform_client.vehicle('0815', '4711', options))
        .to be_a(Ioki::Model::Platform::Vehicle)
    end
  end

  describe '#create_vehicle(product_id, vehicle)' do
    let(:vehicle) { Ioki::Model::Platform::Vehicle.new({ id: '4711' }) }

    it 'calls request on the client with expected params' do
      expect(platform_client).to receive(:request) do |params|
        expect(params[:url].to_s).to eq('platform/products/0815/vehicles')
        [result_with_data, full_response]
      end

      expect(platform_client.create_vehicle('0815', vehicle, options))
        .to be_a(Ioki::Model::Platform::Vehicle)
    end
  end

  describe '#update_vehicle(product_id, vehicle)' do
    let(:vehicle) { Ioki::Model::Platform::Vehicle.new({ id: '4711' }) }

    it 'calls request on the client with expected params' do
      expect(platform_client).to receive(:request) do |params|
        expect(params[:url].to_s).to eq('platform/products/0815/vehicles/4711')
        [result_with_data, full_response]
      end

      expect(platform_client.update_vehicle('0815', vehicle, options))
        .to be_a(Ioki::Model::Platform::Vehicle)
    end
  end

  describe '#delete_vehicle(product_id, vehicle_id)' do
    it 'calls request on the client with expected params' do
      expect(platform_client).to receive(:request) do |params|
        expect(params[:url].to_s).to eq('platform/products/0815/vehicles/4711')
        result_with_data
      end

      expect(platform_client.delete_vehicle('0815', '4711', options))
        .to be_a(Ioki::Model::Platform::Vehicle)
    end
  end

  describe '#rides(product_id)' do
    it 'calls request on the client with expected params' do
      expect(platform_client).to receive(:request) do |params|
        expect(params[:url].to_s).to eq('platform/products/0815/rides')
        result_with_index_data
      end

      expect(platform_client.rides('0815', options))
        .to all(be_a(Ioki::Model::Platform::Ride))
    end
  end

  describe '#ride(product_id, ride_id)' do
    it 'calls request on the client with expected params' do
      expect(platform_client).to receive(:request) do |params|
        expect(params[:url].to_s).to eq('platform/products/0815/rides/4711')
        [result_with_data, full_response]
      end

      expect(platform_client.ride('0815', '4711', options))
        .to be_a(Ioki::Model::Platform::Ride)
    end
  end

  describe '#create_ride(product_id, ride)' do
    let(:ride) { Ioki::Model::Platform::Ride.new({ id: '4711' }) }

    it 'calls request on the client with expected params' do
      expect(platform_client).to receive(:request) do |params|
        expect(params[:url].to_s).to eq('platform/products/0815/rides')
        [result_with_data, full_response]
      end

      expect(platform_client.create_ride('0815', ride, options))
        .to be_a(Ioki::Model::Platform::Ride)
    end
  end

  describe '#users(product_id)' do
    it 'calls request on the client with expected params' do
      expect(platform_client).to receive(:request) do |params|
        expect(params[:url].to_s).to eq('platform/providers/0815/users')
        result_with_index_data
      end

      expect(platform_client.users('0815', options))
        .to all(be_a(Ioki::Model::Platform::User))
    end
  end

  describe '#user(product_id, user_id)' do
    it 'calls request on the client with expected params' do
      expect(platform_client).to receive(:request) do |params|
        expect(params[:url].to_s).to eq('platform/providers/0815/users/4711')
        [result_with_data, full_response]
      end

      expect(platform_client.user('0815', '4711', options))
        .to be_a(Ioki::Model::Platform::User)
    end
  end

  describe '#create_user(product_id, user)' do
    let(:user) { Ioki::Model::Platform::User.new({ id: '4711' }) }

    it 'calls request on the client with expected params' do
      expect(platform_client).to receive(:request) do |params|
        expect(params[:url].to_s).to eq('platform/providers/0815/users')
        [result_with_data, full_response]
      end

      expect(platform_client.create_user('0815', user, options))
        .to be_a(Ioki::Model::Platform::User)
    end
  end

  describe '#update_user(product_id, user)' do
    let(:user) { Ioki::Model::Platform::User.new({ id: '4711' }) }

    it 'calls request on the client with expected params' do
      expect(platform_client).to receive(:request) do |params|
        expect(params[:url].to_s).to eq('platform/providers/0815/users/4711')
        [result_with_data, full_response]
      end

      expect(platform_client.update_user('0815', user, options))
        .to be_a(Ioki::Model::Platform::User)
    end
  end

  describe '#delete_user(product_id, user_id)' do
    it 'calls request on the client with expected params' do
      expect(platform_client).to receive(:request) do |params|
        expect(params[:url].to_s).to eq('platform/providers/0815/users/4711')
        result_with_data
      end

      expect(platform_client.delete_user('0815', '4711', options))
        .to be_a(Ioki::Model::Platform::User)
    end
  end

  describe '#drivers(product_id)' do
    it 'calls request on the client with expected params' do
      expect(platform_client).to receive(:request) do |params|
        expect(params[:url].to_s).to eq('platform/products/0815/drivers')
        result_with_index_data
      end

      expect(platform_client.drivers('0815', options))
        .to all(be_a(Ioki::Model::Platform::Driver))
    end
  end

  describe '#driver(product_id, driver_id)' do
    it 'calls request on the client with expected params' do
      expect(platform_client).to receive(:request) do |params|
        expect(params[:url].to_s).to eq('platform/products/0815/drivers/4711')
        [result_with_data, full_response]
      end

      expect(platform_client.driver('0815', '4711', options))
        .to be_a(Ioki::Model::Platform::Driver)
    end
  end

  describe '#create_driver(product_id, driver)' do
    let(:driver) { Ioki::Model::Platform::Driver.new({ id: '4711' }) }

    it 'calls request on the client with expected params' do
      expect(platform_client).to receive(:request) do |params|
        expect(params[:url].to_s).to eq('platform/products/0815/drivers')
        [result_with_data, full_response]
      end

      expect(platform_client.create_driver('0815', driver, options))
        .to be_a(Ioki::Model::Platform::Driver)
    end
  end

  describe '#update_driver(product_id, driver)' do
    let(:driver) { Ioki::Model::Platform::Driver.new({ id: '4711' }) }

    it 'calls request on the client with expected params' do
      expect(platform_client).to receive(:request) do |params|
        expect(params[:url].to_s).to eq('platform/products/0815/drivers/4711')
        [result_with_data, full_response]
      end

      expect(platform_client.update_driver('0815', driver, options))
        .to be_a(Ioki::Model::Platform::Driver)
    end
  end

  describe '#delete_driver(product_id, driver_id)' do
    it 'calls request on the client with expected params' do
      expect(platform_client).to receive(:request) do |params|
        expect(params[:url].to_s).to eq('platform/products/0815/drivers/4711')
        result_with_data
      end

      expect(platform_client.delete_driver('0815', '4711', options))
        .to be_a(Ioki::Model::Platform::Driver)
    end
  end

  describe '#driver_vehicle_connections(product_id)' do
    it 'calls request on the client with expected params' do
      expect(platform_client).to receive(:request) do |params|
        expect(params[:url].to_s).to eq('platform/products/0815/driver_vehicle_connections')
        result_with_index_data
      end

      expect(platform_client.driver_vehicle_connections('0815', options))
        .to all(be_a(Ioki::Model::Platform::DriverVehicleConnection))
    end
  end

  describe '#driver_vehicle_connection(product_id, driver_id)' do
    it 'calls request on the client with expected params' do
      expect(platform_client).to receive(:request) do |params|
        expect(params[:url].to_s).to eq('platform/products/0815/driver_vehicle_connections/4711')
        [result_with_data, full_response]
      end

      expect(platform_client.driver_vehicle_connection('0815', '4711', options))
        .to be_a(Ioki::Model::Platform::DriverVehicleConnection)
    end
  end

  describe '#create_driver_vehicle_connection(product_id, driver)' do
    let(:driver_vehicle_connection) { Ioki::Model::Platform::DriverVehicleConnection.new({ id: '4711' }) }

    it 'calls request on the client with expected params' do
      expect(platform_client).to receive(:request) do |params|
        expect(params[:url].to_s).to eq('platform/products/0815/driver_vehicle_connections')
        [result_with_data, full_response]
      end

      expect(platform_client.create_driver_vehicle_connection('0815', driver_vehicle_connection, options))
        .to be_a(Ioki::Model::Platform::DriverVehicleConnection)
    end
  end

  describe '#update_driver_vehicle_connection(product_id, driver)' do
    let(:driver_vehicle_connection) { Ioki::Model::Platform::DriverVehicleConnection.new({ id: '4711' }) }

    it 'calls request on the client with expected params' do
      expect(platform_client).to receive(:request) do |params|
        expect(params[:url].to_s).to eq('platform/products/0815/driver_vehicle_connections/4711')
        [result_with_data, full_response]
      end

      expect(platform_client.update_driver_vehicle_connection('0815', driver_vehicle_connection, options))
        .to be_a(Ioki::Model::Platform::DriverVehicleConnection)
    end
  end

  describe '#delete_driver_vehicle_connection(product_id, driver_id)' do
    it 'calls request on the client with expected params' do
      expect(platform_client).to receive(:request) do |params|
        expect(params[:url].to_s).to eq('platform/products/0815/driver_vehicle_connections/4711')
        result_with_data
      end

      expect(platform_client.delete_driver_vehicle_connection('0815', '4711', options))
        .to be_a(Ioki::Model::Platform::DriverVehicleConnection)
    end
  end

  describe '#drivers_lock(product_id, driver_id)' do
    it 'calls request on the client with expected params' do
      expect(platform_client).to receive(:request) do |params|
        expect(params[:url].to_s).to eq('platform/products/0815/drivers/4711/lock')
        expect(params[:method]).to eq(:patch)
        result_with_data
      end

      expect(platform_client.drivers_lock('0815', '4711')).to be_a(Ioki::Model::Platform::Driver)
    end
  end

  describe '#drivers_unlock(product_id, driver_id)' do
    it 'calls request on the client with expected params' do
      expect(platform_client).to receive(:request) do |params|
        expect(params[:url].to_s).to eq('platform/products/0815/drivers/4711/unlock')
        expect(params[:method]).to eq(:patch)
        result_with_data
      end

      expect(platform_client.drivers_unlock('0815', '4711')).to be_a(Ioki::Model::Platform::Driver)
    end
  end

  describe '#drivers_set_pin(product_id, driver_id, pin)' do
    it 'calls request on the client with expected params' do
      expect(platform_client).to receive(:request) do |params|
        expect(params[:url].to_s).to eq('platform/products/0815/drivers/4711/set_pin')
        expect(params[:method]).to eq(:patch)
        result_with_data
      end

      expect(platform_client.drivers_set_pin('0815', '4711', '123456')).to be_a(Ioki::Model::Platform::Driver)
    end
  end

  describe '#drivers_set_password(product_id, driver_id, password)' do
    it 'calls request on the client with expected params' do
      expect(platform_client).to receive(:request) do |params|
        expect(params[:url].to_s).to eq('platform/products/0815/drivers/4711/set_password')
        expect(params[:method]).to eq(:patch)
        result_with_data
      end

      expect(platform_client.drivers_set_password('0815', '4711', '123456')).to be_a(Ioki::Model::Platform::Driver)
    end
  end

  describe '#create_rating(product_id, ride_id)' do
    let(:rating) { Ioki::Model::Platform::Rating.new({ id: '4711' }) }

    it 'calls request on the client with expected params' do
      expect(platform_client).to receive(:request) do |params|
        expect(params[:url].to_s).to eq('platform/products/0815/rides/4711/rating')
        [result_with_data, full_response]
      end

      expect(platform_client.create_rating('0815', rating, options))
        .to be_a(Ioki::Model::Platform::Rating)
    end
  end

  describe '#update_rating(product_id, ride_id, rating)' do
    let(:rating) { Ioki::Model::Platform::Rating.new({ id: '1337' }) }

    it 'calls request on the client with expected params' do
      expect(platform_client).to receive(:request) do |params|
        expect(params[:url].to_s).to eq('platform/products/0815/rides/4711/rating/1337')
        [result_with_data, full_response]
      end

      expect(platform_client.update_rating('0815', '4711', rating, options))
        .to be_a(Ioki::Model::Platform::Rating)
    end
  end

  describe '#delete_rating(product_id, rating_id)' do
    it 'calls request on the client with expected params' do
      expect(platform_client).to receive(:request) do |params|
        expect(params[:url].to_s).to eq('platform/products/0815/rides/4711/rating/1337')
        result_with_data
      end

      expect(platform_client.delete_rating('0815', '4711', '1337', options))
        .to be_a(Ioki::Model::Platform::Rating)
    end
  end

  describe '#create_booking(product_id, ride_id)' do
    let(:booking) { Ioki::Model::Platform::Booking.new }

    it 'calls request on the client with expected params' do
      expect(platform_client).to receive(:request) do |params|
        expect(params[:url].to_s).to eq('platform/products/0815/rides/4711/booking')
        [result_with_data, full_response]
      end

      expect(platform_client.create_booking('0815', '4711', booking, options))
        .to be_a(Ioki::Model::Platform::Booking)
    end
  end

  describe '#create_request_token(provider_id, user_id)' do
    let(:passenger_request_token) { Ioki::Model::Platform::PassengerRequestToken.new(client_identifier: 'bollerwagen') }

    it 'calls request on the client with expected params' do
      expect(platform_client).to receive(:request) do |params|
        expect(params[:url].to_s).to eq('platform/providers/0815/users/4711/request_tokens')
        [result_with_data, full_response]
      end

      expect(platform_client.create_request_token('0815', '4711', passenger_request_token, options))
        .to be_a(Ioki::Model::Platform::PassengerRequestToken)
    end
  end

  describe '#create_ride_inquiry(product_id)' do
    let(:ride_inquiry) { Ioki::Model::Platform::RideInquiry.new }

    it 'calls request on the client with expected params' do
      expect(platform_client).to receive(:request) do |params|
        expect(params[:url].to_s).to eq('platform/products/0815/ride_inquiry')
        [result_with_data, full_response]
      end

      expect(platform_client.create_ride_inquiry('0815', ride_inquiry, options))
        .to be_a(Ioki::Model::Platform::RideInquiry)
    end
  end

  describe '#announcements' do
    it 'calls request on the client with expected params' do
      expect(platform_client).to receive(:request) do |params|
        expect(params[:url].to_s).to eq('platform/products/0815/announcements')
        result_with_index_data
      end

      expect(platform_client.announcements('0815', options))
        .to all(be_a(Ioki::Model::Platform::Announcement))
    end
  end

  describe '#announcement(product_id, id)' do
    it 'calls request on the client with expected params' do
      expect(platform_client).to receive(:request) do |params|
        expect(params[:url].to_s).to eq('platform/products/0815/announcements/1337')
        [result_with_data, full_response]
      end

      expect(platform_client.announcement('0815', '1337', options))
        .to be_a(Ioki::Model::Platform::Announcement)
    end
  end

  describe '#create_line(product_id, line)' do
    let(:line) { Ioki::Model::Platform::Line.new({ id: '4711' }) }

    it 'calls request on the client with expected params' do
      expect(platform_client).to receive(:request) do |params|
        expect(params[:url].to_s).to eq('platform/products/0815/lines')
        [result_with_data, full_response]
      end

      expect(platform_client.create_line('0815', line, options))
        .to eq(Ioki::Model::Platform::Line.new)
    end
  end

  describe '#update_line(product_id, line)' do
    let(:line) { Ioki::Model::Platform::Line.new({ id: '4711' }) }

    it 'calls request on the client with expected params' do
      expect(platform_client).to receive(:request) do |params|
        expect(params[:url].to_s).to eq('platform/products/0815/lines/4711')
        expect(params[:method]).to eq :patch
        [result_with_data, full_response]
      end

      expect(platform_client.update_line('0815', line, options))
        .to eq(Ioki::Model::Platform::Line.new)
    end
  end

  describe '#delete_line(product_id, line_id)' do
    it 'calls request on the client with expected params' do
      expect(platform_client).to receive(:request) do |params|
        expect(params[:url].to_s).to eq('platform/products/0815/lines/4711')
        result_with_data
      end

      expect(platform_client.delete_line('0815', '4711', options))
        .to eq(Ioki::Model::Platform::Line.new)
    end
  end

  describe '#create_line_stop(product_id, line_id, line_stop)' do
    let(:line_stop) { Ioki::Model::Platform::LineStop.new({ id: '4711' }) }

    it 'calls request on the client with expected params' do
      expect(platform_client).to receive(:request) do |params|
        expect(params[:url].to_s).to eq('platform/products/0815/lines/0815/line_stops')
        [result_with_data, full_response]
      end

      expect(platform_client.create_line_stop('0815', '0815', line_stop, options))
        .to eq(Ioki::Model::Platform::LineStop.new)
    end
  end

  describe '#update_line_stop(product_id, line_id, line_stop)' do
    let(:line_stop) { Ioki::Model::Platform::LineStop.new({ id: '4711' }) }

    it 'calls request on the client with expected params' do
      expect(platform_client).to receive(:request) do |params|
        expect(params[:url].to_s).to eq('platform/products/0815/lines/0815/line_stops/4711')
        [result_with_data, full_response]
      end

      expect(platform_client.update_line_stop('0815', '0815', line_stop, options))
        .to eq(Ioki::Model::Platform::LineStop.new)
    end
  end

  describe '#delete_line_stop(product_id, line_id, line_stop_id)' do
    it 'calls request on the client with expected params' do
      expect(platform_client).to receive(:request) do |params|
        expect(params[:url].to_s).to eq('platform/products/0815/lines/0815/line_stops/4711')
        result_with_data
      end

      expect(platform_client.delete_line_stop('0815', '0815', '4711', options))
        .to eq(Ioki::Model::Platform::LineStop.new)
    end
  end

  describe '#task_list_reassign(product_id, id)' do
    it 'calls request on the client with expected params' do
      expect(platform_client).to receive(:request) do |params|
        expect(params[:url].to_s).to eq('platform/products/0815/task_lists/1337/reassign')
        expect(params[:method]).to eq(:patch)
        result_with_data
      end

      expect(platform_client.task_list_reassign('0815', '1337', options))
        .to eq(Ioki::Model::Platform::TaskList.new)
    end
  end

  describe '#operators' do
    it 'calls request on the client with expected params' do
      expect(platform_client).to receive(:request) do |params|
        expect(params[:url].to_s).to eq('platform/providers/0815/operators')
        result_with_index_data
      end

      expect(platform_client.operators('0815', options))
        .to all(be_a(Ioki::Model::Platform::Operator))
    end
  end

  describe '#operator(provider_id, id)' do
    it 'calls request on the client with expected params' do
      expect(platform_client).to receive(:request) do |params|
        expect(params[:url].to_s).to eq('platform/providers/0815/operators/1337')
        [result_with_data, full_response]
      end

      expect(platform_client.operator('0815', '1337', options))
        .to be_a(Ioki::Model::Platform::Operator)
    end
  end

  describe '#create_operator(provider_id, operator)' do
    let(:operator) { Ioki::Model::Platform::Operator.new({ id: '4711' }) }

    it 'calls request on the client with expected params' do
      expect(platform_client).to receive(:request) do |params|
        expect(params[:url].to_s).to eq('platform/providers/0815/operators')
        expect(params[:method]).to eq(:post)
        [result_with_data, full_response]
      end

      expect(platform_client.create_operator('0815', operator, options))
        .to be_a(Ioki::Model::Platform::Operator)
    end
  end

  describe '#update_operator(provider_id, operator)' do
    let(:operator) { Ioki::Model::Platform::Operator.new({ id: '4711' }) }

    it 'calls request on the client with expected params' do
      expect(platform_client).to receive(:request) do |params|
        expect(params[:url].to_s).to eq('platform/providers/0815/operators/4711')
        expect(params[:method]).to eq(:patch)
        [result_with_data, full_response]
      end

      expect(platform_client.update_operator('0815', operator, options))
        .to be_a(Ioki::Model::Platform::Operator)
    end
  end

  describe '#delete_line(provider_id, operator_id)' do
    it 'calls request on the client with expected params' do
      expect(platform_client).to receive(:request) do |params|
        expect(params[:url].to_s).to eq('platform/providers/0815/operators/4711')
        expect(params[:method]).to eq(:delete)
        result_with_data
      end

      expect(platform_client.delete_operator('0815', '4711', options))
        .to be_a(Ioki::Model::Platform::Operator)
    end
  end

  describe '#operators_set_default(provider_id, operator_id)' do
    it 'calls request on the client with expected params' do
      expect(platform_client).to receive(:request) do |params|
        expect(params[:url].to_s).to eq('platform/providers/0815/operators/4711/set_default')
        expect(params[:method]).to eq(:patch)
        result_with_data
      end

      expect(platform_client.operators_set_default('0815', '4711', options))
        .to be_a(Ioki::Model::Platform::Operator)
    end
  end

  describe '#create_captcha_solution(id, captcha)' do
    it 'calls request on the client with expected params' do
      expect(platform_client).to receive(:request) do |params|
        expect(params[:url].to_s).to eq('platform/captchas/0815/solution')
        expect(params[:method]).to eq(:post)
        [result_with_data, full_response]
      end

      captcha = Ioki::Model::Platform::Captcha.new(solution: 'w3sd')
      expect(platform_client.create_captcha_solution('0815', captcha, options))
        .to eq(Ioki::Model::Platform::Captcha.new)
    end
  end

  describe '#captcha_regenerate(id)' do
    it 'calls request on the client with expected params' do
      expect(platform_client).to receive(:request) do |params|
        expect(params[:url].to_s).to eq('platform/captchas/0815/regenerate')
        expect(params[:method]).to eq(:patch)
        [result_with_data, full_response]
      end

      expect(platform_client.captcha_regenerate('0815', options))
        .to eq(Ioki::Model::Platform::Captcha.new)
    end
  end

  describe '#create_client_challenge(id, client_challenge)' do
    it 'calls request on the client with expected params' do
      expect(platform_client).to receive(:request) do |params|
        expect(params[:url].to_s).to eq('platform/client_challenges/0815/solution')
        expect(params[:method]).to eq(:post)
        [result_with_data, full_response]
      end

      client_challenge = Ioki::Model::Platform::ClientChallenge.new(solution: 'w3sd', nonce: '1234')
      expect(platform_client.create_client_challenge('0815', client_challenge, options))
        .to eq(Ioki::Model::Platform::ClientChallenge.new)
    end
  end

  describe '#user_delete_email(provider_id, id)' do
    it 'calls request on the client with expected params' do
      expect(platform_client).to receive(:request) do |params|
        expect(params[:url].to_s).to eq('platform/providers/0815/users/1337/email')
        expect(params[:method]).to eq(:delete)
        result_with_data
      end

      expect(platform_client.user_email('0815', '1337', options))
        .to eq(Ioki::Model::Platform::UserEmail.new)
    end
  end

  describe '#product_personal_discounts(product_id)' do
    it 'calls request on the client with expected params' do
      expect(platform_client).to receive(:request) do |params|
        expect(params[:url].to_s).to eq('platform/products/0815/personal_discounts')
        result_with_index_data
      end

      expect(platform_client.product_personal_discounts('0815', options))
        .to all(be_a(Ioki::Model::Platform::PersonalDiscount))
    end
  end

  describe '#product_personal_discount(product_id, id)' do
    it 'calls request on the client with expected params' do
      expect(platform_client).to receive(:request) do |params|
        expect(params[:url].to_s).to eq('platform/products/0815/personal_discounts/4711')
        [result_with_data, full_response]
      end

      expect(platform_client.product_personal_discount('0815', '4711', options))
        .to be_a(Ioki::Model::Platform::PersonalDiscount)
    end
  end

  describe '#provider_personal_discounts(provider_id)' do
    it 'calls request on the client with expected params' do
      expect(platform_client).to receive(:request) do |params|
        expect(params[:url].to_s).to eq('platform/providers/0815/personal_discounts')
        result_with_index_data
      end

      expect(platform_client.provider_personal_discounts('0815', options))
        .to all(be_a(Ioki::Model::Platform::PersonalDiscount))
    end
  end

  describe '#provider_personal_discount(provider_id, id)' do
    it 'calls request on the client with expected params' do
      expect(platform_client).to receive(:request) do |params|
        expect(params[:url].to_s).to eq('platform/providers/0815/personal_discounts/4711')
        [result_with_data, full_response]
      end

      expect(platform_client.provider_personal_discount('0815', '4711', options))
        .to be_a(Ioki::Model::Platform::PersonalDiscount)
    end
  end

  describe '#user_personal_discounts(provider_id, user_id)' do
    it 'calls request on the client with expected params' do
      expect(platform_client).to receive(:request) do |params|
        expect(params[:url].to_s).to eq('platform/providers/0815/users/23/personal_discounts')
        result_with_index_data
      end

      expect(platform_client.user_personal_discounts('0815', '23', options))
        .to all(be_a(Ioki::Model::Platform::PersonalDiscount))
    end
  end

  describe '#user_personal_discount(provider_id, user_id, id)' do
    it 'calls request on the client with expected params' do
      expect(platform_client).to receive(:request) do |params|
        expect(params[:url].to_s).to eq('platform/providers/0815/users/23/personal_discounts/4711')
        [result_with_data, full_response]
      end

      expect(platform_client.user_personal_discount('0815', '23', '4711', options))
        .to be_a(Ioki::Model::Platform::PersonalDiscount)
    end
  end

  describe '#create_email_delivery(provider_id)' do
    it 'calls request on the client with expected params' do
      expect(platform_client).to receive(:request) do |params|
        expect(params[:url].to_s).to eq('platform/providers/0815/email_deliveries')
        [result_with_data, full_response]
      end

      email_delivery = Ioki::Model::Platform::EmailDelivery.new(delivery_context: 'standard', mime_message: 'content')
      expect(platform_client.create_email_delivery('0815', email_delivery, options))
        .to be_a(Ioki::Model::Platform::EmailDelivery)
    end
  end

  describe '#drt_area(product_id)' do
    it 'calls request on the client with expected params' do
      expect(platform_client).to receive(:request) do |params|
        expect(params[:url].to_s).to eq('platform/products/0815/drt_area')
        [result_with_data, full_response]
      end

      expect(platform_client.drt_area('0815', options))
        .to be_a(Ioki::Model::Platform::Area)
    end
  end

  describe '#intermodal_area(product_id)' do
    it 'calls request on the client with expected params' do
      expect(platform_client).to receive(:request) do |params|
        expect(params[:url].to_s).to eq('platform/products/0815/intermodal_area')
        [result_with_data, full_response]
      end

      expect(platform_client.intermodal_area('0815', options))
        .to be_a(Ioki::Model::Platform::Area)
    end
  end

  describe '#fleet_state' do
    it 'calls request on the client with expected params' do
      expect(platform_client).to receive(:request) do |params|
        expect(params[:url].to_s).to eq('platform/fleet_state')
        [result_with_data, full_response]
      end

      expect(platform_client.fleet_state(options)).to be_a Ioki::Model::Platform::FleetState
    end

    it 'lists the vehicles as the fleet state serializes them, with their product' do
      expect(platform_client).to receive(:request) do
        [{ 'data' => { 'vehicles' => [{ 'id' => 'veh_1', 'product_id' => 'prd_1' }] } }, full_response]
      end

      vehicle = platform_client.fleet_state(params: { vehicle_ids: 'veh_1' }).vehicles.first

      expect(vehicle).to be_a(Ioki::Model::Platform::FleetState::Vehicle)
      expect(vehicle.product_id).to eq('prd_1')
    end
  end

  describe '#hardware_integration_assets(provider_id)' do
    it 'calls request on the client with expected params' do
      expect(platform_client).to receive(:request) do |params|
        expect(params[:url].to_s).to eq('platform/providers/0815/hardware_integration/assets')
        result_with_index_data
      end

      expect(platform_client.hardware_integration_assets('0815', options))
        .to all(be_a(Ioki::Model::Platform::HardwareIntegration::Asset))
    end
  end

  describe '#hardware_integration_asset(provider_id, id)' do
    it 'calls request on the client with expected params' do
      expect(platform_client).to receive(:request) do |params|
        expect(params[:url].to_s).to eq('platform/providers/0815/hardware_integration/assets/4711')
        [result_with_data, full_response]
      end

      expect(platform_client.hardware_integration_asset('0815', '4711', options))
        .to be_a(Ioki::Model::Platform::HardwareIntegration::Asset)
    end
  end

  describe '#create_hardware_integration_state_change_request(provider_id, asset_id, state_change_request)' do
    let(:state_change_request) do
      Ioki::Model::Platform::HardwareIntegration::StateChangeRequest.new(requested_state: 'platform_api')
    end

    it 'calls request on the client with expected params' do
      expect(platform_client).to receive(:request) do |params|
        expect(params[:url].to_s).to eq('platform/providers/0815/hardware_integration/assets/4711/state_change_request')
        expect(params[:method]).to eq(:post)
        expect(params[:body]).to eq(data: { requested_state: 'platform_api' })
        [result_with_data, full_response]
      end

      expect(platform_client.create_hardware_integration_state_change_request('0815', '4711', state_change_request))
        .to be_a(Ioki::Model::Platform::HardwareIntegration::Asset)
    end
  end

  describe '#create_hardware_integration_event(provider_id, asset_id, event)' do
    let(:event) do
      Ioki::Model::Platform::HardwareIntegration::Event.new(
        event_type: 'asset_update',
        event_data: Ioki::Model::Platform::HardwareIntegration::EventData::AssetUpdate.new(
          sds_state:                  'ready',
          sds_telemetry_active:       true,
          sds_door_control_available: false
        )
      )
    end

    it 'calls request on the client with expected params, with the event data type triebwerk accepts on create' do
      expect(platform_client).to receive(:request) do |params|
        expect(params[:url].to_s).to eq('platform/providers/0815/hardware_integration/assets/4711/events')
        expect(params[:method]).to eq(:post)
        expect(params[:body]).to eq(
          data: {
            event_type: 'asset_update',
            event_data: {
              type:                       'event_data/asset_update',
              sds_state:                  'ready',
              sds_telemetry_active:       true,
              sds_door_control_available: false
            }
          }
        )
        [result_with_data, full_response]
      end

      expect(platform_client.create_hardware_integration_event('0815', '4711', event))
        .to be_a(Ioki::Model::Platform::HardwareIntegration::Event)
    end
  end

  describe '#create_vehicle_position(vehicle_id, vehicle_position)' do
    let(:vehicle_position) do
      Ioki::Model::Platform::VehiclePosition.new(lat: 52.5, lng: 13.4, recorded_at: '2026-11-13T10:00:00Z')
    end

    it 'calls request on the client with expected params' do
      expect(platform_client).to receive(:request) do |params|
        expect(params[:url].to_s).to eq('platform/vehicles/4711/positions')
        expect(params[:method]).to eq(:post)
        expect(params[:body]).to eq(data: { lat: 52.5, lng: 13.4, recorded_at: '2026-11-13T10:00:00+00:00' })
        [nil, full_response]
      end

      platform_client.create_vehicle_position('4711', vehicle_position)
    end

    # triebwerk answers with `head :created`, whose content type follows the request's Accept header, which
    # ioki-ruby sets to JSON
    it 'returns nil for the empty 201 triebwerk answers with' do
      client = Ioki::Client.new(Ioki::Configuration.new(api_base_url: 'https://app.io.ki/api/'), described_class)
      stub_request(:post, 'https://app.io.ki/api/platform/vehicles/4711/positions')
        .to_return(status: 201, body: '', headers: { 'Content-Type' => 'application/json; charset=utf-8' })

      expect(client.create_vehicle_position('4711', vehicle_position)).to be_nil
    end
  end

  describe '#line_servings(product_id, task_list_id)' do
    it 'calls request on the client with expected params' do
      expect(platform_client).to receive(:request) do |params|
        expect(params[:url].to_s).to eq('platform/products/0815/task_lists/0815/line_servings')
        result_with_index_data
      end

      expect(platform_client.line_servings('0815', '0815', options))
        .to all(be_a(Ioki::Model::Platform::LineServing))
    end
  end

  describe '#line_serving(product_id, task_list_id, line_serving_id)' do
    it 'calls request on the client with expected params' do
      expect(platform_client).to receive(:request) do |params|
        expect(params[:url].to_s).to eq('platform/products/0815/task_lists/0815/line_servings/4711')
        [result_with_data, full_response]
      end

      expect(platform_client.line_serving('0815', '0815', '4711', options))
        .to be_a(Ioki::Model::Platform::LineServing)
    end
  end

  describe '#create_line_serving(product_id, task_list_id, line_serving)' do
    let(:line_serving) { Ioki::Model::Platform::LineServing.new({ id: '4711' }) }

    it 'calls request on the client with expected params' do
      expect(platform_client).to receive(:request) do |params|
        expect(params[:url].to_s).to eq('platform/products/0815/task_lists/0815/line_servings')
        expect(params[:method]).to eq(:post)
        [result_with_data, full_response]
      end

      expect(platform_client.create_line_serving('0815', '0815', line_serving, options))
        .to be_a(Ioki::Model::Platform::LineServing)
    end
  end

  describe '#delete_line_serving(product_id, task_list_id, line_serving_id)' do
    it 'calls request on the client with expected params' do
      expect(platform_client).to receive(:request) do |params|
        expect(params[:url].to_s).to eq('platform/products/0815/task_lists/0815/line_servings/4711')
        expect(params[:method]).to eq(:delete)
        result_with_data
      end

      expect(platform_client.delete_line_serving('0815', '0815', '4711', options))
        .to be_a(Ioki::Model::Platform::LineServing)
    end
  end

  describe '#update_line_serving(product_id, task_list_id, line_serving_id, line_serving)' do
    let(:line_serving) { Ioki::Model::Platform::LineServing.new({ id: '4711' }) }
    it 'calls request on the client with expected params' do
      expect(platform_client).to receive(:request) do |params|
        expect(params[:url].to_s).to eq('platform/products/0815/task_lists/0815/line_servings/4711')
        expect(params[:method]).to eq(:patch)
        [result_with_data, full_response]
      end

      expect(platform_client.update_line_serving('0815', '0815', '4711', line_serving, options))
        .to be_a(Ioki::Model::Platform::LineServing)
    end
  end

  describe '#line_legs(product_id, line_id)' do
    it 'calls request on the client with expected params' do
      expect(platform_client).to receive(:request) do |params|
        expect(params[:url].to_s).to eq('platform/products/0815/lines/0815/line_legs')
        result_with_index_data
      end

      expect(platform_client.line_legs('0815', '0815', options))
        .to all(be_a(Ioki::Model::Platform::LineLeg))
    end
  end

  describe '#line_leg(product_id, line_id, line_leg_id)' do
    it 'calls request on the client with expected params' do
      expect(platform_client).to receive(:request) do |params|
        expect(params[:url].to_s).to eq('platform/products/0815/lines/0815/line_legs/4711')
        [result_with_data, full_response]
      end

      expect(platform_client.line_leg('0815', '0815', '4711', options))
        .to be_a(Ioki::Model::Platform::LineLeg)
    end
  end

  describe '#create_line_leg(product_id, line_id, line_leg)' do
    let(:line_leg) { Ioki::Model::Platform::LineLeg.new({ id: '4711' }) }

    it 'calls request on the client with expected params' do
      expect(platform_client).to receive(:request) do |params|
        expect(params[:url].to_s).to eq('platform/products/0815/lines/0815/line_legs')
        expect(params[:method]).to eq(:post)
        [result_with_data, full_response]
      end

      expect(platform_client.create_line_leg('0815', '0815', line_leg, options))
        .to be_a(Ioki::Model::Platform::LineLeg)
    end
  end

  describe '#delete_line_leg(product_id, line_id, line_leg_id)' do
    it 'calls request on the client with expected params' do
      expect(platform_client).to receive(:request) do |params|
        expect(params[:url].to_s).to eq('platform/products/0815/lines/0815/line_legs/4711')
        expect(params[:method]).to eq(:delete)
        result_with_data
      end

      expect(platform_client.delete_line_leg('0815', '0815', '4711', options))
        .to be_a(Ioki::Model::Platform::LineLeg)
    end
  end

  describe '#update_line_leg(product_id, line_id, line_leg_id, line_leg)' do
    let(:line_leg) { Ioki::Model::Platform::LineLeg.new({ id: '4711' }) }
    it 'calls request on the client with expected params' do
      expect(platform_client).to receive(:request) do |params|
        expect(params[:url].to_s).to eq('platform/products/0815/lines/0815/line_legs/4711')
        expect(params[:method]).to eq(:patch)
        [result_with_data, full_response]
      end

      expect(platform_client.update_line_leg('0815', '0815', '4711', line_leg, options))
        .to be_a(Ioki::Model::Platform::LineLeg)
    end
  end
end
