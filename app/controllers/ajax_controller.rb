# link_to で非同期に画面の一部を書き換える例を示すコントローラ。
# 元は remote: true と .js.erb で書いていたものを Turbo Stream で書き直している。
class AjaxController < ApplicationController
  # GET /ajax/index
  # 現在時刻と、それを書き換える「更新」リンクを表示する。
  #
  # 戻り値:: なし
  def index
  end

  # GET /ajax/unpanel
  # 現在時刻を求め、Turbo Stream で #result を書き換える。
  # Turbo Stream でないリクエストは一覧に戻す。
  #
  # 戻り値:: なし
  def unpanel
    @time = Time.now.to_s

    respond_to do |format|
      format.turbo_stream
      format.html { redirect_to ajax_index_path }
    end
  end
end
