require 'rails_helper'

RSpec.describe "Posts", type: :request do
  describe "Get /posts (index)" do
    it "成功のレスポンスを返すこと" do
      get posts_path
      expect(response).to have_http_status(200)
    end

    it "投稿一覧が表示されること" do
      post1 = create(:post, title: "投稿1タイトル", content: "投稿1内容")
      post2 = create(:post, title: "投稿2タイトル", content: "投稿2内容")

      get posts_path
      expect(response.body).to include("投稿1タイトル")
      expect(response.body).to include("投稿2タイトル")
    end
  end

  describe "GET /posts/new (new)" do
    it "成功のレスポンスを返す" do
      get new_post_path
      expect(response).to have_http_status(200)
    end
  end

  describe "POST /posts (create)" do
    context "有効なパラメータの場合" do
      it "新しい投稿が作成される" do
        expect {
          post posts_path, params: { post: attributes_for(:post) }
        }.to change(Post, :count).by(1)
      end

      it "投稿後に投稿一覧ページにリダイレクトされる" do
        post posts_path, params: { post: attributes_for(:post) }
        expect(response).to redirect_to(posts_path)
      end
    end

    context "無効なパラメータの場合" do
      it "投稿が作成されない" do
        expect {
          post posts_path, params: { post: attributes_for(:post, title: nil) }
        }.not_to change(Post, :count)
      end

      it "newテンプレートが再表示される" do
        post posts_path, params: { post: attributes_for(:post, title: nil) }
        expect(response).to have_http_status(200)
      end
    end
  end

  describe "GET /posts/:id/edit (edit)" do
    let(:post_record) { create(:post) }

    it "成功のレスポンスを返す" do
      get edit_post_path(post_record)
      expect(response).to have_http_status(200)
    end
  end
end

# その他、各CRUD操作に対するテストケースにおいて、動作とリダイレクトの確認を行うとよい