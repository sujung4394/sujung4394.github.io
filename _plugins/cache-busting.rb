# frozen_string_literal: true

# CSS와 JS 주소 뒤에 빌드 시각을 붙여, 새로 배포하면 브라우저가 새 파일을 받게 합니다.
Jekyll::Hooks.register :site, :post_render do |site|
  version = site.time.to_i
  (site.pages + site.documents).each do |doc|
    next unless doc.output_ext == ".html" && doc.output

    doc.output = doc.output.gsub(%r{(/assets/(?:css|js)/[^"'?\s]+\.(?:css|js))(?=["'])}, "\\1?v=#{version}")
  end
end
