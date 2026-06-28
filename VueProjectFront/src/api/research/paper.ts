import request from '/@/utils/request';

// 查询科研论文列表
export function paperList(query: any) {
  return request({
    url: '/ResearchPaper/list',
    method: 'get',
    params: query,
  });
}

// 新增科研论文
export function addPaper(data: any) {
  return request({
    url: '/ResearchPaper/add',
    method: 'post',
    data,
  });
}

// 修改科研论文
export function updatePaper(data: any) {
  return request({
    url: '/ResearchPaper/update',
    method: 'post',
    data,
  });
}

// 删除科研论文（支持单个或批量）
export function deletePaper(ids: any) {
  return request({
    url: '/ResearchPaper/delete',
    method: 'post',
    data: ids,
  });
}

// 导出科研论文文件流
export function exportPaperFile(query: any) {
  return request({
    url: '/ResearchPaper/exportFile',
    method: 'get',
    params: query,
    responseType: 'blob',
  });
}
