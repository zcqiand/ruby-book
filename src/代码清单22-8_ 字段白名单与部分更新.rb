    def entry_attrs(_kind, tenant_id, body, now)
      {
        tenant_id: tenant_id,
        code: body['code'],
        inspection_object_code: body['inspectionObjectCode'],
        name: body['name'],
        remark: body['remark'],
        sort_order: body['sortOrder'] || 0,
        created_at: now,
        updated_at: now
      }
    end

    # 镜像 applyUpdate：nil 字段跳过（部分更新），updated_at 恒刷新
    def apply_update(entity, body)
      entity.inspection_object_code = body['inspectionObjectCode'] if body['inspectionObjectCode']
      entity.name = body['name'] if body['name']
      entity.remark = body['remark'] if body['remark']
      entity.sort_order = body['sortOrder'] if body['sortOrder']
      entity.updated_at = ApplicationRecord.now_iso
    end