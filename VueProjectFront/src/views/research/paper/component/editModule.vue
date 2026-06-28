<template>
  <div class="system-menu-container">
    <el-dialog v-model="isShowDialog" width="760px">
      <template #title>
        <div style="font-size: large" v-drag="['.system-menu-container .el-dialog', '.system-menu-container .el-dialog__header']">
          {{ title }}
        </div>
      </template>
      <el-form ref="ruleFormRef" :model="ruleForm" :rules="ruleRules" size="small" label-width="100px">
        <el-row :gutter="24">
          <el-col :span="24">
            <el-form-item label="论文标题" prop="title">
              <el-input v-model="ruleForm.title" placeholder="请输入论文标题" />
            </el-form-item>
          </el-col>
          <el-col :span="12">
            <el-form-item label="作者" prop="author">
              <el-input v-model="ruleForm.author" placeholder="请输入作者" />
            </el-form-item>
          </el-col>
          <el-col :span="12">
            <el-form-item label="类型" prop="type">
              <el-input v-model="ruleForm.type" placeholder="请输入类型" />
            </el-form-item>
          </el-col>
          <el-col :span="12">
            <el-form-item label="编号" prop="code">
              <el-input v-model="ruleForm.code" placeholder="请输入编号" />
            </el-form-item>
          </el-col>
          <el-col :span="12">
            <el-form-item label="发布日期" prop="publishDate">
              <el-date-picker
                v-model="ruleForm.publishDate"
                type="date"
                value-format="YYYY-MM-DD"
                placeholder="请选择发布日期"
                style="width: 100%"
              />
            </el-form-item>
          </el-col>
          <el-col :span="12">
            <el-form-item label="期刊" prop="journal">
              <el-input v-model="ruleForm.journal" placeholder="请输入期刊" />
            </el-form-item>
          </el-col>
          <el-col :span="12">
            <el-form-item label="机构" prop="organization">
              <el-input v-model="ruleForm.organization" placeholder="请输入机构" />
            </el-form-item>
          </el-col>
          <el-col :span="24">
            <el-form-item label="级别" prop="level">
              <el-input v-model="ruleForm.level" placeholder="请输入级别" />
            </el-form-item>
          </el-col>
        </el-row>
      </el-form>
      <template #footer>
        <span class="dialog-footer">
          <el-button size="small" @click="onCancel">取消</el-button>
          <el-button type="primary" size="small" @click="onSubmit">保存</el-button>
        </span>
      </template>
    </el-dialog>
  </div>
</template>

<script lang="ts">
import { getCurrentInstance, reactive, ref, toRefs, unref } from "vue";
import { ElMessage } from "element-plus";
import { addPaper, updatePaper } from "/@/api/research/paper";

export default {
  name: "researchPaperEditModule",
  props: {
    title: {
      type: String,
      default: () => "",
    },
  },
  setup() {
    const { proxy } = getCurrentInstance() as any;
    const ruleFormRef = ref<HTMLElement | null>(null);
    const state = reactive({
      isShowDialog: false,
      ruleForm: {
        id: 0,
        title: "",
        author: "",
        type: "",
        code: "",
        publishDate: "",
        journal: "",
        organization: "",
        level: "",
      },
      ruleRules: {
        title: [{ required: true, message: "论文标题不能为空", trigger: "blur" }],
        author: [{ required: true, message: "作者不能为空", trigger: "blur" }],
      },
    });

    const initForm = () => {
      state.ruleForm.id = 0;
      state.ruleForm.title = "";
      state.ruleForm.author = "";
      state.ruleForm.type = "";
      state.ruleForm.code = "";
      state.ruleForm.publishDate = "";
      state.ruleForm.journal = "";
      state.ruleForm.organization = "";
      state.ruleForm.level = "";
    };

    const openDialog = (row: any) => {
      if (row?.id) {
        state.ruleForm.id = row.id;
        state.ruleForm.title = row.title || "";
        state.ruleForm.author = row.author || "";
        state.ruleForm.type = row.type || "";
        state.ruleForm.code = row.code || "";
        state.ruleForm.publishDate = row.publishDate || "";
        state.ruleForm.journal = row.journal || "";
        state.ruleForm.organization = row.organization || "";
        state.ruleForm.level = row.level || "";
      } else {
        initForm();
      }
      state.isShowDialog = true;
    };

    const closeDialog = (row?: object) => {
      proxy.mittBus.emit("onEditResearchPaperModule", row);
      state.isShowDialog = false;
    };

    const onCancel = () => {
      closeDialog();
    };

    const onSubmit = () => {
      const formWrap = unref(ruleFormRef) as any;
      if (!formWrap) return;
      formWrap.validate((valid: boolean) => {
        if (!valid) return;
        const request = state.ruleForm.id ? updatePaper(state.ruleForm) : addPaper(state.ruleForm);
        request.then(() => {
          ElMessage.success(state.ruleForm.id ? "修改成功" : "新增成功");
          closeDialog(state.ruleForm);
        });
      });
    };

    return {
      ruleFormRef,
      openDialog,
      onCancel,
      onSubmit,
      ...toRefs(state),
    };
  },
};
</script>
