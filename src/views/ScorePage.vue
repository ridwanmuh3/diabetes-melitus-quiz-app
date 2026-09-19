<script setup>
import { computed, ref, onMounted } from 'vue'
import { useRouter } from 'vue-router'
import { useQuiz } from '../stores/quiz'
import { submitScore, fetchLeaderboard } from '../lib/quizApi'
import { isSupabaseConfigured } from '../lib/supabase'
import BaseButton from '../components/BaseButton.vue'
import Badge from '../components/Badge.vue'

const router = useRouter()
const quiz = useQuiz()

const roundedScore = computed(() => Math.round(quiz.score.value))

const greetText = computed(() => {
  const s = roundedScore.value
  if (s < 50) return 'Ups, nilaimu kurang memuaskan'
  if (s < 75) return 'Yeay, nilaimu cukup memuaskan'
  return 'Wow, nilaimu memuaskan'
})

// Tier selebrasi: tint kanvas (fail/fair) atau indigo + amber glow (excellent)
const tier = computed(() => {
  const s = roundedScore.value
  if (s < 50) {
    return {
      key: 'fail',
      headerBg: 'bg-danger-bg',
      headingText: 'text-danger',
      subText: 'text-body',
      badgeClass: 'bg-card text-danger border border-danger/30',
      confettiOpacity: 'opacity-10',
      illustration: '/img/sad.png',
      illustrationAlt: 'Wajah sedih',
      hint: 'Pelajari lagi pembahasannya, lalu coba lagi. Kamu pasti bisa!',
    }
  }
  if (s < 75) {
    return {
      key: 'fair',
      headerBg: 'bg-secondary-subtle',
      headingText: 'text-ink',
      subText: 'text-body',
      badgeClass: 'bg-card text-primary border border-primary/30',
      confettiOpacity: 'opacity-25',
      illustration: '/img/smile.png',
      illustrationAlt: 'Wajah tersenyum',
      hint: 'Bagus! Sedikit lagi menuju nilai sempurna.',
    }
  }
  return {
    key: 'excellent',
    headerBg: 'bg-primary',
    headingText: 'text-paper',
    subText: 'text-paper/85',
    badgeClass: 'bg-paper/15 text-paper',
    confettiOpacity: 'opacity-40',
    illustration: '/img/gold-cup.png',
    illustrationAlt: 'Piala emas',
    hint: 'Luar biasa! Pertahankan dan tantang temanmu!',
  }
})

const myRank = computed(() => {
  if (myScoreId.value == null) return -1
  return leaderboard.value.findIndex((row) => row.id === myScoreId.value)
})

const leaderboard = ref([])
const lbLoading = ref(false)
const lbError = ref('')
const myScoreId = ref(null)

function goHome() {
  quiz.resetAll()
  router.push('/')
}

function tryAgain() {
  if (!quiz.username.value.trim()) {
    quiz.resetAll()
    router.push('/')
    return
  }
  quiz.startQuiz(quiz.username.value)
  router.push('/quiz')
}

onMounted(async () => {
  if (!isSupabaseConfigured) return
  // Idempotency guard: submit sekali per penyelesaian kuis (per run)
  const submitKey = `dm-quiz-submitted-run-${quiz.runId.value}`
  try {
    if (!sessionStorage.getItem(submitKey)) {
      const row = await submitScore({
        username: quiz.username.value,
        score: roundedScore.value,
        correctCount: quiz.correctAnswers.value,
        wrongCount: quiz.wrongAnswers.value,
        total: quiz.totalQuestions,
      })
      if (row && !row.skipped) myScoreId.value = row.id
      sessionStorage.setItem(submitKey, '1')
    }
  } catch {
    // skor lokal tetap tampil; submit bisa dicoba lagi saat reload
  }
  lbLoading.value = true
  try {
    // force: pastikan skor yang baru disubmit langsung terlihat
    const { rows } = await fetchLeaderboard(10, { force: true })
    leaderboard.value = rows
  } catch {
    lbError.value = 'Gagal memuat papan peringkat. Periksa koneksi lalu muat ulang.'
  } finally {
    lbLoading.value = false
  }
})

async function reloadLeaderboard() {
  lbLoading.value = true
  lbError.value = ''
  try {
    const { rows } = await fetchLeaderboard(10, { force: true })
    leaderboard.value = rows
  } catch {
    lbError.value = 'Gagal memuat papan peringkat. Periksa koneksi lalu muat ulang.'
  } finally {
    lbLoading.value = false
  }
}
</script>

<template>
  <div class="w-full max-w-full flex flex-col items-center mb-16">
    <header :class="['relative w-full flex justify-center items-center py-10 px-4 overflow-hidden transition-colors duration-300', tier.headerBg]">
      <img
        src="/img/cofetti.svg"
        alt=""
        aria-hidden="true"
        :class="['absolute inset-0 w-full h-full object-cover pointer-events-none', tier.confettiOpacity]"
        loading="lazy"
      />
      <div class="relative flex flex-col items-center gap-2 max-w-105 text-center">
        <img
          :src="tier.illustration"
          :alt="tier.illustrationAlt"
          width="72"
          height="72"
          fetchpriority="high"
        />
        <h1 class="font-display font-bold tracking-tight">
          <span :class="['block text-4xl text-pretty', tier.headingText]">{{ greetText }}</span>
          <span class="block text-3xl text-accent mt-1">{{ quiz.username.value }}</span>
        </h1>
        <p :class="['text-base font-medium text-pretty', tier.subText]">{{ tier.hint }}</p>
        <p
          v-if="isSupabaseConfigured && myRank >= 0"
          :class="['mt-1 inline-flex items-center gap-1.5 font-semibold text-sm rounded-full px-4 py-1.5', tier.badgeClass]"
          aria-live="polite"
        >
          Peringkatmu #{{ myRank + 1 }} dari 10 besar
        </p>
      </div>
    </header>

    <main
      class="flex flex-col justify-center items-center gap-8 w-full max-w-105 min-h-auto"
    >
      <div class="flex flex-col gap-0 w-full h-full px-4">
        <!-- Score -->
        <div class="flex justify-center items-center p-8">
          <div
            class="bg-accent text-center px-9 py-6 rounded-2xl"
          >
            <p class="font-display text-5xl text-ink font-bold leading-none">
              {{ roundedScore }}
            </p>
            <p class="text-ink text-sm font-semibold mt-1">dari 100</p>
          </div>
        </div>

        <!-- Statistics: stack vertikal di 360px -->
        <div class="w-full">
          <h2 class="text-ink font-semibold text-2xl tracking-tight mb-2">Statistik</h2>
          <div class="flex flex-col min-[420px]:flex-row justify-center gap-2 w-full">
            <div
              class="relative flex-1 bg-card border border-hairline px-7 py-4 rounded-card overflow-hidden"
            >
              <p
                class="relative z-10 text-center font-display text-5xl font-bold text-ink mb-1"
              >
                {{ quiz.correctAnswers.value }}
              </p>
              <p
                class="relative z-10 text-center text-body font-semibold text-lg"
              >
                Jumlah benar
              </p>
              <img
                class="absolute z-1 left-0 bottom-0 opacity-20"
                src="/img/checkmark.png"
                alt=""
                width="64"
                height="64"
                loading="lazy"
              />
            </div>
            <div
              class="relative flex-1 bg-card border border-hairline px-7 py-4 rounded-card overflow-hidden"
            >
              <p
                class="relative z-10 text-center font-display text-5xl font-bold text-ink mb-1"
              >
                {{ quiz.wrongAnswers.value }}
              </p>
              <p
                class="relative z-10 text-center text-body font-semibold text-lg"
              >
                Jumlah salah
              </p>
              <img
                class="absolute z-1 left-0 bottom-0 opacity-20"
                src="/img/cross.png"
                alt=""
                width="64"
                height="64"
                loading="lazy"
              />
            </div>
          </div>
        </div>

        <!-- Leaderboard Top 10 inline -->
        <section v-if="isSupabaseConfigured" class="w-full mt-6" aria-labelledby="lb-title">
          <div class="flex items-center gap-2 mb-2">
            <img src="/img/gold-cup.png" alt="" width="28" height="28" loading="lazy" />
            <h2 id="lb-title" class="text-ink font-semibold text-2xl tracking-tight">
              Papan peringkat
            </h2>
          </div>
          <div v-if="lbLoading" class="text-body text-base py-4" aria-live="polite">
            Memuat papan peringkat…
          </div>
          <div v-else-if="lbError" class="flex flex-col gap-2 py-2">
            <p class="text-danger text-base" role="alert">{{ lbError }}</p>
            <button
              type="button"
              class="self-start underline font-semibold text-primary"
              @click="reloadLeaderboard"
            >
              Coba lagi
            </button>
          </div>
          <ol v-else-if="leaderboard.length" class="flex flex-col gap-2">
            <li
              v-for="(row, i) in leaderboard"
              :key="row.id ?? `${row.username}-${row.created_at}-${i}`"
              class="flex items-center justify-between gap-3 bg-card border border-hairline rounded-card px-4 py-3 transition duration-200"
              :class="row.id === myScoreId ? 'border-primary shadow-focus' : ''"
            >
              <span class="flex items-center gap-3 min-w-0">
                <span
                  v-if="i < 3"
                  :class="[
                    'w-7 h-7 shrink-0 rounded-full flex items-center justify-center text-sm font-bold',
                    i === 0 ? 'bg-medal-gold text-ink' : i === 1 ? 'bg-medal-silver text-ink' : 'bg-medal-bronze text-paper',
                  ]"
                  aria-hidden="true"
                >{{ i + 1 }}</span>
                <span v-else class="font-semibold text-charcoal w-7 text-center shrink-0">{{ i + 1 }}</span>
                <span class="font-semibold text-ink truncate">
                  {{ row.username }}
                  <Badge v-if="row.id === myScoreId" variant="primary" class="ml-1 align-middle">Kamu</Badge>
                </span>
              </span>
              <span class="font-display font-bold text-primary shrink-0">{{ Math.round(row.score) }}</span>
            </li>
          </ol>
          <p v-else class="text-body text-base py-2">
            Belum ada skor tersimpan. Jadilah yang pertama!
          </p>
        </section>
      </div>

      <!-- Action Buttons -->
      <div class="flex flex-col gap-3 w-full px-4">
        <BaseButton @click="goHome">
          Kembali ke halaman utama
        </BaseButton>
        <BaseButton variant="secondary" @click="tryAgain">
          Coba lagi
        </BaseButton>
      </div>
    </main>
  </div>
</template>
