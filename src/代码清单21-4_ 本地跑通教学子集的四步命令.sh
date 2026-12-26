# 1. 克隆仓库并切到本书锚定的版本
git clone https://github.com/zcqiand/lab-management-system-rails
cd lab-management-system-rails
git checkout v0.1.5-20261004

# 2. 准备环境变量：复制示例配置，把数据库指向你本机的 PostgreSQL 16
cp .env.example .env

# 3. 一键装配：装依赖（Bundler 读 Gemfile）、准备数据库（仓库自带脚本）
bin/setup

# 4. 启动服务（端口 5206 来自 .env 示例配置的 SERVER_PORT）
bin/rails server