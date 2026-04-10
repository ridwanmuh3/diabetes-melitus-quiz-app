<script setup>
import { computed } from 'vue'
import { useRouter } from 'vue-router'
import { useQuiz } from '../stores/quiz'

const router = useRouter()
const quiz = useQuiz()

const greetText = computed(() => {
  const s = quiz.score.value
  if (s < 50) return 'Oops, Nilai Kamu kurang memuaskan\u{1F641}'
  if (s < 75) return 'Yay, Nilai Kamu Cukup Memuaskan\u{1F642}'
  return 'Wow, Nilai Kamu Memuaskan\u{1F973}'
})

function goHome() {
  quiz.resetAll()
  router.push('/')
}

function tryAgain() {
  quiz.startQuiz(quiz.username.value)
  router.push('/quiz')
}
</script>

<template>
  <div class="w-full max-w-full flex flex-col items-center mb-16">
    <header class="w-full flex justify-center items-center bg-primary py-10 px-4">
      <h1 class="text-center font-bold max-w-105">
        <p class="text-4xl capitalize text-white">{{ greetText }}</p>
        <span class="text-3xl text-score">{{ quiz.username.value }}</span>
      </h1>
    </header>

    <main
      class="flex flex-col justify-center items-center gap-8 w-full max-w-105 min-h-auto"
    >
      <div class="flex flex-col gap-0 w-full h-full px-4">
        <!-- Score -->
        <div class="flex justify-center items-center p-8">
          <div
            class="bg-score text-center px-9 py-6 rounded-2xl shadow-[inset_0_-5px_3px_rgba(31,54,75,0.3)]"
          >
            <span class="text-5xl text-primary font-bold">
              {{ quiz.score.value }}
            </span>
          </div>
        </div>

        <!-- Statistics -->
        <div class="w-full">
          <h2 class="text-body font-bold capitalize text-2xl mb-2">Statistik</h2>
          <div class="flex justify-center gap-2 flex-wrap w-full">
            <div
              class="relative flex-1 bg-statistics px-7 py-4 rounded-lg shadow-[inset_0_-5px_3px_rgba(31,54,75,0.3)]"
            >
              <p
                class="relative z-10 text-center text-5xl font-bold text-body mb-1"
              >
                {{ quiz.correctAnswers.value }}
              </p>
              <p
                class="relative z-10 text-center text-body capitalize font-bold text-lg text-nowrap"
              >
                jumlah benar
              </p>
              <img
                class="absolute z-1 left-0 bottom-0 opacity-30"
                src="/img/checkmark.png"
                alt=""
              />
            </div>
            <div
              class="relative flex-1 bg-statistics px-7 py-4 rounded-lg shadow-[inset_0_-5px_3px_rgba(31,54,75,0.3)]"
            >
              <p
                class="relative z-10 text-center text-5xl font-bold text-body mb-1"
              >
                {{ quiz.wrongAnswers.value }}
              </p>
              <p
                class="relative z-10 text-center text-body capitalize font-bold text-lg text-nowrap"
              >
                jumlah salah
              </p>
              <img
                class="absolute z-1 left-0 bottom-0 opacity-30"
                src="/img/cross.png"
                alt=""
              />
            </div>
          </div>
        </div>
      </div>

      <!-- Action Buttons -->
      <div class="flex flex-col gap-3 w-full px-4">
        <button
          class="w-full cursor-pointer text-center border border-primary py-4 font-bold text-xl rounded-lg bg-primary capitalize text-white transition-all ease-in-out duration-200 shadow-[inset_0_-6px_2px_rgba(31,54,75,0.6)] hover:shadow-none hover:bg-primary/90"
          @click="goHome"
        >
          kembali ke halaman utama
        </button>
        <button
          class="w-full cursor-pointer text-center border border-primary text-body py-4 font-bold text-xl capitalize rounded-lg hover:bg-slate-100"
          @click="tryAgain"
        >
          coba lagi?
        </button>
      </div>
    </main>
  </div>
</template>
