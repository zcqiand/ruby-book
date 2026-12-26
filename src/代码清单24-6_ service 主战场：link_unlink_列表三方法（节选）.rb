    def link_object_standard(body)
      require_non_blank!(body['inspectionObjectCode'], body['inspectionStandardCode'],
                         body['role'])
      upsert!(InspectionObjectStandard,
              { inspection_object_code: body['inspectionObjectCode'],
                inspection_standard_code: body['inspectionStandardCode'],
                role: body['role'] },
              { remark: body['remark'] })
    end

    def unlink_object_standard(object_code, standard_code, role)
      InspectionObjectStandard.find_by(
        inspection_object_code: object_code, inspection_standard_code: standard_code, role: role
      )&.destroy!
    end

    def list_object_standard_links(object_code, role)
      scope = filter(InspectionObjectStandard.all, inspection_object_code: object_code)
      scope = scope.where(role: role) if present?(role)
      scope.map do |e|
        { inspection_object_code: e.inspection_object_code,
          inspection_standard_code: e.inspection_standard_code, role: e.role,
          remark: e.remark }
      end
    end