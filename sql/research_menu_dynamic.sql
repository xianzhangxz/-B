-- 科研管理菜单（数据库动态路由）初始化脚本
-- 适用表：sys_menus / sys_role_menus
-- 执行前请备份数据库；执行后建议重新登录系统

-- 1) 创建“科研管理”目录
INSERT INTO sys_menus
(
    menu_name, title, parent_id, sort, icon, path, component,
    is_frame, is_link, menu_type, is_hide, is_keep_alive, is_affix,
    permission, status, create_by, create_time, remark, delete_time
)
SELECT
    '科研管理', '科研管理', 0, 90, 'el-icon-collection', '/research', 'Layout',
    '0', '', 'M', '0', '1', '0',
    '', 0, 'admin', NOW(), '科研管理目录', NULL
WHERE NOT EXISTS (
    SELECT 1 FROM sys_menus WHERE path = '/research' AND menu_type = 'M' AND delete_time IS NULL
);

-- 2) 创建“科研项目”菜单
INSERT INTO sys_menus
(
    menu_name, title, parent_id, sort, icon, path, component,
    is_frame, is_link, menu_type, is_hide, is_keep_alive, is_affix,
    permission, status, create_by, create_time, remark, delete_time
)
SELECT
    '科研项目', '科研项目',
    (SELECT menu_id FROM sys_menus WHERE path = '/research' AND menu_type = 'M' AND delete_time IS NULL ORDER BY menu_id DESC LIMIT 1),
    1, 'el-icon-folder-opened', '/research/project', 'research/project/index',
    '0', '', 'C', '0', '1', '0',
    'research:project:list', 0, 'admin', NOW(), '科研项目菜单', NULL
WHERE NOT EXISTS (
    SELECT 1 FROM sys_menus WHERE component = 'research/project/index' AND menu_type = 'C' AND delete_time IS NULL
);

-- 3) 创建“科研论文”菜单
INSERT INTO sys_menus
(
    menu_name, title, parent_id, sort, icon, path, component,
    is_frame, is_link, menu_type, is_hide, is_keep_alive, is_affix,
    permission, status, create_by, create_time, remark, delete_time
)
SELECT
    '科研论文', '科研论文',
    (SELECT menu_id FROM sys_menus WHERE path = '/research' AND menu_type = 'M' AND delete_time IS NULL ORDER BY menu_id DESC LIMIT 1),
    2, 'el-icon-document', '/research/paper', 'research/paper/index',
    '0', '', 'C', '0', '1', '0',
    'research:paper:list', 0, 'admin', NOW(), '科研论文菜单', NULL
WHERE NOT EXISTS (
    SELECT 1 FROM sys_menus WHERE component = 'research/paper/index' AND menu_type = 'C' AND delete_time IS NULL
);

-- 4) 项目按钮权限（F）
INSERT INTO sys_menus (menu_name, title, parent_id, sort, icon, path, component, is_frame, is_link, menu_type, is_hide, is_keep_alive, is_affix, permission, status, create_by, create_time, remark, delete_time)
SELECT '项目新增', '项目新增',
       (SELECT menu_id FROM sys_menus WHERE component = 'research/project/index' AND menu_type = 'C' AND delete_time IS NULL ORDER BY menu_id DESC LIMIT 1),
       1, '#', '', '', '0', '', 'F', '0', '0', '0', 'research:project:add', 0, 'admin', NOW(), '科研项目新增按钮', NULL
WHERE NOT EXISTS (SELECT 1 FROM sys_menus WHERE permission = 'research:project:add' AND delete_time IS NULL);

INSERT INTO sys_menus (menu_name, title, parent_id, sort, icon, path, component, is_frame, is_link, menu_type, is_hide, is_keep_alive, is_affix, permission, status, create_by, create_time, remark, delete_time)
SELECT '项目修改', '项目修改',
       (SELECT menu_id FROM sys_menus WHERE component = 'research/project/index' AND menu_type = 'C' AND delete_time IS NULL ORDER BY menu_id DESC LIMIT 1),
       2, '#', '', '', '0', '', 'F', '0', '0', '0', 'research:project:edit', 0, 'admin', NOW(), '科研项目修改按钮', NULL
WHERE NOT EXISTS (SELECT 1 FROM sys_menus WHERE permission = 'research:project:edit' AND delete_time IS NULL);

INSERT INTO sys_menus (menu_name, title, parent_id, sort, icon, path, component, is_frame, is_link, menu_type, is_hide, is_keep_alive, is_affix, permission, status, create_by, create_time, remark, delete_time)
SELECT '项目删除', '项目删除',
       (SELECT menu_id FROM sys_menus WHERE component = 'research/project/index' AND menu_type = 'C' AND delete_time IS NULL ORDER BY menu_id DESC LIMIT 1),
       3, '#', '', '', '0', '', 'F', '0', '0', '0', 'research:project:delete', 0, 'admin', NOW(), '科研项目删除按钮', NULL
WHERE NOT EXISTS (SELECT 1 FROM sys_menus WHERE permission = 'research:project:delete' AND delete_time IS NULL);

INSERT INTO sys_menus (menu_name, title, parent_id, sort, icon, path, component, is_frame, is_link, menu_type, is_hide, is_keep_alive, is_affix, permission, status, create_by, create_time, remark, delete_time)
SELECT '项目导出', '项目导出',
       (SELECT menu_id FROM sys_menus WHERE component = 'research/project/index' AND menu_type = 'C' AND delete_time IS NULL ORDER BY menu_id DESC LIMIT 1),
       4, '#', '', '', '0', '', 'F', '0', '0', '0', 'research:project:export', 0, 'admin', NOW(), '科研项目导出按钮', NULL
WHERE NOT EXISTS (SELECT 1 FROM sys_menus WHERE permission = 'research:project:export' AND delete_time IS NULL);

-- 5) 论文按钮权限（F）
INSERT INTO sys_menus (menu_name, title, parent_id, sort, icon, path, component, is_frame, is_link, menu_type, is_hide, is_keep_alive, is_affix, permission, status, create_by, create_time, remark, delete_time)
SELECT '论文新增', '论文新增',
       (SELECT menu_id FROM sys_menus WHERE component = 'research/paper/index' AND menu_type = 'C' AND delete_time IS NULL ORDER BY menu_id DESC LIMIT 1),
       1, '#', '', '', '0', '', 'F', '0', '0', '0', 'research:paper:add', 0, 'admin', NOW(), '科研论文新增按钮', NULL
WHERE NOT EXISTS (SELECT 1 FROM sys_menus WHERE permission = 'research:paper:add' AND delete_time IS NULL);

INSERT INTO sys_menus (menu_name, title, parent_id, sort, icon, path, component, is_frame, is_link, menu_type, is_hide, is_keep_alive, is_affix, permission, status, create_by, create_time, remark, delete_time)
SELECT '论文修改', '论文修改',
       (SELECT menu_id FROM sys_menus WHERE component = 'research/paper/index' AND menu_type = 'C' AND delete_time IS NULL ORDER BY menu_id DESC LIMIT 1),
       2, '#', '', '', '0', '', 'F', '0', '0', '0', 'research:paper:edit', 0, 'admin', NOW(), '科研论文修改按钮', NULL
WHERE NOT EXISTS (SELECT 1 FROM sys_menus WHERE permission = 'research:paper:edit' AND delete_time IS NULL);

INSERT INTO sys_menus (menu_name, title, parent_id, sort, icon, path, component, is_frame, is_link, menu_type, is_hide, is_keep_alive, is_affix, permission, status, create_by, create_time, remark, delete_time)
SELECT '论文删除', '论文删除',
       (SELECT menu_id FROM sys_menus WHERE component = 'research/paper/index' AND menu_type = 'C' AND delete_time IS NULL ORDER BY menu_id DESC LIMIT 1),
       3, '#', '', '', '0', '', 'F', '0', '0', '0', 'research:paper:delete', 0, 'admin', NOW(), '科研论文删除按钮', NULL
WHERE NOT EXISTS (SELECT 1 FROM sys_menus WHERE permission = 'research:paper:delete' AND delete_time IS NULL);

INSERT INTO sys_menus (menu_name, title, parent_id, sort, icon, path, component, is_frame, is_link, menu_type, is_hide, is_keep_alive, is_affix, permission, status, create_by, create_time, remark, delete_time)
SELECT '论文导出', '论文导出',
       (SELECT menu_id FROM sys_menus WHERE component = 'research/paper/index' AND menu_type = 'C' AND delete_time IS NULL ORDER BY menu_id DESC LIMIT 1),
       4, '#', '', '', '0', '', 'F', '0', '0', '0', 'research:paper:export', 0, 'admin', NOW(), '科研论文导出按钮', NULL
WHERE NOT EXISTS (SELECT 1 FROM sys_menus WHERE permission = 'research:paper:export' AND delete_time IS NULL);

-- 6) 授权给管理员角色（默认 role_id=1，可按需替换）
INSERT INTO sys_role_menus (role_id, menu_id)
SELECT 1, m.menu_id
FROM sys_menus m
WHERE m.delete_time IS NULL
  AND (
      m.path IN ('/research', '/research/project', '/research/paper')
      OR m.permission IN (
          'research:project:list', 'research:project:add', 'research:project:edit', 'research:project:delete', 'research:project:export',
          'research:paper:list', 'research:paper:add', 'research:paper:edit', 'research:paper:delete', 'research:paper:export'
      )
  )
  AND NOT EXISTS (
      SELECT 1 FROM sys_role_menus rm WHERE rm.role_id = 1 AND rm.menu_id = m.menu_id
  );
