class TweetsController < ApplicationController
  before_action :set_tweet, only: %i[ show edit update destroy ]

  # GET /tweets or /tweets.json
  def index
    @tweets = Tweet.order(created_at: :desc)
    @tweet = Tweet.new
  end

  # GET /tweets/1 or /tweets/1.json
  def show
  end

  # GET /tweets/new
  def new
    @tweet = Tweet.new
  end

  # GET /tweets/1/edit
  def edit
  end

  # POST /tweets or /tweets.json
  def create
    @tweet = Tweet.new(tweet_params)

    if @tweet.save
      respond_to do |format|
        format.turbo_stream  # ← এর মানে: edit.turbo_stream.erb চালাও
        format.html { redirect_to tweets_path, notice: "Tweet was successfully created." }
      end
    else
      respond_to do |format|
        format.turbo_stream {
          render turbo_stream: turbo_stream.replace("new_tweet", partial: "tweets/form", locals: { tweet: @tweet })
        }
        format.html { render :index, status: :unprocessable_entity }
      end
    end
  end

  # PATCH/PUT /tweets/1 or /tweets/1.json
  def update
    respond_to do |format|
      if @tweet.update(tweet_params)
        # Turbo request হলে এর মাধ্যমে Turbo Stream রেন্ডার হবে
        format.turbo_stream
        format.html { redirect_to tweets_path, notice: "Tweet was successfully updated." }
        # format.json { render :'tweets/index', status: :ok, location: @tweet }
      else
        format.turbo_stream { render :edit, status: :unprocessable_entity}
        format.html { render :edit, status: :unprocessable_entity }
        # format.json { render json: @tweet.errors, status: :unprocessable_entity }
      end
    end
  end

  # DELETE /tweets/1 or /tweets/1.json
  def destroy
    @tweet.destroy!

    respond_to do |format|
      # Turbo stream রিকোয়েস্ট হলে কিছুই রেন্ডার না করেও কাজ করবে
      format.turbo_stream
      format.html { redirect_to tweets_path }
    end
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_tweet
      @tweet = Tweet.find(params[:id])
    end

    # Only allow a list of trusted parameters through.
    def tweet_params
      params.require(:tweet).permit(:body)
    end
end
