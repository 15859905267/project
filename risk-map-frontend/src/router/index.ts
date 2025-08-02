import { createRouter, createWebHistory } from "vue-router";
import type { RouteRecordRaw } from "vue-router";

const routes: RouteRecordRaw[] = [
  {
    path: "/",
    redirect: "/map",
  },
  {
    path: "/map",
    name: "Map",
    component: () => import("@/views/MapView.vue"),
    meta: {
      title: "风险地图",
    },
  },
];

const router = createRouter({
  history: createWebHistory(),
  routes,
});

export default router;
