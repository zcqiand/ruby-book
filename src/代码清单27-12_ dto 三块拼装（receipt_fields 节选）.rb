    def dto(e)
      dto_commission(e).merge(dto_units(e)).merge(dto_flow(e))
    end

    # ...（dto_commission 委托八键、dto_units 单位二十键，从略）...

    def dto_flow(e)
      {
        judgment_basis: e.judgment_basis || [], testing_basis: e.testing_basis || [],
        test_parameters: e.test_parameters || [],
        flow_status: e.flow_status, flow_history: e.flow_history || [],
        last_submitted_by: e.last_submitted_by, assignee_id: e.assignee_id,
        assignee_name: e.assignee_name, planned_test_date: e.planned_test_date,
        report_code: e.report_code, report_date: e.report_date,
        conclusion: e.conclusion, result: e.result,
        issued_at: e.issued_at&.iso8601, tenant_id: e.tenant_id,
        created_at: e.created_at, updated_at: e.updated_at
      }
    end