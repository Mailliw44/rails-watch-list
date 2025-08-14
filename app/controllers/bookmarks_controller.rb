class BookmarksController < ApplicationController

  def new
    @bookmarks = Bookmark.new
  end

  def destroy
    @bookmarks = Bookmark.find(params[:id])
    @bookmark.destroy
    redirect_to bookmark_path, status: :see_other# pourrefresh de la page refasse la requête DELETE.
  end

  def create
    if @bookmarks.save!
      redirect_to bookmark_path(bookmark)
    else
      render :new
    end
  end
end
