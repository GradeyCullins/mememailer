module Admin
  class MemesController < BaseController
    def index
      @memes = Meme.order(created_at: :desc)
    end

    def new
      @meme = Meme.new
    end

    def create
      @meme = Meme.new(meme_params)

      if @meme.save
        redirect_to admin_memes_path, notice: "Meme uploaded."
      else
        render :new, status: :unprocessable_entity
      end
    end

    def destroy
      meme = Meme.find(params[:id])
      meme.destroy!
      redirect_to admin_memes_path, notice: "Deleted."
    end

    private

    def meme_params
      params.require(:meme).permit(:title, :alt_text, :image)
    end
  end
end
