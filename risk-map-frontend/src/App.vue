<template>
  <div id="app">
    <el-config-provider :locale="locale">
      <router-view />
    </el-config-provider>
  </div>
</template>

<script setup lang="ts">
import { ref } from "vue";
import { ElConfigProvider } from "element-plus";
import zhCn from "element-plus/dist/locale/zh-cn.mjs";

const locale = ref(zhCn);
</script>

<style scoped>
#app {
  height: 100vh;
  margin: 0;
  padding: 0;
}
</style>

<style>
html,
body {
  margin: 0;
  padding: 0;
  height: 100%;
  font-family:
    "Helvetica Neue", Helvetica, "PingFang SC", "Hiragino Sans GB",
    "Microsoft YaHei", Arial, sans-serif;
}
</style>
