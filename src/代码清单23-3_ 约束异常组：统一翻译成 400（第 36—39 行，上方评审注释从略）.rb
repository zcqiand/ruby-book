  rescue_from ActiveRecord::RecordInvalid, ActiveRecord::InvalidForeignKey,
              ActiveRecord::NotNullViolation, ActiveRecord::RecordNotUnique do |e|
    render_error(:bad_request, 'BAD_REQUEST', "constraint violation: #{e.message}")
  end