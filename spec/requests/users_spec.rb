require 'rails_helper'
RSpec.describe "Users", type: :request do
  describe "GET /users" do
    subject { get (users_path) }
    before { 3.times { FactoryBot.create(:user) } }
    fit "ユーザー一覧を取得できる" do
      # 3.times { FactoryBot.create(:user) }

      # get users_path
      subject

      binding.pry
      res = JSON.parse(response.body)
      expect(res.length).to eq 3
      expect(res[0].keys).to eq [ "account", "name", "email" ]
      expect(response).to have_http_status(200)
    end
  end

  describe "POST /users" do
    it "ユーザーのレコードを作成できる" do
    end
  end

  describe "GET /users/:id" do
    it "任意のユーザーのレコードを取得できる" do
    end
  end

  describe "PUT /users/:id" do
    it "任意のユーザーのレコードを更新できる" do
    end
  end

  describe "DELETE /users/:id" do
    it "任意のユーザーのレコードを削除できる" do
    end
  end
end
