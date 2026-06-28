import request from '/@/utils/request';

// 查询科研项目列表
export function projectlist(query: any) {
  return request({
    url: '/ProjectInfo/list',
    method: 'get',
    params: query,
  });
}

// 新增科研项目
export function addProject(data: any) {
  return request({
    url: '/ProjectInfo/add',
    method: 'post',
    data,
  });
}

// 修改科研项目
export function updateProject(data: any) {
  return request({
    url: '/ProjectInfo/update',
    method: 'post',
    data,
  });
}

// 删除科研项目（支持单个或批量）
export function deleteProject(ids: any) {
  return request({
    url: '/ProjectInfo/delete',
    method: 'post',
    data: ids,
  });
}

// 导出科研项目
export function exportProject(query: any) {
  return request({
    url: '/ProjectInfo/export',
    method: 'get',
    params: query,
  });
}

// 导出科研项目文件流（走请求头认证）
export function exportProjectFile(query: any) {
  return request({
    url: '/ProjectInfo/exportFile',
    method: 'get',
    params: query,
    responseType: 'blob',
  });
}