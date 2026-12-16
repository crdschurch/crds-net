require 'paging-mister-hyde'

module CRDS
  class GeneratedPagePaginator < PagingMisterHyde::Paginator
    def decorate_page(numbered_page, type, page_num, total_pages, docs)
      if page_num > 1
        # The paginator rereads the template, which omits the generated page's metadata.
        numbered_page.data.merge!(page.data.reject { |key| cfg.key?(key) })
        numbered_page.data['title'] = "#{page.data['title']} | Page #{page_num}"
      end

      super
    end
  end
end
