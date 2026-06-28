import request from '/@/utils/request';

export function listFalldownLocation(query: any) {
  return request({
    url: '/device/falldownlocation/list',
    method: 'get',
    params: query,
  });
}

export function getFalldownLocation(id: number) {
  return request({
    url: `/device/falldownlocation/detail/${id}`,
    method: 'get',
  });
}

export function addFalldownLocation(data: any) {
  return request({
    url: '/device/falldownlocation/add',
    method: 'post',
    data,
  });
}

export function updateFalldownLocation(data: any) {
  return request({
    url: '/device/falldownlocation/update',
    method: 'post',
    data,
  });
}

export function deleteFalldownLocation(ids: number[]) {
  return request({
    url: '/device/falldownlocation/delete',
    method: 'post',
    data: ids,
  });
}
