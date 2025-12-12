require 'rails_helper'

RSpec.describe "Votes", type: :request do
  context 'when not logged in' do
    describe "GET /index" do
      it "returns http unauthorized" do
      end
    end

    describe "POST /create" do
      it "returns http unauthorized" do
      end
    end
  end

  context 'when logged in' do
    describe "GET /index" do
      it "returns http success" do
      end

      it "shows list of available candidates" do
      end
    end

    describe "POST /create" do
      it "returns http success" do
      end

      it "casts a vote for the candidate" do
      end

      context 'if user has already voted' do
        it "returns http forbidden" do
        end

        it "does not cast a vote for the candidate" do
        end
      end

      context 'on error' do
        it "returns http bad request" do
        end
      end
    end
  end
end
