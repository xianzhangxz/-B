<template>
  <div class="app-container plain-admin-page">
    <el-card shadow="always" class="crud-card">
      <el-form :model="queryParams" :inline="true" label-width="80px" class="crud-filter">
        <el-form-item label="Device">
          <el-input v-model="queryParams.DeviceCode" placeholder="请输入设备编码" clearable size="small" style="width: 220px" @keyup.enter="handleQuery" />
        </el-form-item>
        <el-form-item label="Status">
          <el-input v-model="queryParams.Status" placeholder="请输入状态" clearable size="small" style="width: 220px" @keyup.enter="handleQuery" />
        </el-form-item>
        <el-form-item>
          <el-button type="primary" icon="el-icon-search" size="mini" @click="handleQuery">搜索</el-button>
          <el-button icon="el-icon-refresh" size="mini" @click="resetQuery">重置</el-button>
        </el-form-item>
      </el-form>

      <el-row :gutter="10" class="mb8">
        <el-col :span="1.5">
          <el-button type="primary" plain icon="el-icon-plus" size="mini" v-auth="'device:falldownlocation:add'" @click="onOpenAddModule">
            新增
          </el-button>
        </el-col>
        <el-col :span="1.5">
          <el-button type="danger" plain icon="el-icon-delete" size="mini" v-auth="'device:falldownlocation:delete'" :disabled="multiple" @click="onTableRowDel">
            删除
          </el-button>
        </el-col>
      </el-row>

      <el-table v-loading="loading" :data="tableData" @selection-change="handleSelectionChange">
        <el-table-column type="selection" width="55" align="center" />
        <el-table-column label="ID" align="center" prop="Id" width="80" />
        <el-table-column label="DeviceCode" align="center" prop="DeviceCode" min-width="140" />
        <el-table-column label="Status" align="center" prop="Status" width="120" />
        <el-table-column label="Lon" align="center" prop="Lon" min-width="120" />
        <el-table-column label="Lat" align="center" prop="Lat" min-width="120" />
        <el-table-column label="Remark" align="center" prop="Remark" min-width="160" />
        <el-table-column label="UpdateTime" align="center" prop="UpdateTime" min-width="160" />
        <el-table-column label="操作" align="center" class-name="small-padding fixed-width" width="160">
          <template #default="scope">
            <el-button size="mini" type="text" icon="el-icon-edit" v-auth="'device:falldownlocation:edit'" @click="onOpenEditModule(scope.row)">
              编辑
            </el-button>
            <el-button size="mini" type="text" icon="el-icon-delete" v-auth="'device:falldownlocation:delete'" @click="onTableRowDel(scope.row)">
              删除
            </el-button>
          </template>
        </el-table-column>
      </el-table>

      <div v-show="total > 0">
        <el-divider />
        <el-pagination
          background
          :total="total"
          :current-page="queryParams.pageNum"
          :page-size="queryParams.pageSize"
          layout="total, sizes, prev, pager, next, jumper"
          @size-change="handleSizeChange"
          @current-change="handleCurrentChange"
        />
      </div>
    </el-card>

    <EditModule ref="editModuleRef" :title="title" />
  </div>
</template>

<script lang="ts">
import { getCurrentInstance, onMounted, onUnmounted, reactive, ref, toRefs } from "vue";
import { ElMessage, ElMessageBox } from "element-plus";
import { deleteFalldownLocation, listFalldownLocation } from "/@/api/device/falldownlocation";
import EditModule from "./component/editModule.vue";

export default {
  name: "deviceFalldownLocationIndex",
  components: { EditModule },
  setup() {
    const { proxy } = getCurrentInstance() as any;
    const editModuleRef = ref();
    const state = reactive({
      loading: true,
      ids: [] as number[],
      multiple: true,
      title: "",
      tableData: [] as any[],
      total: 0,
      queryParams: {
        pageNum: 1,
        pageSize: 10,
        DeviceCode: undefined as any,
        Status: undefined as any,
      },
    });

    const handleQuery = () => {
      state.loading = true;
      listFalldownLocation(state.queryParams)
        .then((response: any) => {
          state.tableData = response.data.data || [];
          state.total = response.data.total || 0;
          state.loading = false;
        })
        .catch(() => {
          state.loading = false;
        });
    };

    const resetQuery = () => {
      state.queryParams.DeviceCode = undefined;
      state.queryParams.Status = undefined;
      state.queryParams.pageNum = 1;
      handleQuery();
    };

    const handleCurrentChange = (val: number) => {
      state.queryParams.pageNum = val;
      handleQuery();
    };

    const handleSizeChange = (val: number) => {
      state.queryParams.pageSize = val;
      handleQuery();
    };

    const onOpenAddModule = () => {
      state.title = "新增点位";
      editModuleRef.value?.openDialog({});
    };

    const onOpenEditModule = (row: any) => {
      state.title = "编辑点位";
      editModuleRef.value?.openDialog(row);
    };

    const onTableRowDel = (row?: any) => {
      const ids = row && row.Id ? [row.Id] : state.ids;
      if (!ids.length) return;
      ElMessageBox({
        message: `确认删除所选记录：${ids} 吗？`,
        title: "提示",
        showCancelButton: true,
        confirmButtonText: "确定",
        cancelButtonText: "取消",
        type: "warning",
      }).then(() => {
        return deleteFalldownLocation(ids).then(() => {
          ElMessage.success("删除成功");
          handleQuery();
        });
      });
    };

    const handleSelectionChange = (selection: any[]) => {
      state.ids = selection.map((item) => item.Id);
      state.multiple = !selection.length;
    };

    onMounted(() => {
      handleQuery();
      proxy.mittBus.on("onEditFalldownLocationModule", handleQuery);
    });

    onUnmounted(() => {
      proxy.mittBus.off("onEditFalldownLocationModule", handleQuery);
    });

    return {
      editModuleRef,
      handleQuery,
      resetQuery,
      handleCurrentChange,
      handleSizeChange,
      onOpenAddModule,
      onOpenEditModule,
      onTableRowDel,
      handleSelectionChange,
      ...toRefs(state),
    };
  },
};
</script>
