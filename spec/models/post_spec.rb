require 'rails_helper'

RSpec.describe Post, type: :model do
  describe 'バリデーション' do
    it 'title、contentsがあれば有効な状態であること' do
      post = build(:post)
      expect(post).to be_valid
    end

    it 'titleがなければ無効な状態であること' do
      post = build(:post, title: nil)
      expect(post).to be_invalid
      expect(post.errors[:title]).to include("can't be blank")
    end

    # その他、以下のようなテストケースがあるとよい
    # titleが空文字列なら無効
    # contentがなければ無効
    # contentが空文字列なら無効
  end
end