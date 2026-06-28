<template>
  <div class="app-container plain-admin-page">
    <el-card shadow="always" class="crud-card">
      <el-form :model="queryParams" :inline="true" label-width="80px" class="crud-filter">
        <el-form-item label="Name">
          <el-input v-model="queryParams.Name" placeholder="请输入名称" clearable size="small" style="width: 240px" @keyup.enter="handleQuery" />
        </el-form-item>
        <el-form-item>
          <el-button type="primary" icon="el-icon-search" size="mini" @click="handleQuery">搜索</el-button>
          <el-button icon="el-icon-refresh" size="mini" @click="resetQuery">重置</el-button>
        </el-form-item>
      </el-form>

      <el-row :gutter="10" class="mb8">
        <el-col :span="1.5">
          <el-button type="primary" plain icon="el-icon-plus" size="mini" v-auth="'device:rawdata:add'" @click="onOpenAddModule">
            新增
          </el-button>
        </el-col>
        <el-col :span="1.5">
          <el-button type="danger" plain icon="el-icon-delete" size="mini" v-auth="'device:rawdata:delete'" :disabled="multiple" @click="onTableRowDel">
            删除
          </el-button>
        </el-col>
      </el-row>

      <el-table v-loading="loading" :data="tableData" @selection-change="handleSelectionChange">
        <el-table-column type="selection" width="55" align="center" />
        <el-table-column label="ID" align="center" prop="Id" width="80" />
        <el-table-column label="Name" align="center" prop="Name" min-width="180" />
        <el-table-column label="Brightness" align="center" prop="Brightness" width="120" />
        <el-table-column label="RedGreen" align="center" prop="RedGreen" width="120" />
        <el-table-column label="YellowBlue" align="center" prop="YellowBlue" width="120" />
        <el-table-column label="图片" align="center" min-width="160">
          <template #default="scope">
            <el-image
              v-if="scope.row.Image"
              :src="formatImage(scope.row.Image)"
              :preview-src-list="[formatImage(scope.row.Image)]"
              fit="cover"
              style="width: 56px; height: 56px; border-radius: 10px"
            />
            <span v-else>-</span>
          </template>
        </el-table-column>
        <el-table-column label="操作" align="center" class-name="small-padding fixed-width" width="160">
          <template #default="scope">
            <el-button size="mini" type="text" icon="el-icon-edit" v-auth="'device:rawdata:edit'" @click="onOpenEditModule(scope.row)">
              编辑
            </el-button>
            <el-button size="mini" type="text" icon="el-icon-delete" v-auth="'device:rawdata:delete'" @click="onTableRowDel(scope.row)">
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
import { deleteRawData, listRawData } from "/@/api/device/rawdata";
import EditModule from "./component/editModule.vue";

export default {
  name: "deviceRawDataIndex",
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
        Name: undefined as any,
      },
    });

    const handleQuery = () => {
      state.loading = true;
      listRawData(state.queryParams)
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
      state.queryParams.Name = undefined;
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
      state.title = "新增原始数据";
      editModuleRef.value?.openDialog({});
    };

    const onOpenEditModule = (row: any) => {
      state.title = "编辑原始数据";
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
        return deleteRawData(ids).then(() => {
          ElMessage.success("删除成功");
          handleQuery();
        });
      });
    };

    const handleSelectionChange = (selection: any[]) => {
      state.ids = selection.map((item) => item.Id);
      state.multiple = !selection.length;
    };

    const formatImage = (image: string) => {
      if (!image) return "";
      return image.startsWith("data:image") ? image : `data:image/jpeg;base64,${image}`;
    };

    onMounted(() => {
      handleQuery();
      proxy.mittBus.on("onEditRawDataModule", handleQuery);
    });

    onUnmounted(() => {
      proxy.mittBus.off("onEditRawDataModule", handleQuery);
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
      formatImage,
      ...toRefs(state),
    };
  },
};
</script>
