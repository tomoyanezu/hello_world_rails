require 'rails_helper'
RSpec.describe "Users", type: :request do
  describe "GET /users" do
    subject { get (users_path) }
    before { 3.times { FactoryBot.create(:user) } }
    it "ユーザー一覧を取得できる" do
      # 3.times { FactoryBot.create(:user) }

      # get users_path
      subject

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
    subject { get user_path(user_id) }

    context "指定したidのユーザーが存在する場合" do
      let(:user_id) { user.id }
      let(:user) { FactoryBot.create(:user) }
     it "指定したidのユーザーのレコードを取得できる" do
       subject

       res = JSON.parse(response.body)
       expect(res["account"]).to eq user.account
       expect(res["name"]).to eq user.name
       expect(res["email"]).to eq user.email

       expect(response).to have_http_status(200)
     end
    end

    context "指定したidのユーザーが存在しない場合" do
      let(:user_id) { 9999999999 }
      fit "指定したidのユーザーが見つからない" do
        subject
        expect(response).to have_http_status(:not_found)
      end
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
