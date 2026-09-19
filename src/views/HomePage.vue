<script setup>
import { ref, useTemplateRef, watch, nextTick } from 'vue'
import { useRouter } from 'vue-router'
import { useQuiz } from '../stores/quiz'
import BaseButton from '../components/BaseButton.vue'
import Badge from '../components/Badge.vue'

const router = useRouter()
const { startQuiz, ensureQuestionsLoaded } = useQuiz()

const showPopup = ref(false)
const usernameInput = ref('')
const nameError = ref('')
const starting = ref(false)
const nameInputEl = useTemplateRef('nameInputEl')

function openPopup() {
  showPopup.value = true
  nameError.value = ''
  nextTick(() => nameInputEl.value?.focus())
}

function closePopup() {
  if (starting.value) return
  showPopup.value = false
  nameError.value = ''
}

function onEscape() {
  closePopup()
}

watch(showPopup, (open) => {
  if (open) {
    document.addEventListener('keydown', onEscapeKey)
  } else {
    document.removeEventListener('keydown', onEscapeKey)
  }
})

function onEscapeKey(e) {
  if (e.key === 'Escape') closePopup()
}

const RESERVED_NAMES = ['__probe__', 'probe', 'admin', 'test', 'null', 'undefined']

function validateName() {
  const name = usernameInput.value.trim().replace(/\s+/g, ' ')
  if (name.length < 2) {
    nameError.value = 'Nama minimal 2 karakter.'
    return null
  }
  if (RESERVED_NAMES.includes(name.toLowerCase())) {
    nameError.value = 'Nama ini tidak bisa dipakai. Pilih nama lain.'
    return null
  }
  return name
}

async function handleNext() {
  const name = validateName()
  if (!name) {
    nextTick(() => nameInputEl.value?.focus())
    return
  }
  starting.value = true
  try {
    await ensureQuestionsLoaded()
  } finally {
    starting.value = false
  }
  startQuiz(name)
  router.push('/quiz')
}
</script>

<template>
  <div class="relative w-full min-h-screen max-w-full">
    <header
      class="w-full flex justify-center items-center border-b border-hairline px-7 py-2 fixed z-10 bg-card/80 backdrop-blur-xl max-w-full"
    >
      <div class="w-full flex justify-between items-center max-w-105">
        <div class="w-full h-full flex-1 max-w-14 max-h-14 mr-5 shrink-0">
          <a href="#" aria-label="Beranda Kuis Diabetes Melitus">
            <picture>
              <source srcset="/img/logo_poltek.webp" type="image/webp" />
              <img
                src="/img/logo_poltek.png"
                alt="Logo Poltekkes"
                width="56"
                height="56"
              />
            </picture>
          </a>
        </div>
        <nav class="w-full flex-1 flex justify-end items-center gap-5" aria-label="Navigasi utama">
          <Badge variant="neutral">Halo, learners!</Badge>
        </nav>
      </div>
    </header>

    <main class="w-full pt-20 py-4 px-7 flex justify-center items-center max-w-full">
      <div class="flex flex-col py-3 justify-center items-center gap-1 w-full max-w-105">
        <div class="flex justify-center flex-1 gap-4">
          <div class="rounded-full bg-bone p-6 ring-4 ring-accent/30">
            <picture>
              <source srcset="/img/hero-img.webp" type="image/webp" />
              <img
                src="/img/hero-img.png"
                alt="Ilustrasi belajar kesehatan"
                width="120"
                height="120"
                fetchpriority="high"
              />
            </picture>
          </div>
        </div>
        <div class="flex flex-col flex-1 gap-2">
          <h1 class="font-display text-5xl font-bold tracking-tight capitalize text-pretty">
            <span class="text-primary me-2">Kuis</span>
            <span class="text-ink leading-tight">diabetes melitus</span>
          </h1>
          <p class="text-body text-lg text-left text-pretty">
            Yuk, kerjakan kuis diabetes melitus ini. Dijamin membuat kamu lebih
            paham lagi terkait materi ini.
          </p>
          <ul class="flex flex-wrap gap-2 mt-3" aria-label="Fitur kuis">
            <li><Badge variant="info">10 soal seru</Badge></li>
            <li><Badge variant="success">Ada pembahasan</Badge></li>
            <li><Badge variant="warning">Papan peringkat</Badge></li>
          </ul>
          <BaseButton class="mt-5" type="button" @click="openPopup">
            <span class="w-7" aria-hidden="true">
              <img src="/img/play.png" alt="" width="28" height="28" />
            </span>
            <span>Mulai main</span>
          </BaseButton>
        </div>
      </div>
    </main>

    <footer class="flex justify-center px-7 py-4 pb-12 bg-card border-t border-divider">
      <p class="font-semibold text-body text-center text-sm">
        Designed with <span class="text-danger" aria-hidden="true">&#x2764;</span>
        <span class="sr-only">dengan cinta</span> oleh
        <span class="text-primary">Kelompok 2</span>
      </p>
    </footer>

    <Transition
      enter-active-class="transition-opacity duration-200 ease-in-out"
      leave-active-class="transition-opacity duration-200 ease-in-out"
      enter-from-class="opacity-0"
      leave-to-class="opacity-0"
    >
      <div
        v-if="showPopup"
        class="fixed inset-0 z-30 flex justify-center items-center px-4"
        role="dialog"
        aria-modal="true"
        aria-labelledby="popup-title"
      >
        <div
          class="fixed inset-0 bg-overlay transition-opacity duration-200"
          @click="closePopup"
        ></div>
        <div
          class="relative z-40 w-full max-w-sm min-h-fit p-7 bg-card rounded-xl border border-hairline shadow-modal flex flex-col justify-between gap-5"
        >
          <div class="flex items-center justify-between">
            <h2 id="popup-title" class="font-display text-ink text-xl font-semibold tracking-tight">
              Masukkan nama Anda
            </h2>
            <button
              class="cursor-pointer p-2.5 -m-1.5 min-w-11 min-h-11 flex items-center justify-center rounded-md text-muted hover:bg-bone hover:text-ink transition duration-150"
              type="button"
              aria-label="Tutup"
              @click="closePopup"
            >
              <img src="/img/close-x.png" alt="" width="24" height="24" />
            </button>
          </div>
          <div class="flex flex-col gap-2">
            <label class="text-sm font-medium text-charcoal" for="username">Nama Anda</label>
            <input
              id="username"
              ref="nameInputEl"
              v-model="usernameInput"
              class="bg-card text-ink text-base rounded border border-strong h-10 py-2.5 px-4 placeholder:text-muted transition duration-150 hover:border-charcoal focus:outline-none focus:border-primary focus:shadow-focus"
              :class="nameError ? 'border-danger focus:border-danger' : ''"
              type="text"
              maxlength="50"
              minlength="2"
              autocomplete="name"
              placeholder="Nama lengkap"
              :aria-invalid="nameError ? 'true' : 'false'"
              :aria-describedby="nameError ? 'username-error' : undefined"
              @keyup.enter="handleNext"
            />
            <p
              v-if="nameError"
              id="username-error"
              class="text-danger text-sm font-medium"
              role="alert"
            >
              {{ nameError }}
            </p>
          </div>
          <div class="flex">
            <BaseButton type="button" :disabled="starting" @click="handleNext">
              {{ starting ? 'Memuat soal…' : 'Lanjutkan' }}
            </BaseButton>
          </div>
        </div>
      </div>
    </Transition>
  </div>
</template>
