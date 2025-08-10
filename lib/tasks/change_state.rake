namespace :change_state do
  desc "Articleのstateを変更"
  task :change_published => :environment do
    Article.publish_wait.where('published_at <= ?', Time.current).find_each do |article|
        article.published!
    end
  end
end
