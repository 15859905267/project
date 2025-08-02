-- =======================
-- 风险地图系统数据库初始化脚本
-- 要求：PostgreSQL + PostGIS扩展
-- =======================

-- 确保PostGIS扩展已安装
CREATE EXTENSION IF NOT EXISTS postgis;
CREATE EXTENSION IF NOT EXISTS postgis_topology;

-- 创建用户表
CREATE TABLE IF NOT EXISTS users (
    id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    password_hash VARCHAR(255) NOT NULL,
    role VARCHAR(20) DEFAULT 'user' CHECK (role IN ('user', 'admin')),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

-- 创建危险事件表
CREATE TABLE IF NOT EXISTS danger_events (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    description TEXT,
    type VARCHAR(50) NOT NULL, -- 事件类型：'fire', 'flood', 'earthquake', 'landslide', 'chemical', 'other'
    level INTEGER DEFAULT 1 CHECK (level BETWEEN 1 AND 5), -- 危险等级 1-5
    status VARCHAR(20) DEFAULT 'pending' CHECK (status IN ('pending', 'confirmed', 'resolved', 'rejected')),
    geom GEOMETRY(Point, 4326) NOT NULL, -- 空间位置 (WGS84坐标系)
    reporter_id INTEGER REFERENCES users(id) ON DELETE SET NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

-- 创建索引
-- 用户名唯一索引
CREATE UNIQUE INDEX IF NOT EXISTS idx_users_username ON users(username);

-- 危险事件空间索引（GIST）
CREATE INDEX IF NOT EXISTS idx_danger_events_geom ON danger_events USING GIST(geom);

-- 危险事件其他索引
CREATE INDEX IF NOT EXISTS idx_danger_events_type ON danger_events(type);
CREATE INDEX IF NOT EXISTS idx_danger_events_level ON danger_events(level);
CREATE INDEX IF NOT EXISTS idx_danger_events_status ON danger_events(status);
CREATE INDEX IF NOT EXISTS idx_danger_events_reporter ON danger_events(reporter_id);
CREATE INDEX IF NOT EXISTS idx_danger_events_created ON danger_events(created_at);

-- 创建更新时间触发器函数
CREATE OR REPLACE FUNCTION update_updated_at_column()
RETURNS TRIGGER AS $$
BEGIN
    NEW.updated_at = CURRENT_TIMESTAMP;
    RETURN NEW;
END;
$$ language 'plpgsql';

-- 为表添加自动更新 updated_at 字段的触发器
DROP TRIGGER IF EXISTS update_users_updated_at ON users;
CREATE TRIGGER update_users_updated_at
    BEFORE UPDATE ON users
    FOR EACH ROW
    EXECUTE FUNCTION update_updated_at_column();

DROP TRIGGER IF EXISTS update_danger_events_updated_at ON danger_events;
CREATE TRIGGER update_danger_events_updated_at
    BEFORE UPDATE ON danger_events
    FOR EACH ROW
    EXECUTE FUNCTION update_updated_at_column();

-- 插入默认管理员用户 (密码: admin123 的bcrypt哈希)
INSERT INTO users (username, password_hash, role) 
VALUES ('admin', '$2a$10$rOOjw8QXHM4y/Q4aGqWPJOoT0.9cXqVFQpwRoq/Kz1HE2LxJFt/Y6', 'admin')
ON CONFLICT (username) DO NOTHING;

-- 插入测试用户 (密码: user123 的bcrypt哈希)
INSERT INTO users (username, password_hash, role) 
VALUES ('testuser', '$2a$10$rOOjw8QXHM4y/Q4aGqWPJOcT0.9cXqVFQpwRoq/Kz1HE2LxJFt/Y6', 'user')
ON CONFLICT (username) DO NOTHING;

-- 插入示例危险事件数据
INSERT INTO danger_events (name, description, type, level, status, geom, reporter_id)
VALUES 
(
    '天安门广场火灾',
    '某建筑物发生小型火灾，已通知消防部门',
    'fire',
    2,
    'pending',
    ST_SetSRID(ST_MakePoint(116.3975, 39.9085), 4326), -- 天安门广场坐标
    1
),
(
    '朝阳公园洪水风险',
    '持续降雨导致公园内积水严重',
    'flood',
    3,
    'confirmed',
    ST_SetSRID(ST_MakePoint(116.4735, 39.9416), 4326), -- 朝阳公园坐标
    2
),
(
    '化学品泄漏事故',
    '某工厂发生轻微化学品泄漏',
    'chemical',
    4,
    'resolved',
    ST_SetSRID(ST_MakePoint(116.3290, 39.9055), 4326), -- 西城区坐标
    1
),
(
    '地质滑坡风险点',
    '山区发现地质不稳定区域',
    'landslide',
    3,
    'pending',
    ST_SetSRID(ST_MakePoint(116.5570, 40.0750), 4326), -- 怀柔山区坐标
    2
)
ON CONFLICT DO NOTHING;

-- 验证数据插入
SELECT 
    'Users' as table_name, 
    COUNT(*) as record_count 
FROM users
UNION ALL
SELECT 
    'Danger Events' as table_name, 
    COUNT(*) as record_count 
FROM danger_events;

-- 显示空间数据示例
SELECT 
    id,
    name,
    type,
    level,
    status,
    ST_AsText(geom) as location_wkt,
    ST_X(geom) as longitude,
    ST_Y(geom) as latitude
FROM danger_events
ORDER BY created_at;

COMMENT ON TABLE users IS '系统用户表';
COMMENT ON TABLE danger_events IS '危险事件表';
COMMENT ON COLUMN danger_events.geom IS '事件地理位置（WGS84坐标系）';
COMMENT ON COLUMN danger_events.level IS '危险等级：1=轻微，2=一般，3=较重，4=严重，5=特别严重';
COMMENT ON COLUMN danger_events.type IS '事件类型：fire=火灾，flood=洪水，earthquake=地震，landslide=滑坡，chemical=化学事故，other=其他';

-- 完成提示
SELECT '✅ 数据库初始化完成！' as status;