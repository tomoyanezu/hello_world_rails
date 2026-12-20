require "rails_helper"

RSpec.describe User, type: :model do
  context "account を指定しているとき" do
    it "ユーザーが作られる" do
      user = FactoryBot.build(:user, account: "test_account")
      # user = User.new(name: "test_name", account: "test_account", email: "test@example.com")
      expect(user.valid?).to eq true
    end
  end

  context "account を指定していないとき" do
    it "ユーザーが作られない" do
      user = FactoryBot.build(:user, account: nil)
      # user = User.new(name: "test_name", email: "test@example.com")
      expect(user.valid?).to eq false
    end
  end

  context "すでに同じ名前の account が存在しているとき" do
    before { FactoryBot.create(:user, account: "test_account") }
    fit "ユーザーが作られない" do
      # FactoryBot.create(:user, account: "test_account")
      # user = User.new(name: "test_name", account: "test_account", email: "test@example.com")
      user = FactoryBot.build(:user, account: "test_account")
      expect(user.valid?).to eq false
    end
  end

  context "まだ同じ名前の account が存在しないとき" do
    it "ユーザーが作られる" do
      user = User.new(name: "test_name", account: "another_account", email: "test@example.com")
      expect(user.valid?).to eq true
    end
  end
end
