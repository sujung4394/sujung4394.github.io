# frozen_string_literal: true

# 글 목록의 미리보기를 만듭니다.
# "문제" 같은 제목과 링크만 있는 줄은 건너뛰고, 처음 나오는 설명을 사용합니다.
# 글의 front matter에 excerpt를 직접 적으면 그 내용이 우선합니다.
module PostExcerpt
  CODE_BLOCK = /^ {0,3}(```|~~~).*?^ {0,3}\1[^\n]*$/m
  LIST_MARK = /\A([-*+]|\d+\.)\s+/
  SKIP = /\A(#|!\[|<|\||>|\{|---|\*\*\*)/
  LINK_ONLY = /\A\[[^\]]*\]\([^)]*\)\z/

  def self.find(content)
    lines = content.gsub(CODE_BLOCK, "").lines.map(&:strip)
    start = lines.index do |line|
      text = line.sub(LIST_MARK, "")
      !text.empty? && !text.match?(SKIP) && !text.match?(LINK_ONLY)
    end
    return if start.nil?

    # 여러 줄로 쓴 문단은 한 문단으로 이어 붙입니다.
    rest = lines[(start + 1)..].take_while do |line|
      !line.empty? && !line.match?(SKIP) && !line.match?(LIST_MARK)
    end
    text = [lines[start].sub(LIST_MARK, ""), *rest].join(" ")

    # |N-M| 같은 식이 표로 바뀌지 않게 합니다.
    text.gsub(/(?<!\\)\|/, "\\|")
  end
end

Jekyll::Hooks.register :site, :post_read do |site|
  site.posts.docs.each do |post|
    next if post.data["excerpt"].is_a?(String)

    text = PostExcerpt.find(post.content)
    post.data["excerpt"] = text if text
  end
end
