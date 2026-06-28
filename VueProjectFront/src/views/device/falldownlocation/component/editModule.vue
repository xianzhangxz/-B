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
            <el-form-item label="DeviceCode" prop="DeviceCode">
              <el-input v-model="ruleForm.DeviceCode" placeholder="Input device code" />
            </el-form-item>
          </el-col>
          <el-col :span="24" class="mb20">
            <el-form-item label="Status" prop="Status">
              <el-input v-model="ruleForm.Status" placeholder="Input status" />
            </el-form-item>
          </el-col>
          <el-col :span="24" class="mb20">
            <el-form-item label="Lon" prop="Lon">
              <el-input-number v-model="ruleForm.Lon" :precision="7" :step="0.0000001" style="width: 100%" />
            </el-form-item>
          </el-col>
          <el-col :span="24" class="mb20">
            <el-form-item label="Lat" prop="Lat">
              <el-input-number v-model="ruleForm.Lat" :precision="7" :step="0.0000001" style="width: 100%" />
            </el-form-item>
          </el-col>
          <el-col :span="24" class="mb20">
            <el-form-item label="Remark" prop="Remark">
              <el-input v-model="ruleForm.Remark" type="textarea" placeholder="Input remark" />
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
import { addFalldownLocation, updateFalldownLocation } from "/@/api/device/falldownlocation";

export default {
  name: "deviceFalldownLocationEditModule",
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
        DeviceCode: "",
        Status: "",
        Lon: 0,
        Lat: 0,
        Remark: "",
      },
      ruleRules: {
        DeviceCode: [{ required: true, message: "Device code is required", trigger: "blur" }],
      },
    });

    const initForm = () => {
      state.ruleForm.Id = 0;
      state.ruleForm.DeviceCode = "";
      state.ruleForm.Status = "";
      state.ruleForm.Lon = 0;
      state.ruleForm.Lat = 0;
      state.ruleForm.Remark = "";
    };

    const openDialog = (row: any) => {
      if (row && row.Id) {
        state.ruleForm.Id = row.Id;
        state.ruleForm.DeviceCode = row.DeviceCode || "";
        state.ruleForm.Status = row.Status || "";
        state.ruleForm.Lon = Number(row.Lon ?? 0);
        state.ruleForm.Lat = Number(row.Lat ?? 0);
        state.ruleForm.Remark = row.Remark || "";
      } else {
        initForm();
      }
      state.isShowDialog = true;
    };

    const closeDialog = (row?: object) => {
      proxy.mittBus.emit("onEditFalldownLocationModule", row);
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
          updateFalldownLocation(state.ruleForm).then(() => {
            ElMessage.success("Updated");
            closeDialog(state.ruleForm);
          });
        } else {
          addFalldownLocation(state.ruleForm).then(() => {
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
