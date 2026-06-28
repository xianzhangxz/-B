CREATE TABLE IF NOT EXISTS `research_credit` (
  `Id` int unsigned NOT NULL AUTO_INCREMENT,
  `CreditName` varchar(100) DEFAULT NULL,
  `CreditType` varchar(64) DEFAULT NULL,
  `Owner` varchar(64) DEFAULT NULL,
  `Score` decimal(10,2) DEFAULT NULL,
  `CreditDate` datetime DEFAULT NULL,
  `Remark` varchar(255) DEFAULT NULL,
  `CreateBy` varchar(64) DEFAULT NULL,
  `UpdateBy` varchar(64) DEFAULT NULL,
  `CreateTime` datetime DEFAULT NULL,
  `UpdateTime` datetime DEFAULT NULL,
  `DeleteTime` datetime DEFAULT NULL,
  PRIMARY KEY (`Id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

UPDATE `sys_menus`
SET `permission` = 'research:credit:list',
    `component` = '/research/credit/index'
WHERE `menu_id` = 57;

INSERT INTO `sys_menus`
(`menu_name`, `title`, `parent_id`, `sort`, `icon`, `path`, `component`, `is_frame`, `is_link`, `menu_type`, `is_hide`, `is_keep_alive`, `is_affix`, `permission`, `status`, `create_by`, `update_by`, `remark`, `create_time`, `update_time`, `delete_time`)
SELECT 'Add Research Credit', NULL, 57, 1, '', '', '', '0', NULL, 'F', '0', '0', '0', 'research:credit:add', '0', 'codex', NULL, NULL, NOW(), NULL, NULL
WHERE NOT EXISTS (SELECT 1 FROM sys_menus WHERE permission = 'research:credit:add');

INSERT INTO `sys_menus`
(`menu_name`, `title`, `parent_id`, `sort`, `icon`, `path`, `component`, `is_frame`, `is_link`, `menu_type`, `is_hide`, `is_keep_alive`, `is_affix`, `permission`, `status`, `create_by`, `update_by`, `remark`, `create_time`, `update_time`, `delete_time`)
SELECT 'Edit Research Credit', NULL, 57, 2, '', '', '', '0', NULL, 'F', '0', '0', '0', 'research:credit:edit', '0', 'codex', NULL, NULL, NOW(), NULL, NULL
WHERE NOT EXISTS (SELECT 1 FROM sys_menus WHERE permission = 'research:credit:edit');

INSERT INTO `sys_menus`
(`menu_name`, `title`, `parent_id`, `sort`, `icon`, `path`, `component`, `is_frame`, `is_link`, `menu_type`, `is_hide`, `is_keep_alive`, `is_affix`, `permission`, `status`, `create_by`, `update_by`, `remark`, `create_time`, `update_time`, `delete_time`)
SELECT 'Delete Research Credit', NULL, 57, 3, '', '', '', '0', NULL, 'F', '0', '0', '0', 'research:credit:delete', '0', 'codex', NULL, NULL, NOW(), NULL, NULL
WHERE NOT EXISTS (SELECT 1 FROM sys_menus WHERE permission = 'research:credit:delete');

INSERT INTO `sys_menus`
(`menu_name`, `title`, `parent_id`, `sort`, `icon`, `path`, `component`, `is_frame`, `is_link`, `menu_type`, `is_hide`, `is_keep_alive`, `is_affix`, `permission`, `status`, `create_by`, `update_by`, `remark`, `create_time`, `update_time`, `delete_time`)
SELECT 'Export Research Credit', NULL, 57, 4, '', '', '', '0', NULL, 'F', '0', '0', '0', 'research:credit:export', '0', 'codex', NULL, NULL, NOW(), NULL, NULL
WHERE NOT EXISTS (SELECT 1 FROM sys_menus WHERE permission = 'research:credit:export');

INSERT INTO `sys_role_menus` (`role_id`, `menu_id`, `role_name`)
SELECT 1, m.menu_id, 'admin'
FROM sys_menus m
WHERE m.permission IN (
  'research:credit:list', 'research:credit:add', 'research:credit:edit', 'research:credit:delete', 'research:credit:export'
)
AND NOT EXISTS (
  SELECT 1 FROM sys_role_menus rm WHERE rm.role_id = 1 AND rm.menu_id = m.menu_id
);
