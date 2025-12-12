require 'rails_helper'

RSpec.describe "Candidates", type: :request do
  context 'when not logged in' do
    describe "POST /create" do
      it "returns http unauthorized" do
      end
    end
  end

  context 'when logged in' do
    describe "POST /create" do
      it "returns http success" do
      end

      it "creates a new candidate" do
      end

      it "automatically casts a vote for that candidate" do
      end

      it "does not create a new candidate if candidate with same name exists" do
      end

      context 'if user has already written in' do
        it "returns http forbidden" do
        end

        it "does not create a new candidate" do
        end
      end

      context 'if candidate max limit has been reached' do
        it "returns http forbidden" do
          # max 10
        end

        it "does not create a new candidate" do
        end
      end

      context 'on error' do
        it "returns http bad request" do
        end
      end
    end
  end
end
