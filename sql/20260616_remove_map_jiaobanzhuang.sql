DELETE rm
FROM sys_role_menus rm
JOIN sys_menus m ON rm.menu_id = m.menu_id
WHERE m.menu_id IN (44, 53)
   OR m.parent_id IN (44, 53)
   OR m.path IN ('/device/jiaobanzhuang', '/device/map')
   OR m.component IN ('/device/jiaobanzhuang/index', '/device/map/index', 'device/jiaobanzhuang/index', 'device/map/index')
   OR m.permission LIKE 'device:jiaobanzhuang:%'
   OR m.permission LIKE 'device:map:%';

DELETE FROM sys_menus
WHERE menu_id IN (44, 53)
   OR parent_id IN (44, 53)
   OR path IN ('/device/jiaobanzhuang', '/device/map')
   OR component IN ('/device/jiaobanzhuang/index', '/device/map/index', 'device/jiaobanzhuang/index', 'device/map/index')
   OR permission LIKE 'device:jiaobanzhuang:%'
   OR permission LIKE 'device:map:%';

DROP TABLE IF EXISTS jiaobanzhuang;
