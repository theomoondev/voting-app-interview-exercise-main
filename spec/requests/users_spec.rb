require 'rails_helper'

RSpec.describe "Users", type: :request do
  context 'when not logged in' do
    describe "POST /login" do
      it "returns http success" do
      end

      context "if email already exists" do
        it "logs user in" do
        end
      end

      context "if email doesn't exist" do
        it "creates a new user" do
        end

        it "logs user in" do
          # stores user_id in session
        end
      end

      context "on error" do
        it "returns http bad request" do
        end
      end
    end

    describe "GET /logout" do
      it "does nothing" do
        # should be idempotent
      end
    end
  end

  context 'when logged in' do
    describe "POST /login" do
      it "returns http success" do
        # this is for simplicity; normally would want to force logout first
      end

      context "if email already exists" do
        it "logs user in" do
        end
      end

      context "if email doesn't exist" do
        it "creates a new user" do
        end

        it "logs user in" do
        end
      end

      context "on error" do
        it "returns http bad request" do
        end
      end
    end

    describe "GET /logout" do
      it "logs out user" do
        # deletes user_id from session
        # should be idempotent
      end
    end
  end
end
