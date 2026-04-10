<script setup>
import { ref, computed, nextTick } from 'vue'
import { useRouter } from 'vue-router'
import { useQuiz } from '../stores/quiz'

const router = useRouter()
const quiz = useQuiz()

const selectedIndex = ref(-1)
const showSolution = ref(false)
const answered = ref(false)

const isCorrect = computed(
  () => selectedIndex.value === quiz.currentQuestion.value?.correctAnswerIndex,
)

const selectedAnswerText = computed(
  () => quiz.currentQuestion.value?.answers[selectedIndex.value] ?? '',
)

const correctAnswerText = computed(() => {
  const q = quiz.currentQuestion.value
  return q?.answers[q.correctAnswerIndex] ?? ''
})

function selectAnswer(index) {
  if (answered.value) return
  selectedIndex.value = index
}

function submitAnswer() {
  if (selectedIndex.value < 0 || answered.value) return
  answered.value = true
  quiz.submitAnswer(selectedIndex.value)
  showSolution.value = true
  nextTick(() => window.scrollTo({ top: 0, behavior: 'smooth' }))
}

function handleNext() {
  quiz.nextQuestion()

  if (quiz.isCompleted.value) {
    router.push('/score')
    return
  }

  showSolution.value = false
  answered.value = false
  selectedIndex.value = -1
  nextTick(() => window.scrollTo({ top: 0, behavior: 'smooth' }))
}
</script>

<template>
  <div class="relative w-full max-w-full min-h-screen flex flex-col items-center">
    <Transition
      enter-active-class="transition-all duration-[400ms] ease-in-out"
      leave-active-class="transition-all duration-[400ms] ease-in-out"
      enter-from-class="opacity-0 translate-x-5"
      leave-to-class="opacity-0 -translate-x-5"
      mode="out-in"
    >
      <!-- Question View -->
      <article
        v-if="!showSolution"
        key="quiz"
        class="w-full max-w-105 h-auto px-4 py-12 flex flex-col gap-4"
      >
        <div class="flex flex-col gap-2">
          <h2 class="text-secondary font-bold text-sm">
            Pertanyaan {{ quiz.questionNumber.value }} dari
            {{ quiz.totalQuestions }}
          </h2>
          <div
            v-if="quiz.currentQuestion.value?.image"
            class="max-w-full max-h-75 flex justify-center py-2"
          >
            <img :src="quiz.currentQuestion.value.image" alt="Question image" />
          </div>
          <p
            class="text-base text-body text-justify leading-7.5"
            v-html="quiz.currentQuestion.value?.text"
          ></p>
        </div>

        <!-- Answer Options -->
        <div class="flex flex-col gap-4">
          <label
            v-for="(answer, index) in quiz.currentQuestion.value?.answers"
            :key="index"
            :class="[
              'relative px-5 py-5 flex items-center gap-4 border rounded-lg cursor-pointer transition-all ease-in-out duration-200',
              selectedIndex === index
                ? 'border-primary bg-option-box'
                : 'border-muted bg-white hover:bg-primary/15',
            ]"
            @click="selectAnswer(index)"
          >
            <span
              :class="[
                'w-5 h-5 shrink-0 rounded-full border border-solid',
                selectedIndex === index ? 'border-primary' : 'border-muted',
              ]"
            >
              <span
                v-if="selectedIndex === index"
                class="block w-3/5 h-3/5 mx-auto mt-[20%] bg-primary rounded-full"
              ></span>
            </span>
            <p class="text-body text-base text-justify whitespace-pre-line">{{ answer }}</p>
          </label>
        </div>

        <!-- Submit Button -->
        <Transition
          enter-active-class="transition-opacity duration-300 ease-in-out"
          leave-active-class="transition-opacity duration-300 ease-in-out"
          enter-from-class="opacity-0"
          leave-to-class="opacity-0"
        >
          <div v-if="selectedIndex >= 0" class="flex">
            <button
              class="w-full bg-primary py-4 text-off-white font-bold text-xl rounded-lg shadow-[inset_0_-7px_1px_rgba(31,54,75,0.4)] hover:shadow-none hover:bg-primary/90 transition-all ease-in-out duration-500"
              type="button"
              @click="submitAnswer"
            >
              Jawab Sekarang
            </button>
          </div>
        </Transition>
      </article>

      <!-- Solution View -->
      <article
        v-else
        key="solution"
        class="w-full max-w-105 h-auto px-4 py-12 items-center justify-center flex flex-col gap-8"
      >
        <h1 class="text-4xl text-body font-bold capitalize leading-11.25 text-center">
          <template v-if="!isCorrect">
            Oops, Jawaban Kamu <br />
            <span class="text-wrong">
              Masih Salah
              <img class="inline" src="/img/sad.png" alt="Sad" />
            </span>
          </template>
          <template v-else>
            Yay, Jawaban Kamu <br />
            <span class="text-correct">
              Sudah Benar
              <img class="inline" src="/img/smile.png" alt="Smile" />
            </span>
          </template>
        </h1>

        <div class="w-full text-body flex flex-col text-lg gap-4">
          <!-- Question -->
          <div class="flex flex-col">
            <h2 class="font-bold capitalize text-lg">soal</h2>
            <p
              class="leading-7.5 text-base text-justify"
              v-html="quiz.currentQuestion.value?.text"
            ></p>
          </div>

          <div class="flex flex-col gap-5">
            <!-- User's Wrong Answer -->
            <div v-if="!isCorrect" class="flex flex-col gap-1.5">
              <h2 class="font-bold text-lg capitalize">jawaban kamu</h2>
              <div
                class="relative w-full py-5 px-5 bg-wrong-box border border-wrong-border rounded-lg flex items-center justify-between"
              >
                <p class="text-base leading-7.5 whitespace-pre-line">{{ selectedAnswerText }}</p>
                <div class="absolute w-fit z-2 -right-3.5 -top-3.5">
                  <img
                    class="select-none"
                    src="/img/cancel-bg.png"
                    alt=""
                    draggable="false"
                  />
                </div>
              </div>
            </div>

            <!-- Correct Answer -->
            <div class="flex flex-col gap-1.5">
              <h2 class="font-bold text-lg capitalize">
                {{ isCorrect ? 'jawaban kamu' : 'jawaban yang benar' }}
              </h2>
              <div
                class="relative w-full py-5 px-5 bg-correct-box border border-correct-border rounded-lg flex items-center justify-between"
              >
                <p class="flex-1 basis-62.5 overflow-hidden text-base leading-7.5 whitespace-pre-line">
                  {{ isCorrect ? selectedAnswerText : correctAnswerText }}
                </p>
                <div class="absolute z-2 -right-3.5 -top-3.5">
                  <img
                    class="select-none"
                    src="/img/checkmark-bg.png"
                    alt=""
                    draggable="false"
                  />
                </div>
              </div>
            </div>
          </div>

          <!-- Explanation -->
          <div class="flex flex-col">
            <h2 class="font-bold text-lg capitalize">pembahasan</h2>
            <p
              class="text-justify text-base leading-7.5"
              v-html="quiz.currentQuestion.value?.explanation"
            ></p>
          </div>
        </div>

        <!-- Next Button -->
        <div class="w-full">
          <button
            class="flex shrink-0 max-w-full font-bold text-xl justify-center items-center gap-3 w-full py-4 bg-primary text-off-white rounded-lg transition-all ease-in-out duration-200 shadow-[inset_0_-7px_1px_rgba(31,54,75,0.6)] hover:shadow-none hover:bg-primary/90 capitalize"
            type="button"
            @click="handleNext"
          >
            {{ quiz.isLastQuestion.value ? 'submit now' : 'next question' }}
          </button>
        </div>
      </article>
    </Transition>
  </div>
</template>
