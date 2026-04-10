import { createRouter, createWebHashHistory } from "vue-router";
import { useQuiz } from "../stores/quiz";
import HomePage from "../views/HomePage.vue";

const routes = [
  { path: "/", name: "home", component: HomePage },
  {
    path: "/quiz",
    name: "quiz",
    component: () => import("../views/QuizPage.vue"),
  },
  {
    path: "/score",
    name: "score",
    component: () => import("../views/ScorePage.vue"),
  },
];

const router = createRouter({
  history: createWebHashHistory(),
  routes,
});

router.beforeEach((to) => {
  const { isInProgress, isCompleted } = useQuiz();

  if (to.name === "quiz" && !isInProgress.value) {
    return { name: "home" };
  }

  if (to.name === "score" && !isCompleted.value) {
    return { name: "home" };
  }
});

export default router;
