<template>
  <div class="system-menu-container">
    <el-dialog v-model="isShowDialog" width="769px">
      <template #title>
        <div style="font-size: large" v-drag="['.system-menu-container .el-dialog', '.system-menu-container .el-dialog__header']">
          {{ title }}
        </div>
      </template>
      <el-form :model="ruleForm" size="small" :rules="ruleRules" ref="ruleFormRef" label-width="100px">
        <el-row :gutter="35">
          <el-col :span="24" class="mb20">
            <el-form-item label="Name" prop="Name">
              <el-input v-model="ruleForm.Name" placeholder="Input name" />
            </el-form-item>
          </el-col>
          <el-col :span="24" class="mb20">
            <el-form-item label="Brightness" prop="Brightness">
              <el-input-number v-model="ruleForm.Brightness" :precision="2" style="width: 100%" />
            </el-form-item>
          </el-col>
          <el-col :span="24" class="mb20">
            <el-form-item label="RedGreen" prop="RedGreen">
              <el-input-number v-model="ruleForm.RedGreen" :precision="2" style="width: 100%" />
            </el-form-item>
          </el-col>
          <el-col :span="24" class="mb20">
            <el-form-item label="YellowBlue" prop="YellowBlue">
              <el-input-number v-model="ruleForm.YellowBlue" :precision="2" style="width: 100%" />
            </el-form-item>
          </el-col>
          <el-col :span="24" class="mb20">
            <el-form-item label="Image" prop="Image">
              <el-input v-model="ruleForm.Image" type="textarea" :rows="5" placeholder="Input base64 or data:image content" />
            </el-form-item>
          </el-col>
        </el-row>
      </el-form>
      <template #footer>
        <span class="dialog-footer">
          <el-button @click="onCancel" size="small">Cancel</el-button>
          <el-button type="primary" @click="onSubmit" size="small">Save</el-button>
        </span>
      </template>
    </el-dialog>
  </div>
</template>

<script lang="ts">
import { getCurrentInstance, reactive, ref, toRefs, unref } from "vue";
import { ElMessage } from "element-plus";
import { addRawData, updateRawData } from "/@/api/device/rawdata";

export default {
  name: "deviceRawDataEditModule",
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
        Id: 0,
        Name: "",
        Brightness: 0,
        RedGreen: 0,
        YellowBlue: 0,
        Image: "",
      },
      ruleRules: {
        Name: [{ required: true, message: "Name is required", trigger: "blur" }],
      },
    });

    const initForm = () => {
      state.ruleForm.Id = 0;
      state.ruleForm.Name = "";
      state.ruleForm.Brightness = 0;
      state.ruleForm.RedGreen = 0;
      state.ruleForm.YellowBlue = 0;
      state.ruleForm.Image = "";
    };

    const openDialog = (row: any) => {
      if (row && row.Id) {
        state.ruleForm.Id = row.Id;
        state.ruleForm.Name = row.Name || "";
        state.ruleForm.Brightness = row.Brightness ?? 0;
        state.ruleForm.RedGreen = row.RedGreen ?? 0;
        state.ruleForm.YellowBlue = row.YellowBlue ?? 0;
        state.ruleForm.Image = row.Image || "";
      } else {
        initForm();
      }
      state.isShowDialog = true;
    };

    const closeDialog = (row?: object) => {
      proxy.mittBus.emit("onEditRawDataModule", row);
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
        if (state.ruleForm.Id) {
          updateRawData(state.ruleForm).then(() => {
            ElMessage.success("Updated");
            closeDialog(state.ruleForm);
          });
        } else {
          addRawData(state.ruleForm).then(() => {
            ElMessage.success("Created");
            closeDialog(state.ruleForm);
          });
        }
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
