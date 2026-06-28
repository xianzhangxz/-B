<template>
  <div class="app-container plain-admin-page">
    <el-card shadow="always" class="crud-card">
      <el-form :model="queryParams" :inline="true" label-width="92px" class="crud-filter">
        <el-form-item label="名称">
          <el-input v-model="queryParams.creditName" placeholder="请输入业绩点名称" clearable size="small" style="width: 220px" @keyup.enter="handleQuery" />
        </el-form-item>
        <el-form-item label="类型">
          <el-input v-model="queryParams.creditType" placeholder="请输入业绩点类型" clearable size="small" style="width: 220px" @keyup.enter="handleQuery" />
        </el-form-item>
        <el-form-item label="负责人">
          <el-input v-model="queryParams.owner" placeholder="请输入负责人" clearable size="small" style="width: 220px" @keyup.enter="handleQuery" />
        </el-form-item>
        <el-form-item>
          <el-button type="primary" icon="el-icon-search" size="mini" @click="handleQuery">搜索</el-button>
          <el-button icon="el-icon-refresh" size="mini" @click="resetQuery">重置</el-button>
        </el-form-item>
      </el-form>

      <el-row :gutter="10" class="mb8">
        <el-col :span="1.5">
          <el-button type="primary" plain icon="el-icon-plus" size="mini" v-auth="'research:credit:add'" @click="onOpenAddModule">
            新增
          </el-button>
        </el-col>
        <el-col :span="1.5">
          <el-button type="danger" plain icon="el-icon-delete" size="mini" v-auth="'research:credit:delete'" :disabled="multiple" @click="onTableRowDel()">
            删除
          </el-button>
        </el-col>
        <el-col :span="1.5">
          <el-button type="warning" plain icon="el-icon-download" size="mini" v-auth="'research:credit:export'" @click="handleExport">
            导出
          </el-button>
        </el-col>
      </el-row>

      <el-table v-loading="loading" :data="tableData" @selection-change="handleSelectionChange">
        <el-table-column type="selection" width="55" align="center" />
        <el-table-column label="ID" align="center" prop="id" width="80" />
        <el-table-column label="业绩点名称" align="center" prop="creditName" min-width="180" />
        <el-table-column label="业绩点类型" align="center" prop="creditType" min-width="140" />
        <el-table-column label="负责人" align="center" prop="owner" min-width="120" />
        <el-table-column label="分值" align="center" prop="score" min-width="100" />
        <el-table-column label="获得日期" align="center" prop="creditDate" min-width="160" />
        <el-table-column label="备注" align="center" prop="remark" min-width="200" show-overflow-tooltip />
        <el-table-column label="创建时间" align="center" prop="createTime" min-width="160" />
        <el-table-column label="更新时间" align="center" prop="updateTime" min-width="160" />
        <el-table-column label="操作" align="center" class-name="small-padding fixed-width" width="160">
          <template #default="scope">
            <el-button size="mini" type="text" icon="el-icon-edit" v-auth="'research:credit:edit'" @click="onOpenEditModule(scope.row)">
              编辑
            </el-button>
            <el-button size="mini" type="text" icon="el-icon-delete" v-auth="'research:credit:delete'" @click="onTableRowDel(scope.row)">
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
import { deleteResearchCredit, exportResearchCreditFile, listResearchCredit } from "/@/api/research/credit";
import EditModule from "./component/editModule.vue";

export default {
  name: "researchCreditIndex",
  components: { EditModule },
  setup() {
    const { proxy } = getCurrentInstance() as any;
    const editModuleRef = ref();
    const state = reactive({
      loading: false,
      ids: [] as number[],
      multiple: true,
      title: "",
      tableData: [] as any[],
      total: 0,
      queryParams: {
        pageNum: 1,
        pageSize: 10,
        creditName: "",
        creditType: "",
        owner: "",
      },
    });

    const handleQuery = () => {
      state.loading = true;
      listResearchCredit(state.queryParams)
        .then((response: any) => {
          state.tableData = response.data.data || [];
          state.total = response.data.total || 0;
        })
        .finally(() => {
          state.loading = false;
        });
    };

    const resetQuery = () => {
      state.queryParams.creditName = "";
      state.queryParams.creditType = "";
      state.queryParams.owner = "";
      state.queryParams.pageNum = 1;
      handleQuery();
    };

    const handleCurrentChange = (val: number) => {
      state.queryParams.pageNum = val;
      handleQuery();
    };

    const handleSizeChange = (val: number) => {
      state.queryParams.pageSize = val;
      state.queryParams.pageNum = 1;
      handleQuery();
    };

    const onOpenAddModule = () => {
      state.title = "新增业绩点";
      editModuleRef.value?.openDialog({});
    };

    const onOpenEditModule = (row: any) => {
      state.title = "编辑业绩点";
      editModuleRef.value?.openDialog(row);
    };

    const onTableRowDel = (row?: any) => {
      const ids = row?.id ? [row.id] : state.ids;
      if (!ids.length) return;
      ElMessageBox.confirm(`确认删除业绩点编号 ${ids.join(",")} 吗？`, "提示", { type: "warning" }).then(() => {
        deleteResearchCredit(ids).then(() => {
          ElMessage.success("删除成功");
          handleQuery();
        });
      });
    };

    const handleExport = () => {
      ElMessageBox.confirm("确认导出当前筛选条件下的业绩点数据吗？", "提示", {
        type: "warning",
      })
        .then(() => exportResearchCreditFile(state.queryParams))
        .then((blobData: Blob) => {
          const blob = new Blob([blobData], {
            type: "application/vnd.openxmlformats-officedocument.spreadsheetml.sheet",
          });
          const link = document.createElement("a");
          link.href = window.URL.createObjectURL(blob);
          link.download = `科研业绩点_${Date.now()}.xlsx`;
          document.body.appendChild(link);
          link.click();
          document.body.removeChild(link);
          window.URL.revokeObjectURL(link.href);
        });
    };

    const handleSelectionChange = (selection: any[]) => {
      state.ids = selection.map((item) => item.id);
      state.multiple = !selection.length;
    };

    onMounted(() => {
      handleQuery();
      proxy.mittBus.on("onEditResearchCreditModule", handleQuery);
    });

    onUnmounted(() => {
      proxy.mittBus.off("onEditResearchCreditModule", handleQuery);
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
      handleExport,
      handleSelectionChange,
      ...toRefs(state),
    };
  },
};
</script>
