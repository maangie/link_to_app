require "test_helper"

# AjaxController のテスト。
class AjaxControllerTest < ActionDispatch::IntegrationTest
  # 現在時刻と、Turbo Stream で更新するリンクが表示されることを確かめる。
  #
  # 戻り値:: なし
  test "現在時刻と更新リンクを表示する" do
    get ajax_index_url

    assert_response :success
    assert_select "#result", /\A現在時刻: /
    assert_select "a[href=?][data-turbo-stream=true]", ajax_unpanel_path, text: "更新"
  end

  # 更新リンクの応答が #result を現在時刻で書き換える Turbo Stream であることを確かめる。
  #
  # 戻り値:: なし
  test "更新すると Turbo Stream で #result を書き換える" do
    expected = nil

    travel_to Time.zone.local(2026, 12, 5, 12, 34, 56) do
      expected = "現在時刻: #{Time.now}"
      get ajax_unpanel_url, as: :turbo_stream
    end

    assert_response :success
    assert_equal "text/vnd.turbo-stream.html", response.media_type
    assert_select "turbo-stream[action=update][target=result] template", expected
  end

  # Turbo Stream でないリクエストは一覧に戻すことを確かめる。
  #
  # 戻り値:: なし
  test "HTML で更新を開くと一覧に戻す" do
    get ajax_unpanel_url

    assert_redirected_to ajax_index_url
  end
end
