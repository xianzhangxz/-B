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
          <el-col :span="12">
            <el-form-item label="项目名称" prop="prjName">
              <el-input v-model="ruleForm.prjName" placeholder="请输入项目名称" />
            </el-form-item>
          </el-col>
          <el-col :span="12">
            <el-form-item label="项目编号" prop="prjCode">
              <el-input v-model="ruleForm.prjCode" placeholder="请输入项目编号" />
            </el-form-item>
          </el-col>
          <el-col :span="12">
            <el-form-item label="项目类型" prop="prjType">
              <el-input-number v-model="ruleForm.prjType" :min="0" :precision="0" style="width: 100%" />
            </el-form-item>
          </el-col>
          <el-col :span="12">
            <el-form-item label="项目状态" prop="prjStatus">
              <el-input v-model="ruleForm.prjStatus" placeholder="请输入项目状态" />
            </el-form-item>
          </el-col>
          <el-col :span="24">
            <el-form-item label="项目描述" prop="prjDesc">
              <el-input v-model="ruleForm.prjDesc" type="textarea" :rows="3" placeholder="请输入项目描述" />
            </el-form-item>
          </el-col>
          <el-col :span="12">
            <el-form-item label="开始时间" prop="startDate">
              <el-date-picker
                v-model="ruleForm.startDate"
                type="date"
                value-format="YYYY-MM-DD"
                placeholder="请选择开始时间"
                style="width: 100%"
              />
            </el-form-item>
          </el-col>
          <el-col :span="12">
            <el-form-item label="结束时间" prop="endDate">
              <el-date-picker
                v-model="ruleForm.endDate"
                type="date"
                value-format="YYYY-MM-DD"
                placeholder="请选择结束时间"
                style="width: 100%"
              />
            </el-form-item>
          </el-col>
          <el-col :span="12">
            <el-form-item label="项目经理" prop="manager">
              <el-input v-model="ruleForm.manager" placeholder="请输入项目经理" />
            </el-form-item>
          </el-col>
          <el-col :span="12">
            <el-form-item label="项目金额" prop="money">
              <el-input-number v-model="ruleForm.money" :min="0" :precision="0" style="width: 100%" />
            </el-form-item>
          </el-col>
          <el-col :span="24">
            <el-form-item label="备注" prop="remark">
              <el-input v-model="ruleForm.remark" type="textarea" :rows="3" placeholder="请输入备注" />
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
import { addProject, updateProject } from "/@/api/research/project";

export default {
  name: "researchProjectEditModule",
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
        prjName: "",
        prjCode: "",
        prjType: null as number | null,
        prjStatus: "",
        prjDesc: "",
        startDate: "",
        endDate: "",
        manager: "",
        money: 0,
        remark: "",
      },
      ruleRules: {
        prjName: [{ required: true, message: "项目名称不能为空", trigger: "blur" }],
        prjCode: [{ required: true, message: "项目编号不能为空", trigger: "blur" }],
      },
    });

    const initForm = () => {
      state.ruleForm.id = 0;
      state.ruleForm.prjName = "";
      state.ruleForm.prjCode = "";
      state.ruleForm.prjType = null;
      state.ruleForm.prjStatus = "";
      state.ruleForm.prjDesc = "";
      state.ruleForm.startDate = "";
      state.ruleForm.endDate = "";
      state.ruleForm.manager = "";
      state.ruleForm.money = 0;
      state.ruleForm.remark = "";
    };

    const openDialog = (row: any) => {
      if (row?.id) {
        state.ruleForm.id = row.id;
        state.ruleForm.prjName = row.prjName || "";
        state.ruleForm.prjCode = row.prjCode || "";
        state.ruleForm.prjType = row.prjType ?? null;
        state.ruleForm.prjStatus = row.prjStatus || "";
        state.ruleForm.prjDesc = row.prjDesc || "";
        state.ruleForm.startDate = row.startDate || "";
        state.ruleForm.endDate = row.endDate || "";
        state.ruleForm.manager = row.manager || "";
        state.ruleForm.money = row.money ?? 0;
        state.ruleForm.remark = row.remark || "";
      } else {
        initForm();
      }
      state.isShowDialog = true;
    };

    const closeDialog = (row?: object) => {
      proxy.mittBus.emit("onEditResearchProjectModule", row);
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
        const request = state.ruleForm.id ? updateProject(state.ruleForm) : addProject(state.ruleForm);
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
