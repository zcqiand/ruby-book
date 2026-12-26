    def list(keyword: nil, status: nil)
      scope = Contract.where(tenant_id: @tenant_id)
      scope = filter_keyword(scope, keyword)
      scope = scope.where(status: status) if status
      scope.order(updated_at: :desc, contract_code: :asc).map { |e| dto(e) }
    end

    # ...（get、create、update、delete 从略）

    private

    # ...（status_of、apply_update 从略）

    def filter_keyword(scope, keyword)
      keyword = keyword.to_s
      return scope if keyword.empty?

      like = "%#{keyword.downcase}%"
      scope.where('(LOWER(contract_code) LIKE :k OR LOWER(project_name) LIKE :k)', k: like)
    end