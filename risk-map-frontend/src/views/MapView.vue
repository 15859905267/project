<template>
  <div class="map-container">
    <el-container style="height: 100vh">
      <!-- 头部导航 -->
      <el-header
        style="
          height: 60px;
          background: #409eff;
          color: white;
          display: flex;
          align-items: center;
        "
      >
        <h2 style="margin: 0">风险地图系统</h2>
        <div style="margin-left: auto">
          <el-button type="primary" size="small">登录</el-button>
        </div>
      </el-header>

      <el-container>
        <!-- 侧边栏 -->
        <el-aside style="width: 300px; background: #f5f5f5; padding: 20px">
          <el-card shadow="never">
            <template #header>
              <span>系统功能</span>
            </template>
            <el-button type="primary" style="width: 100%; margin-bottom: 10px">
              <el-icon><Plus /></el-icon>
              上报风险事件
            </el-button>
            <el-button style="width: 100%; margin-bottom: 10px">
              <el-icon><List /></el-icon>
              风险事件列表
            </el-button>
            <el-button style="width: 100%">
              <el-icon><Setting /></el-icon>
              系统设置
            </el-button>
          </el-card>

          <el-card shadow="never" style="margin-top: 20px">
            <template #header>
              <span>图层控制</span>
            </template>
            <el-checkbox v-model="showDangerLayer">风险事件图层</el-checkbox>
          </el-card>
        </el-aside>

        <!-- 主内容区域 -->
        <el-main style="padding: 0">
          <div
            ref="cesiumContainer"
            style="width: 100%; height: 100%"
            class="cesium-container"
          >
            <!-- Cesium地图将在这里渲染 -->
          </div>
        </el-main>
      </el-container>
    </el-container>
  </div>
</template>

<script setup lang="ts">
import { ref, onMounted, onUnmounted } from "vue";
import { ElMessage } from "element-plus";
import { Plus, List, Setting } from "@element-plus/icons-vue";

const cesiumContainer = ref<HTMLElement>();
const showDangerLayer = ref(true);

let viewer: any = null;

onMounted(async () => {
  try {
    // 动态导入Cesium，避免SSR问题
    const Cesium = await import("cesium");

    if (cesiumContainer.value) {
      // 创建Cesium Viewer
      viewer = new Cesium.Viewer(cesiumContainer.value, {
        terrainProvider: await Cesium.createWorldTerrainAsync(),
        baseLayerPicker: false,
        vrButton: false,
        sceneModePicker: false,
        navigationHelpButton: false,
        animation: false,
        timeline: false,
        fullscreenButton: false,
        geocoder: false,
        homeButton: false,
      });

      // 设置初始视角（中国区域）
      viewer.camera.setView({
        destination: Cesium.Cartesian3.fromDegrees(116.3974, 39.9093, 1000000),
      });

      ElMessage.success("地图初始化成功");
    }
  } catch (error) {
    console.error("Failed to initialize Cesium:", error);
    ElMessage.error("地图初始化失败");
  }
});

onUnmounted(() => {
  if (viewer) {
    viewer.destroy();
    viewer = null;
  }
});
</script>

<style scoped>
.map-container {
  height: 100vh;
  width: 100%;
}

.cesium-container {
  position: relative;
}

/* 隐藏Cesium的默认UI元素 */
:deep(.cesium-viewer-bottom) {
  display: none;
}

:deep(.cesium-widget-credits) {
  display: none;
}
</style>
