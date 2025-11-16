FactoryBot.define do
  factory :post do
    title { "投稿タイトル #{Faker::Lorem.sentence(word_count:3)}" }
    content { "投稿内容 #{Faker::Lorem.paragraph(sentence_count:5)}" }
  end
end