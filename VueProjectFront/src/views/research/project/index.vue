<template>
  <div class="app-container plain-admin-page">
    <el-card shadow="always" class="crud-card">
      <el-form :model="queryParams" :inline="true" label-width="92px" class="crud-filter">
        <el-form-item label="项目名称">
          <el-input v-model="queryParams.prjName" placeholder="请输入项目名称" clearable size="small" style="width: 220px" @keyup.enter="handleQuery" />
        </el-form-item>
        <el-form-item label="项目编号">
          <el-input v-model="queryParams.prjCode" placeholder="请输入项目编号" clearable size="small" style="width: 220px" @keyup.enter="handleQuery" />
        </el-form-item>
        <el-form-item label="项目经理">
          <el-input v-model="queryParams.manager" placeholder="请输入项目经理" clearable size="small" style="width: 220px" @keyup.enter="handleQuery" />
        </el-form-item>
        <el-form-item label="项目状态">
          <el-input v-model="queryParams.prjStatus" placeholder="请输入项目状态" clearable size="small" style="width: 220px" @keyup.enter="handleQuery" />
        </el-form-item>
        <el-form-item>
          <el-button type="primary" icon="el-icon-search" size="mini" @click="handleQuery">搜索</el-button>
          <el-button icon="el-icon-refresh" size="mini" @click="resetQuery">重置</el-button>
        </el-form-item>
      </el-form>

      <el-row :gutter="10" class="mb8">
        <el-col :span="1.5">
          <el-button type="primary" plain icon="el-icon-plus" size="mini" v-auth="'research:project:add'" @click="onOpenAddModule">
            新增
          </el-button>
        </el-col>
        <el-col :span="1.5">
          <el-button type="danger" plain icon="el-icon-delete" size="mini" v-auth="'research:project:delete'" :disabled="multiple" @click="onTableRowDel()">
            删除
          </el-button>
        </el-col>
        <el-col :span="1.5">
          <el-button type="warning" plain icon="el-icon-download" size="mini" v-auth="'research:project:export'" @click="handleExport">
            导出
          </el-button>
        </el-col>
      </el-row>

      <el-table v-loading="loading" :data="tableData" @selection-change="handleSelectionChange">
        <el-table-column type="selection" width="55" align="center" />
        <el-table-column label="ID" align="center" prop="id" width="80" />
        <el-table-column label="项目名称" align="center" prop="prjName" min-width="180" />
        <el-table-column label="项目编号" align="center" prop="prjCode" min-width="150" />
        <el-table-column label="项目类型" align="center" prop="prjType" min-width="120" />
        <el-table-column label="项目状态" align="center" prop="prjStatus" min-width="120" />
        <el-table-column label="项目描述" align="center" prop="prjDesc" min-width="220" show-overflow-tooltip />
        <el-table-column label="开始时间" align="center" prop="startDate" min-width="160" />
        <el-table-column label="结束时间" align="center" prop="endDate" min-width="160" />
        <el-table-column label="项目经理" align="center" prop="manager" min-width="120" />
        <el-table-column label="项目金额" align="center" prop="money" min-width="100" />
        <el-table-column label="备注" align="center" prop="remark" min-width="180" show-overflow-tooltip />
        <el-table-column label="创建时间" align="center" prop="createTime" min-width="160" />
        <el-table-column label="更新时间" align="center" prop="updateTime" min-width="160" />
        <el-table-column label="操作" align="center" class-name="small-padding fixed-width" width="160">
          <template #default="scope">
            <el-button size="mini" type="text" icon="el-icon-edit" v-auth="'research:project:edit'" @click="onOpenEditModule(scope.row)">
              编辑
            </el-button>
            <el-button size="mini" type="text" icon="el-icon-delete" v-auth="'research:project:delete'" @click="onTableRowDel(scope.row)">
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
import { deleteProject, exportProjectFile, projectlist } from "/@/api/research/project";
import EditModule from "./component/editModule.vue";

export default {
  name: "researchProjectIndex",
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
        prjName: "",
        prjCode: "",
        manager: "",
        prjStatus: "",
      },
    });

    const handleQuery = () => {
      state.loading = true;
      projectlist(state.queryParams)
        .then((response: any) => {
          state.tableData = response.data.data || [];
          state.total = response.data.total || 0;
        })
        .finally(() => {
          state.loading = false;
        });
    };

    const resetQuery = () => {
      state.queryParams.prjName = "";
      state.queryParams.prjCode = "";
      state.queryParams.manager = "";
      state.queryParams.prjStatus = "";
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
      state.title = "新增项目";
      editModuleRef.value?.openDialog({});
    };

    const onOpenEditModule = (row: any) => {
      state.title = "编辑项目";
      editModuleRef.value?.openDialog(row);
    };

    const onTableRowDel = (row?: any) => {
      const ids = row?.id ? [row.id] : state.ids;
      if (!ids.length) return;
      ElMessageBox.confirm(`确认删除项目编号 ${ids.join(",")} 吗？`, "提示", {
        type: "warning",
      }).then(() => {
        deleteProject(ids).then(() => {
          ElMessage.success("删除成功");
          handleQuery();
        });
      });
    };

    const handleExport = () => {
      ElMessageBox.confirm("确认导出当前筛选条件下的项目数据吗？", "提示", {
        type: "warning",
      })
        .then(() => exportProjectFile(state.queryParams))
        .then((blobData: Blob) => {
          const blob = new Blob([blobData], {
            type: "application/vnd.openxmlformats-officedocument.spreadsheetml.sheet",
          });
          const link = document.createElement("a");
          link.href = window.URL.createObjectURL(blob);
          link.download = `科研项目_${Date.now()}.xlsx`;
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
      proxy.mittBus.on("onEditResearchProjectModule", handleQuery);
    });

    onUnmounted(() => {
      proxy.mittBus.off("onEditResearchProjectModule", handleQuery);
    });

    return {
      editModuleRef,
      handleQuery,
      resetQuery,
      handleCurrentChange,
      handleSizeChange,
      handleSelectionChange,
      onOpenAddModule,
      onOpenEditModule,
      onTableRowDel,
      handleExport,
      ...toRefs(state),
    };
  },
};
</script>
