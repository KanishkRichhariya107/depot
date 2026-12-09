module PageHitCounter
  extend ActiveSupport::Concern
  HITS = Hash.new(0)
  included do
    before_action :update_page_count, if: -> { request.get? && request.format.html? }
  end

  private
    def update_page_count
      HITS[request.path] += 1
      @page_hits = HITS[request.path]
    end  
end