# frozen_string_literal: true

# 全局自然人用户（DB-First：schema SSOT = shared drizzle public.sys_user，禁 migrate）。
class SysUser < ApplicationRecord
  self.table_name = 'sys_user'

  has_many :tenant_members, foreign_key: :user_id, primary_key: :id