import { ref, computed, readonly } from "vue";
import { questions } from "../data/questions";

const username = ref("");
const currentQuestionIndex = ref(0);
const correctAnswers = ref(0);
const wrongAnswers = ref(0);
const quizStatus = ref("idle"); // 'idle' | 'inProgress' | 'completed'

export function useQuiz() {
  const totalQuestions = questions.length;
  const currentQuestion = computed(() => questions[currentQuestionIndex.value]);
  const questionNumber = computed(() => currentQuestionIndex.value + 1);
  const isLastQuestion = computed(
    () => currentQuestionIndex.value >= totalQuestions - 1,
  );
  const score = computed(() => (correctAnswers.value / totalQuestions) * 100);
  const isInProgress = computed(() => quizStatus.value === "inProgress");
  const isCompleted = computed(() => quizStatus.value === "completed");

  function startQuiz(name) {
    username.value = name.slice(0, 50);
    currentQuestionIndex.value = 0;
    correctAnswers.value = 0;
    wrongAnswers.value = 0;
    quizStatus.value = "inProgress";
  }

  function submitAnswer(answerIndex) {
    if (quizStatus.value !== "inProgress") return;
    const q = currentQuestion.value;
    if (!q || answerIndex < 0 || answerIndex >= q.answers.length) return;

    if (answerIndex === q.correctAnswerIndex) {
      correctAnswers.value++;
    } else {
      wrongAnswers.value++;
    }
  }

  function nextQuestion() {
    if (quizStatus.value !== "inProgress") return;
    if (isLastQuestion.value) {
      quizStatus.value = "completed";
      return;
    }
    currentQuestionIndex.value++;
  }

  function resetAll() {
    username.value = "";
    currentQuestionIndex.value = 0;
    correctAnswers.value = 0;
    wrongAnswers.value = 0;
    quizStatus.value = "idle";
  }

  return {
    username: readonly(username),
    correctAnswers: readonly(correctAnswers),
    wrongAnswers: readonly(wrongAnswers),
    quizStatus: readonly(quizStatus),
    totalQuestions,
    currentQuestion,
    questionNumber,
    isLastQuestion,
    score,
    isInProgress,
    isCompleted,
    startQuiz,
    submitAnswer,
    nextQuestion,
    resetAll,
  };
}
