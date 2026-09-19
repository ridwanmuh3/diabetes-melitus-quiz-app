<script setup>
defineProps({
  variant: { type: String, default: 'primary' }, // 'primary' | 'secondary' | 'ghost'
  size: { type: String, default: 'lg' }, // 'md' | 'lg'
  type: { type: String, default: 'button' },
  disabled: { type: Boolean, default: false },
})
</script>

<template>
  <button
    :type="type"
    :disabled="disabled"
    :class="[
      'w-full inline-flex shrink-0 max-w-full items-center justify-center gap-2 rounded-full font-semibold tracking-[0.01em] transition duration-150 ease-out outline-none active:scale-[0.98] focus-visible:shadow-focus disabled:cursor-not-allowed disabled:opacity-50',
      size === 'lg' ? 'min-h-12 px-6 py-3 text-base' : 'min-h-10 px-5 py-2 text-sm',
      variant === 'primary'
        ? 'bg-primary text-paper border border-transparent hover:bg-primary-hover active:bg-primary-active'
        : variant === 'secondary'
          ? 'bg-card text-ink border border-strong hover:border-primary hover:bg-card-hover active:bg-bone'
          : 'bg-transparent text-ink border border-transparent hover:bg-bone active:bg-bone',
    ]"
  >
    <slot />
  </button>
</template>
