<script setup>
import { ref, computed, nextTick, useTemplateRef, watch } from 'vue'
import { useRouter } from 'vue-router'
import { useQuiz } from '../stores/quiz'
import BaseButton from '../components/BaseButton.vue'

const router = useRouter()
const quiz = useQuiz()

const selectedIndex = ref(-1)
const showSolution = ref(false)
const answered = ref(false)
const questionHeadingEl = useTemplateRef('questionHeadingEl')
const solutionHeadingEl = useTemplateRef('solutionHeadingEl')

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

// Nilai polos untuk template (auto-unwrap aman di v-for/aria)
const currentStep = computed(() => quiz.questionNumber.value)
const totalSteps = computed(() => quiz.totalQuestions)

function selectAnswer(index) {
  if (answered.value) return
  selectedIndex.value = index
}

function onOptionKeydown(e, index) {
  const total = quiz.currentQuestion.value?.answers.length ?? 0
  if (e.key === 'ArrowDown' || e.key === 'ArrowRight') {
    e.preventDefault()
    const next = (index + 1) % total
    document.getElementById(`option-${next}`)?.focus()
  } else if (e.key === 'ArrowUp' || e.key === 'ArrowLeft') {
    e.preventDefault()
    const prev = (index - 1 + total) % total
    document.getElementById(`option-${prev}`)?.focus()
  }
}

function submitAnswer() {
  if (selectedIndex.value < 0 || answered.value) return
  answered.value = true
  quiz.submitAnswer(selectedIndex.value)
  showSolution.value = true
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
}

watch(showSolution, (solved) => {
  nextTick(() => {
    if (solved) {
      solutionHeadingEl.value?.focus()
      document.getElementById('pembahasan')?.scrollIntoView({ behavior: 'smooth', block: 'start' })
    } else {
      questionHeadingEl.value?.focus()
    }
  })
})
</script>

<template>
  <div class="relative w-full max-w-full min-h-screen flex flex-col items-center">
    <!-- Progress -->
    <div class="w-full max-w-105 px-4 pt-5">
      <div class="flex items-center justify-between gap-3 mb-2.5">
        <p class="text-primary font-semibold text-xs tracking-[0.02em]" aria-live="polite">
          Soal {{ currentStep }} dari {{ totalSteps }}
        </p>
        <p v-if="quiz.questionSource.value === 'local'" class="text-xs text-muted font-medium shrink-0 ms-3">
          Mode offline
        </p>
      </div>
      <div
        class="flex gap-1"
        role="progressbar"
        :aria-valuenow="currentStep"
        aria-valuemin="1"
        :aria-valuemax="totalSteps"
        :aria-label="`Soal ${currentStep} dari ${totalSteps}`"
      >
        <div
          v-for="n in totalSteps"
          :key="n"
          :class="[
            'h-1.5 flex-1 rounded-full transition duration-300 ease-out',
            n < currentStep
              ? 'bg-secondary'
              : n === currentStep
                ? 'bg-primary'
                : 'bg-hairline',
          ]"
        ></div>
      </div>
    </div>

    <Transition
      enter-active-class="transition-opacity duration-200 ease-in-out"
      leave-active-class="transition-opacity duration-200 ease-in-out"
      enter-from-class="opacity-0"
      leave-to-class="opacity-0"
      mode="out-in"
    >
      <!-- Question View -->
      <article
        v-if="!showSolution"
        key="quiz"
        class="w-full max-w-105 h-auto px-4 pt-5 pb-28 flex flex-col gap-4"
      >
        <div class="flex flex-col gap-3">
          <h2
            ref="questionHeadingEl"
            tabindex="-1"
            class="font-display text-ink text-xl font-semibold tracking-tight text-left outline-none"
          >
            Soal {{ quiz.questionNumber.value }}
          </h2>
          <p
            class="text-base text-body text-left text-pretty leading-7.5"
            v-html="quiz.currentQuestion.value?.text"
          ></p>
          <div
            v-if="quiz.currentQuestion.value?.image"
            class="max-w-full max-h-75 flex justify-center py-2"
          >
            <img
              :src="quiz.currentQuestion.value.image"
              alt="Gambar pendukung soal"
              class="rounded-card border border-hairline"
              loading="lazy"
              width="420"
              height="280"
            />
          </div>
        </div>

        <!-- Answer Options -->
        <fieldset class="flex flex-col gap-3">
          <legend class="sr-only">
            Pilihan jawaban soal {{ quiz.questionNumber.value }}
          </legend>
          <div
            v-for="(answer, index) in quiz.currentQuestion.value?.answers"
            :key="index"
            :id="`option-${index}`"
            tabindex="0"
            role="radio"
            :aria-checked="selectedIndex === index ? 'true' : 'false'"
            :class="[
              'relative px-4 py-4 flex items-center gap-3 bg-card border rounded-card cursor-pointer transition duration-200 outline-none active:scale-[0.99] focus-visible:shadow-focus',
              selectedIndex === index
                ? 'border-primary bg-primary-subtle'
                : 'border-hairline hover:border-strong hover:shadow-lift',
            ]"
            @click="selectAnswer(index)"
            @keydown="onOptionKeydown($event, index)"
            @keydown.enter.prevent="selectAnswer(index)"
            @keydown.space.prevent="selectAnswer(index)"
          >
            <span
              :class="[
                'w-[18px] h-[18px] shrink-0 rounded-full border-[1.5px] border-solid flex items-center justify-center transition duration-150',
                selectedIndex === index ? 'border-primary' : 'border-strong',
              ]"
              aria-hidden="true"
            >
              <span
                v-if="selectedIndex === index"
                class="block w-2 h-2 bg-primary rounded-full"
              ></span>
            </span>
            <p class="text-ink text-base text-left whitespace-pre-line">{{ answer }}</p>
          </div>
        </fieldset>

        <!-- Submit Button: selalu render, anti layout-shift -->
        <div class="fixed bottom-0 inset-x-0 z-10 bg-card/95 backdrop-blur border-t border-hairline px-4 py-3">
          <div class="max-w-105 mx-auto">
            <BaseButton type="button" :disabled="selectedIndex < 0" @click="submitAnswer">
              Jawab sekarang
            </BaseButton>
          </div>
        </div>
      </article>

      <!-- Solution View -->
      <article
        v-else
        key="solution"
        class="w-full max-w-105 h-auto px-4 pt-4 pb-28 items-center justify-center flex flex-col gap-8"
      >
        <h1
          ref="solutionHeadingEl"
          tabindex="-1"
          class="font-display text-ink text-4xl font-bold tracking-tight leading-[1.05] text-center outline-none"
          aria-live="polite"
        >
          <template v-if="!isCorrect">
            Ups, jawaban kamu <br />
            <span class="text-danger">
              Masih salah
              <img class="inline animate-pop" src="/img/sad.png" alt="" width="32" height="32" loading="lazy" />
            </span>
          </template>
          <template v-else>
            Yeay, jawaban kamu <br />
            <span class="text-success">
              Sudah benar
              <img class="inline animate-pop" src="/img/smile.png" alt="" width="32" height="32" loading="lazy" />
            </span>
          </template>
        </h1>

        <div class="w-full text-body flex flex-col text-lg gap-4">
          <!-- Question -->
          <div class="flex flex-col">
            <h2 class="font-semibold text-lg text-ink">Soal</h2>
            <p
              class="leading-7.5 text-base text-left text-pretty"
              v-html="quiz.currentQuestion.value?.text"
            ></p>
          </div>

          <div class="flex flex-col gap-5">
            <!-- User's Wrong Answer -->
            <div v-if="!isCorrect" class="flex flex-col gap-1.5">
              <h2 class="font-semibold text-lg text-ink">Jawaban kamu</h2>
              <div
                class="relative w-full py-5 px-5 bg-danger-bg border border-danger rounded-card flex items-center justify-between"
              >
                <p class="text-base leading-7.5 whitespace-pre-line text-ink">{{ selectedAnswerText }}</p>
                <div class="absolute w-fit z-2 -right-3.5 -top-3.5" aria-hidden="true">
                  <img
                    class="select-none"
                    src="/img/cancel-bg.png"
                    alt=""
                    width="32"
                    height="32"
                    loading="lazy"
                    draggable="false"
                  />
                </div>
              </div>
            </div>

            <!-- Correct Answer -->
            <div class="flex flex-col gap-1.5">
              <h2 class="font-semibold text-lg text-ink">
                {{ isCorrect ? 'Jawaban kamu' : 'Jawaban yang benar' }}
              </h2>
              <div
                class="relative w-full py-5 px-5 bg-success-bg border border-success rounded-card flex items-center justify-between"
              >
                <p class="flex-1 basis-62.5 overflow-hidden text-base leading-7.5 whitespace-pre-line text-ink">
                  {{ isCorrect ? selectedAnswerText : correctAnswerText }}
                </p>
                <div class="absolute z-2 -right-3.5 -top-3.5" aria-hidden="true">
                  <img
                    class="select-none"
                    src="/img/checkmark-bg.png"
                    alt=""
                    width="32"
                    height="32"
                    loading="lazy"
                    draggable="false"
                  />
                </div>
              </div>
            </div>
          </div>

          <!-- Explanation -->
          <div id="pembahasan" class="flex flex-col scroll-mt-24">
            <h2 class="font-semibold text-lg text-ink">Pembahasan</h2>
            <div
              class="prose-quiz text-left text-pretty text-base leading-7.5"
              v-html="quiz.currentQuestion.value?.explanation"
            ></div>
          </div>
        </div>

        <!-- Sticky lanjut -->
        <div class="fixed bottom-0 inset-x-0 z-10 bg-card/95 backdrop-blur border-t border-hairline px-4 py-3">
          <div class="max-w-105 mx-auto">
            <BaseButton type="button" @click="handleNext">
              {{ quiz.isLastQuestion.value ? 'Lihat nilai' : 'Lanjut' }}
            </BaseButton>
          </div>
        </div>
      </article>
    </Transition>
  </div>
</template>
