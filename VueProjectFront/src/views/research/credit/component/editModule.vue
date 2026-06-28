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
            <el-form-item label="业绩点名称" prop="creditName">
              <el-input v-model="ruleForm.creditName" placeholder="请输入业绩点名称" />
            </el-form-item>
          </el-col>
          <el-col :span="12">
            <el-form-item label="业绩点类型" prop="creditType">
              <el-input v-model="ruleForm.creditType" placeholder="请输入业绩点类型" />
            </el-form-item>
          </el-col>
          <el-col :span="12">
            <el-form-item label="负责人" prop="owner">
              <el-input v-model="ruleForm.owner" placeholder="请输入负责人" />
            </el-form-item>
          </el-col>
          <el-col :span="12">
            <el-form-item label="分值" prop="score">
              <el-input-number v-model="ruleForm.score" :min="0" :precision="2" style="width: 100%" />
            </el-form-item>
          </el-col>
          <el-col :span="24">
            <el-form-item label="获得日期" prop="creditDate">
              <el-date-picker
                v-model="ruleForm.creditDate"
                type="date"
                value-format="YYYY-MM-DD"
                placeholder="请选择获得日期"
                style="width: 100%"
              />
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
import { addResearchCredit, updateResearchCredit } from "/@/api/research/credit";

export default {
  name: "researchCreditEditModule",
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
        creditName: "",
        creditType: "",
        owner: "",
        score: 0,
        creditDate: "",
        remark: "",
      },
      ruleRules: {
        creditName: [{ required: true, message: "业绩点名称不能为空", trigger: "blur" }],
        owner: [{ required: true, message: "负责人不能为空", trigger: "blur" }],
      },
    });

    const initForm = () => {
      state.ruleForm.id = 0;
      state.ruleForm.creditName = "";
      state.ruleForm.creditType = "";
      state.ruleForm.owner = "";
      state.ruleForm.score = 0;
      state.ruleForm.creditDate = "";
      state.ruleForm.remark = "";
    };

    const openDialog = (row: any) => {
      if (row?.id) {
        state.ruleForm.id = row.id;
        state.ruleForm.creditName = row.creditName || "";
        state.ruleForm.creditType = row.creditType || "";
        state.ruleForm.owner = row.owner || "";
        state.ruleForm.score = Number(row.score ?? 0);
        state.ruleForm.creditDate = row.creditDate || "";
        state.ruleForm.remark = row.remark || "";
      } else {
        initForm();
      }
      state.isShowDialog = true;
    };

    const closeDialog = (row?: object) => {
      proxy.mittBus.emit("onEditResearchCreditModule", row);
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
        const request = state.ruleForm.id ? updateResearchCredit(state.ruleForm) : addResearchCredit(state.ruleForm);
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
