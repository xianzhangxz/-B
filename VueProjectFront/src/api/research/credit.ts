import request from '/@/utils/request';

export function listResearchCredit(query: any) {
  return request({
    url: '/research/credit/list',
    method: 'get',
    params: query,
  });
}

export function addResearchCredit(data: any) {
  return request({
    url: '/research/credit/add',
    method: 'post',
    data,
  });
}

export function updateResearchCredit(data: any) {
  return request({
    url: '/research/credit/update',
    method: 'post',
    data,
  });
}

export function deleteResearchCredit(ids: number[]) {
  return request({
    url: '/research/credit/delete',
    method: 'post',
    data: ids,
  });
}

export function exportResearchCreditFile(query: any) {
  return request({
    url: '/research/credit/exportFile',
    method: 'get',
    params: query,
    responseType: 'blob',
  });
}
