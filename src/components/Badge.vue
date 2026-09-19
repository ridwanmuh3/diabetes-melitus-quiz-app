<script setup>
defineProps({
  variant: { type: String, default: 'neutral' }, // 'primary' | 'neutral' | 'success' | 'warning' | 'info' | 'danger'
})
</script>

<template>
  <span
    role="status"
    :class="[
      'inline-flex items-center justify-center rounded-full text-xs font-medium tracking-[0.02em] leading-[1.5] h-[22px] px-2.5 whitespace-nowrap',
      variant === 'primary'
        ? 'bg-primary text-paper'
        : variant === 'success'
          ? 'bg-mint text-ink'
          : variant === 'warning'
            ? 'bg-accent text-ink'
            : variant === 'info'
              ? 'bg-secondary-subtle text-ink'
              : variant === 'danger'
                ? 'bg-danger-bg text-danger'
                : 'bg-bone text-ink',
    ]"
  >
    <slot />
  </span>
</template>
