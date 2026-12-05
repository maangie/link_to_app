require "application_system_test_case"

# ブラウザで「更新」リンクを押し、#result だけが書き換わることを確かめるテスト。
class AjaxUpdateTest < ApplicationSystemTestCase
  # 更新リンクを押すと、ページを移動せずに #result の時刻だけが新しくなることを確かめる。
  #
  # 戻り値:: なし
  test "更新リンクを押すと #result だけが書き換わる" do
    travel_to Time.zone.local(2026, 1, 1, 9, 0, 0)
    visit ajax_index_url
    first_time = find("div", text: /\A現在時刻: /, match: :first).text

    travel_to Time.zone.local(2026, 12, 31, 23, 59, 59)
    click_on "更新"

    assert_selector "#result", text: "現在時刻: #{Time.now}"
    assert_selector "div", text: first_time, match: :first
    assert_current_path ajax_index_path
  ensure
    travel_back
  end
end
