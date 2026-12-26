    COLUMNS = [
      { key: 'commissionCode', label: '委托编号' }, { key: 'categoryCode', label: '报告类别' },
      { key: 'projectName', label: '工程名称' }, { key: 'flowStatus', label: '流程状态' },
      { key: 'result', label: '结论' }, { key: 'reportCode', label: '报告编号' }
    ].freeze

    def initialize(tenant_id)
      @tenant_id = tenant_id
    end

    def report_summary(category_code, date_from, date_to)
      rows = summary_scope(category_code, date_from, date_to)
      {
        summary_name: "报告汇总（#{category_of(category_code)}）",
        columns: COLUMNS,
        rows: rows.map { |r| render_row(r) }
      }
    end