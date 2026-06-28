<template>
  <div class="app-container plain-admin-page">
    <el-card shadow="always" class="crud-card">
      <el-form :model="queryParams" :inline="true" label-width="92px" class="crud-filter">
        <el-form-item label="论文标题">
          <el-input v-model="queryParams.title" placeholder="请输入论文标题" clearable size="small" style="width: 220px" @keyup.enter="handleQuery" />
        </el-form-item>
        <el-form-item label="作者">
          <el-input v-model="queryParams.author" placeholder="请输入作者" clearable size="small" style="width: 220px" @keyup.enter="handleQuery" />
        </el-form-item>
        <el-form-item label="类型">
          <el-input v-model="queryParams.type" placeholder="请输入类型" clearable size="small" style="width: 220px" @keyup.enter="handleQuery" />
        </el-form-item>
        <el-form-item label="编号">
          <el-input v-model="queryParams.code" placeholder="请输入编号" clearable size="small" style="width: 220px" @keyup.enter="handleQuery" />
        </el-form-item>
        <el-form-item>
          <el-button type="primary" icon="el-icon-search" size="mini" @click="handleQuery">搜索</el-button>
          <el-button icon="el-icon-refresh" size="mini" @click="resetQuery">重置</el-button>
        </el-form-item>
      </el-form>

      <el-row :gutter="10" class="mb8">
        <el-col :span="1.5">
          <el-button type="primary" plain icon="el-icon-plus" size="mini" v-auth="'research:paper:add'" @click="onOpenAddModule">
            新增
          </el-button>
        </el-col>
        <el-col :span="1.5">
          <el-button type="danger" plain icon="el-icon-delete" size="mini" v-auth="'research:paper:delete'" :disabled="multiple" @click="onTableRowDel()">
            删除
          </el-button>
        </el-col>
        <el-col :span="1.5">
          <el-button type="warning" plain icon="el-icon-download" size="mini" v-auth="'research:paper:export'" @click="handleExport">
            导出
          </el-button>
        </el-col>
      </el-row>

      <el-table v-loading="loading" :data="tableData" @selection-change="handleSelectionChange">
        <el-table-column type="selection" width="55" align="center" />
        <el-table-column label="ID" align="center" prop="id" width="80" />
        <el-table-column label="论文标题" align="center" prop="title" min-width="180" />
        <el-table-column label="作者" align="center" prop="author" min-width="120" />
        <el-table-column label="类型" align="center" prop="type" min-width="100" />
        <el-table-column label="编号" align="center" prop="code" min-width="120" />
        <el-table-column label="发布日期" align="center" prop="publishDate" min-width="160" />
        <el-table-column label="期刊" align="center" prop="journal" min-width="120" />
        <el-table-column label="机构" align="center" prop="organization" min-width="140" />
        <el-table-column label="级别" align="center" prop="level" min-width="100" />
        <el-table-column label="创建时间" align="center" prop="createTime" min-width="160" />
        <el-table-column label="更新时间" align="center" prop="updateTime" min-width="160" />
        <el-table-column label="操作" align="center" class-name="small-padding fixed-width" width="160">
          <template #default="scope">
            <el-button size="mini" type="text" icon="el-icon-edit" v-auth="'research:paper:edit'" @click="onOpenEditModule(scope.row)">
              编辑
            </el-button>
            <el-button size="mini" type="text" icon="el-icon-delete" v-auth="'research:paper:delete'" @click="onTableRowDel(scope.row)">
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
import { deletePaper, exportPaperFile, paperList } from "/@/api/research/paper";
import EditModule from "./component/editModule.vue";

export default {
  name: "researchPaperIndex",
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
        title: "",
        author: "",
        type: "",
        code: "",
        journal: "",
        organization: "",
        level: "",
      },
    });

    const handleQuery = () => {
      state.loading = true;
      paperList(state.queryParams)
        .then((response: any) => {
          state.tableData = response.data.data || [];
          state.total = response.data.total || 0;
        })
        .finally(() => {
          state.loading = false;
        });
    };

    const resetQuery = () => {
      state.queryParams.title = "";
      state.queryParams.author = "";
      state.queryParams.type = "";
      state.queryParams.code = "";
      state.queryParams.journal = "";
      state.queryParams.organization = "";
      state.queryParams.level = "";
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
      state.title = "新增论文";
      editModuleRef.value?.openDialog({});
    };

    const onOpenEditModule = (row: any) => {
      state.title = "编辑论文";
      editModuleRef.value?.openDialog(row);
    };

    const onTableRowDel = (row?: any) => {
      const ids = row?.id ? [row.id] : state.ids;
      if (!ids.length) return;
      ElMessageBox.confirm(`确认删除论文编号 ${ids.join(",")} 吗？`, "提示", {
        type: "warning",
      }).then(() => {
        deletePaper(ids).then(() => {
          ElMessage.success("删除成功");
          handleQuery();
        });
      });
    };

    const handleExport = () => {
      ElMessageBox.confirm("确认导出当前筛选条件下的论文数据吗？", "提示", {
        type: "warning",
      })
        .then(() => exportPaperFile(state.queryParams))
        .then((blobData: Blob) => {
          const blob = new Blob([blobData], {
            type: "application/vnd.openxmlformats-officedocument.spreadsheetml.sheet",
          });
          const link = document.createElement("a");
          link.href = window.URL.createObjectURL(blob);
          link.download = `科研论文_${Date.now()}.xlsx`;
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
      proxy.mittBus.on("onEditResearchPaperModule", handleQuery);
    });

    onUnmounted(() => {
      proxy.mittBus.off("onEditResearchPaperModule", handleQuery);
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
