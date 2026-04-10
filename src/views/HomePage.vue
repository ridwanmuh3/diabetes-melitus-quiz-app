<script setup>
import { ref } from 'vue'
import { useRouter } from 'vue-router'
import { useQuiz } from '../stores/quiz'

const router = useRouter()
const { startQuiz } = useQuiz()

const showPopup = ref(false)
const usernameInput = ref('')

function openPopup() {
  showPopup.value = true
}

function closePopup() {
  showPopup.value = false
}

function handleNext() {
  const name = usernameInput.value.trim()
  if (!name) {
    alert('Username tidak boleh kosong')
    return
  }
  startQuiz(name)
  router.push('/quiz')
}
</script>

<template>
  <div class="relative w-full min-h-screen max-w-full">
    <header
      class="w-full flex justify-center items-center border-b border-muted px-7 py-2 fixed z-10 bg-white max-w-full"
    >
      <div class="w-full flex justify-between items-center max-w-105">
        <div class="w-full h-full flex-1 max-w-14 max-h-14 mr-5 shrink-0">
          <a href="#">
            <img src="/img/logo_poltek.png" alt="Logo Poltek" />
          </a>
        </div>
        <nav class="w-full flex-1 flex justify-end items-center gap-5">
          <p class="text-primary capitalize text-lg font-bold">hello learners 👋</p>
        </nav>
      </div>
    </header>

    <main class="w-full pt-20 py-4 px-7 flex justify-center items-center max-w-full">
      <div class="flex flex-col py-3 justify-center items-center gap-1 w-full max-w-105">
        <div class="flex justify-end flex-1 gap-4 w-30">
          <img src="/img/hero-img.png" alt="Hero" />
        </div>
        <div class="flex flex-col flex-1 gap-2">
          <h1 class="text-5xl font-bold capitalize">
            <span class="text-secondary">kuis</span>
            <span class="text-primary leading-tight">diabetes mellitus</span>
          </h1>
          <p class="text-body text-lg">
            Yuu, kerjain kuis diabetes melitus ini👌, dijamin bisa membuat kamu lebih
            paham lagi terkait materi ini😉
          </p>
          <button
            class="flex shrink-0 max-w-full justify-center items-center gap-3 w-full mt-5 py-4 bg-primary text-off-white rounded-lg transition-all ease-in-out duration-200 shadow-[inset_0_-6px_3px_rgba(31,54,75,0.6)] hover:shadow-none hover:bg-primary/90"
            type="button"
            @click="openPopup"
          >
            <div class="w-7">
              <img src="/img/play.png" alt="Play" />
            </div>
            <span class="capitalize text-xl font-bold">play now</span>
          </button>
        </div>
      </div>
    </main>

    <footer class="flex justify-center px-7 py-4 pb-12 bg-white">
      <p class="font-bold text-body text-center">
        Designed with <span class="text-wrong">&#x2764;</span> By
        <span class="text-secondary">Kelompok 2</span>
      </p>
    </footer>

    <Transition
      enter-active-class="transition-opacity duration-300 ease-in-out"
      leave-active-class="transition-opacity duration-300 ease-in-out"
      enter-from-class="opacity-0"
      leave-to-class="opacity-0"
    >
      <div
        v-if="showPopup"
        class="fixed inset-0 z-30 flex justify-center items-center"
      >
        <div
          class="fixed inset-0 bg-body/40 transition-opacity duration-500"
          @click="closePopup"
        ></div>
        <div
          class="relative z-40 w-full max-w-sm min-h-fit py-6 px-7 bg-white rounded-lg flex flex-col justify-between gap-5"
        >
          <div class="flex self-end cursor-pointer" @click="closePopup">
            <img src="/img/close-x.png" alt="Close" />
          </div>
          <div class="flex flex-col gap-2">
            <label class="capitalize text-body text-lg" for="username">
              masukkan nama anda
            </label>
            <input
              id="username"
              v-model="usernameInput"
              class="border border-secondary rounded-lg text-body text-lg placeholder:opacity-60 py-3 px-4 transition ease-in-out duration-200 focus:bg-secondary/20"
              type="text"
              maxlength="50"
              placeholder="john doe"
              @keyup.enter="handleNext"
            />
          </div>
          <div class="flex self-end">
            <button
              class="bg-primary text-off-white text-lg font-bold capitalize rounded-lg px-5 py-2 transition-all ease-in-out duration-200 shadow-[inset_0_-6px_3px_rgba(31,54,75,0.6)] hover:shadow-none hover:bg-primary/90"
              type="button"
              @click="handleNext"
            >
              lanjutkan
            </button>
          </div>
        </div>
      </div>
    </Transition>
  </div>
</template>
