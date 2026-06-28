import request from '/@/utils/request';

export function listRawData(query: any) {
  return request({
    url: '/device/rawdata/list',
    method: 'get',
    params: query,
  });
}

export function getRawData(id: number) {
  return request({
    url: `/device/rawdata/detail/${id}`,
    method: 'get',
  });
}

export function addRawData(data: any) {
  return request({
    url: '/device/rawdata/add',
    method: 'post',
    data,
  });
}

export function updateRawData(data: any) {
  return request({
    url: '/device/rawdata/update',
    method: 'post',
    data,
  });
}

export function deleteRawData(ids: number[]) {
  return request({
    url: '/device/rawdata/delete',
    method: 'post',
    data: ids,
  });
}
