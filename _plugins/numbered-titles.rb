# frozen_string_literal: true

# "1753. 최단경로"처럼 숫자로 시작하는 제목이 번호 목록으로 바뀌는 것을 막습니다.
# (숫자와 점 뒤의 공백을 줄바꿈 없는 공백으로 바꿉니다. 화면에서는 똑같이 보입니다.)
Jekyll::Hooks.register :site, :post_read do |site|
  site.posts.docs.each do |post|
    post.data["title"] = post.data["title"].to_s.sub(/\A(\d+\.)[ \t]+/, "\\1\u00A0")
  end
end
