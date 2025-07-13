class AddRetweetsCountToTweets < ActiveRecord::Migration[8.0]
  def change
    add_column :tweets, :retweets_count, :integer
  end
end
