require "rails_helper"

RSpec.describe User, type: :model do
  context "account を指定しているとき" do
    it "ユーザーが作られる" do
      user = User.new(name: "test_name", account: "test_account", email: "test@example.com")
      expect(user.valid?).to eq true
    end
  end

  context "account を指定していないとき" do
    it "ユーザーが作られない" do
      user = User.new(name: "test_name", email: "test@example.com")
      expect(user.valid?).to eq false
    end
  end

  context "すでに同じ名前の account が存在しているとき" do
    it "ユーザーが作られない" do
      User.create!(name: "existing", account: "test_account", email: "existing@example.com")
      user = User.new(name: "test_name", account: "test_account", email: "test@example.com")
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
