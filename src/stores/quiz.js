import { ref, computed, readonly } from 'vue'
import { questions as localQuestions } from '../data/questions'
import { fetchQuestions } from '../lib/quizApi'
import { isSupabaseConfigured } from '../lib/supabase'

const STORAGE_KEY = 'dm-quiz-progress-v1'

const runId = ref(0)

const username = ref('')
const currentQuestionIndex = ref(0)
const correctAnswers = ref(0)
const wrongAnswers = ref(0)
const quizStatus = ref('idle') // 'idle' | 'inProgress' | 'completed'
const questions = ref(localQuestions)
const questionSource = ref('local') // 'local' | 'supabase'
const questionsLoading = ref(false)
const questionsError = ref('')

function persist() {
  try {
    localStorage.setItem(
      STORAGE_KEY,
      JSON.stringify({
        username: username.value,
        index: currentQuestionIndex.value,
        benar: correctAnswers.value,
        salah: wrongAnswers.value,
        status: quizStatus.value,
        runId: runId.value,
      }),
    )
  } catch {
    // mode privat / storage penuh — kuis tetap jalan tanpa persistensi
  }
}

function clearPersist() {
  try {
    localStorage.removeItem(STORAGE_KEY)
  } catch {
    // abaikan
  }
}

function restore() {
  try {
    const raw = localStorage.getItem(STORAGE_KEY)
    if (!raw) return
    const s = JSON.parse(raw)
    if (typeof s.username === 'string') username.value = s.username.slice(0, 50)
    if (Number.isInteger(s.index) && s.index >= 0) currentQuestionIndex.value = s.index
    if (Number.isInteger(s.benar) && s.benar >= 0) correctAnswers.value = s.benar
    if (Number.isInteger(s.salah) && s.salah >= 0) wrongAnswers.value = s.salah
    if (s.status === 'inProgress' || s.status === 'completed') quizStatus.value = s.status
    if (Number.isInteger(s.runId) && s.runId >= 0) runId.value = s.runId
    // Jaga index tetap dalam rentang soal lokal (sebelum fetch Supabase)
    if (currentQuestionIndex.value >= localQuestions.length) {
      currentQuestionIndex.value = localQuestions.length - 1
    }
  } catch {
    // cache rusak — mulai dari awal
  }
}

restore()

async function ensureQuestionsLoaded() {
  if (!isSupabaseConfigured || questionsLoading.value || questionSource.value === 'supabase') return
  questionsLoading.value = true
  questionsError.value = ''
  try {
    const rows = await fetchQuestions()
    if (Array.isArray(rows) && rows.length > 0) {
      questions.value = rows
      questionSource.value = 'supabase'
      if (currentQuestionIndex.value >= rows.length) {
        currentQuestionIndex.value = 0
      }
    }
  } catch {
    // Fallback: tetap pakai questions.js lokal agar kuis jalan offline
    questionsError.value = 'Gagal memuat soal terbaru, memakai soal offline.'
    questions.value = localQuestions
    questionSource.value = 'local'
  } finally {
    questionsLoading.value = false
  }
}

export function useQuiz() {
  const totalQuestions = computed(() => questions.value.length)
  const currentQuestion = computed(() => questions.value[currentQuestionIndex.value])
  const questionNumber = computed(() => currentQuestionIndex.value + 1)
  const isLastQuestion = computed(
    () => currentQuestionIndex.value >= questions.value.length - 1,
  )
  const score = computed(() => {
    if (questions.value.length === 0) return 0
    return Math.round((correctAnswers.value / questions.value.length) * 100)
  })
  const isInProgress = computed(() => quizStatus.value === 'inProgress')
  const isCompleted = computed(() => quizStatus.value === 'completed')

  function startQuiz(name) {
    username.value = name.slice(0, 50)
    currentQuestionIndex.value = 0
    correctAnswers.value = 0
    wrongAnswers.value = 0
    quizStatus.value = 'inProgress'
    runId.value++
    persist()
  }

  function submitAnswer(answerIndex) {
    if (quizStatus.value !== 'inProgress') return
    const q = currentQuestion.value
    if (!q || answerIndex < 0 || answerIndex >= q.answers.length) return

    if (answerIndex === q.correctAnswerIndex) {
      correctAnswers.value++
    } else {
      wrongAnswers.value++
    }
    persist()
  }

  function nextQuestion() {
    if (quizStatus.value !== 'inProgress') return
    if (isLastQuestion.value) {
      quizStatus.value = 'completed'
      persist()
      return
    }
    currentQuestionIndex.value++
    persist()
  }

  function resetAll() {
    username.value = ''
    currentQuestionIndex.value = 0
    correctAnswers.value = 0
    wrongAnswers.value = 0
    quizStatus.value = 'idle'
    clearPersist()
  }

  return {
    username: readonly(username),
    runId: readonly(runId),
    correctAnswers: readonly(correctAnswers),
    wrongAnswers: readonly(wrongAnswers),
    quizStatus: readonly(quizStatus),
    questions: readonly(questions),
    questionSource: readonly(questionSource),
    questionsLoading: readonly(questionsLoading),
    questionsError: readonly(questionsError),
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
    ensureQuestionsLoaded,
  }
}
