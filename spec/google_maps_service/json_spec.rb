require "spec_helper"

describe GoogleMapsService::Json do
  describe ".parse" do
    it "should symbolize hash keys at every level" do
      body = GoogleMapsService::Json.parse('{"status":"OK","results":[{"place_id":"abc"}]}')
      expect(body).to eq(status: "OK", results: [{place_id: "abc"}])
    end
  end

  describe ".generate" do
    it "should serialize an object to a JSON document" do
      json = GoogleMapsService::Json.generate({origin: {address: "South Brisbane, QLD, AU"}})
      expect(json).to eq('{"origin":{"address":"South Brisbane, QLD, AU"}}')
    end
  end
end
