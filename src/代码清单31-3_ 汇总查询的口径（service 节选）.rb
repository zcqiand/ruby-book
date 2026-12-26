    # 汇总查询：tenant + 可选 categoryCode（ALL = 不过滤）+ 可选 commissionDate 前后界
    # （YYYY-MM-DD 字典序 = 日期序，null 视作无界）；排序 commissionDate DESC, commissionCode
    def summary_scope(category_code, date_from, date_to)
      scope = SampleReceipt.where(tenant_id: @tenant_id)
      cat = category_of(category_code)
      scope = scope.where(category_code: cat) unless cat == CATEGORY_ALL
      scope = scope.where('commission_date >= ?', date_from.to_s) if date_from.present?
      scope = scope.where('commission_date <= ?', date_to.to_s) if date_to.present?
      scope.order(commission_date: :desc, commission_code: :asc)
    end