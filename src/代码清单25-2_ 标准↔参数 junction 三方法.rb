  # === standard ↔ parameter ===

  def link_standard_parameter(body)
    require_non_blank!(body['inspectionStandardCode'], body['inspectionParameterCode'])
    upsert!(InspectionStandardParameter,
            { inspection_standard_code: body['inspectionStandardCode'],
              inspection_parameter_code: body['inspectionParameterCode'] }, {})
  end

  def unlink_standard_parameter(body)
    InspectionStandardParameter.find_by(
      inspection_standard_code: body['inspectionStandardCode'],
      inspection_parameter_code: body['inspectionParameterCode']
    )&.destroy!
  end

  def list_standard_parameter_links(standard_code, parameter_code)
    scope = filter(InspectionStandardParameter.all, inspection_standard_code: standard_code)
    scope = filter(scope, inspection_parameter_code: parameter_code)
    scope.map do |e|
      { inspection_standard_code: e.inspection_standard_code,
        inspection_parameter_code: e.inspection_parameter_code }
    end
  end