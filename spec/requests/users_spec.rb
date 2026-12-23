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
    subject { post users_path, params: { user: user_params } }
    context "適切なパラメータを送信したとき" do
      let(:user_params) { { account: "test_account", name: "test_name", email: "test@example.com" } }
     it "ユーザーのレコードを作成できる" do
      expect { subject }.to change { User.count }.by(1)
      res = JSON.parse(response.body)
      expect(res["account"]).to eq user_params[:account]
      expect(res["name"]).to eq user_params[:name]
      expect(res["email"]).to eq user_params[:email]
      expect(response).to have_http_status(200)
     end
   end
    context "不適切なパラメータを送信したとき" do
      let(:user_params) { attributes_for(:user, account: nil) }
     it "ユーザーのレコードを作成できない" do
      expect { subject }.to change { User.count }.by(0)
      expect(response).to have_http_status(422)
     end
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
      it "指定したidのユーザーが見つからない" do
        subject
        expect(response).to have_http_status(:not_found)
      end
    end
  end

  describe "PUT /users/:id" do
    subject { put user_path(user_id), params: { user: update_params } }

    let(:update_params) { { account: Faker::Internet.unique.username, created_at: "2026-01-01" } }
    let(:user_id) { user.id }
    let(:user) { FactoryBot.create(:user) }

    it "任意のユーザーのレコードを更新できる" do
      expect { subject }.to change { user.reload.account }.from(user.account).to(update_params[:account])
      expect(user.reload.name).to eq user.name
      expect(user.reload.email).to eq user.email
      expect(user.reload.created_at).to eq user.created_at
      expect(response).to have_http_status(200)
    end
    end

  describe "DELETE /users/:id" do
    subject { delete(user_path(user_id)) }
    let(:user_id) { user.id }
    let!(:user) { create(:user) }


    fit "任意のユーザーのレコードを削除できる" do
      expect { subject }.to change { User.count }.by(-1)
    end
  end
end
