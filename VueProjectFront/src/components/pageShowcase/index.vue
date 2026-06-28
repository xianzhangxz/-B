<template>
  <section class="page-showcase" :class="[`page-showcase--${accent}`]">
    <div class="page-showcase__content">
      <p v-if="eyebrow" class="page-showcase__eyebrow">{{ eyebrow }}</p>
      <div class="page-showcase__heading">
        <div>
          <h1 class="page-showcase__title">{{ title }}</h1>
          <p v-if="description" class="page-showcase__description">{{ description }}</p>
        </div>
        <div v-if="$slots.actions" class="page-showcase__actions">
          <slot name="actions" />
        </div>
      </div>
    </div>
    <div v-if="stats.length" class="page-showcase__stats">
      <article v-for="item in stats" :key="item.label" class="page-showcase__stat">
        <span class="page-showcase__stat-label">{{ item.label }}</span>
        <strong class="page-showcase__stat-value">{{ item.value }}</strong>
        <span v-if="item.caption" class="page-showcase__stat-caption">{{ item.caption }}</span>
      </article>
    </div>
  </section>
</template>

<script lang="ts">
export default {
  name: "PageShowcase",
  props: {
    eyebrow: {
      type: String,
      default: "",
    },
    title: {
      type: String,
      required: true,
    },
    description: {
      type: String,
      default: "",
    },
    accent: {
      type: String,
      default: "teal",
    },
    stats: {
      type: Array,
      default: () => [],
    },
  },
};
</script>

<style scoped lang="scss">
.page-showcase {
  position: relative;
  display: grid;
  grid-template-columns: minmax(0, 1.7fr) minmax(280px, 0.9fr);
  gap: 18px;
  padding: 26px 28px;
  margin-bottom: 20px;
  border-radius: 28px;
  overflow: hidden;
  border: 1px solid rgba(148, 163, 184, 0.18);
  background:
    radial-gradient(circle at top left, rgba(255, 255, 255, 0.3), transparent 28%),
    linear-gradient(135deg, rgba(15, 23, 42, 0.96), rgba(15, 118, 110, 0.92));
  box-shadow: 0 28px 60px rgba(15, 23, 42, 0.2);
  isolation: isolate;
}

.page-showcase::before,
.page-showcase::after {
  content: "";
  position: absolute;
  border-radius: 999px;
  pointer-events: none;
  z-index: -1;
}

.page-showcase::before {
  width: 220px;
  height: 220px;
  top: -70px;
  right: -40px;
  background: rgba(255, 255, 255, 0.12);
  filter: blur(6px);
}

.page-showcase::after {
  width: 260px;
  height: 260px;
  bottom: -150px;
  left: -30px;
  background: rgba(14, 165, 233, 0.18);
  filter: blur(18px);
}

.page-showcase__content {
  display: flex;
  flex-direction: column;
  justify-content: space-between;
  min-width: 0;
}

.page-showcase__eyebrow {
  margin: 0 0 10px;
  font-size: 12px;
  letter-spacing: 0.24em;
  text-transform: uppercase;
  color: rgba(226, 232, 240, 0.78);
}

.page-showcase__heading {
  display: flex;
  align-items: flex-start;
  justify-content: space-between;
  gap: 18px;
}

.page-showcase__title {
  margin: 0;
  font-size: 30px;
  line-height: 1.06;
  font-weight: 800;
  color: #f8fafc;
}

.page-showcase__description {
  margin: 12px 0 0;
  max-width: 680px;
  line-height: 1.7;
  color: rgba(226, 232, 240, 0.82);
}

.page-showcase__actions {
  display: flex;
  align-items: center;
  gap: 10px;
  flex-wrap: wrap;
  justify-content: flex-end;
}

.page-showcase__stats {
  display: grid;
  grid-template-columns: repeat(2, minmax(0, 1fr));
  gap: 12px;
}

.page-showcase__stat {
  display: flex;
  flex-direction: column;
  justify-content: space-between;
  min-height: 116px;
  padding: 16px 18px;
  border-radius: 20px;
  background: rgba(255, 255, 255, 0.12);
  border: 1px solid rgba(255, 255, 255, 0.1);
  backdrop-filter: blur(10px);
}

.page-showcase__stat-label,
.page-showcase__stat-caption {
  color: rgba(226, 232, 240, 0.74);
}

.page-showcase__stat-label {
  font-size: 12px;
  letter-spacing: 0.08em;
  text-transform: uppercase;
}

.page-showcase__stat-value {
  margin: 10px 0 6px;
  font-size: 28px;
  line-height: 1;
  color: #ffffff;
}

.page-showcase__stat-caption {
  font-size: 12px;
}

.page-showcase--amber {
  background:
    radial-gradient(circle at top left, rgba(255, 255, 255, 0.26), transparent 28%),
    linear-gradient(135deg, rgba(120, 53, 15, 0.98), rgba(217, 119, 6, 0.9));
}

.page-showcase--blue {
  background:
    radial-gradient(circle at top left, rgba(255, 255, 255, 0.26), transparent 28%),
    linear-gradient(135deg, rgba(15, 23, 42, 0.98), rgba(37, 99, 235, 0.9));
}

.page-showcase--emerald {
  background:
    radial-gradient(circle at top left, rgba(255, 255, 255, 0.26), transparent 28%),
    linear-gradient(135deg, rgba(6, 78, 59, 0.98), rgba(5, 150, 105, 0.92));
}

@media (max-width: 1100px) {
  .page-showcase {
    grid-template-columns: 1fr;
  }
}

@media (max-width: 768px) {
  .page-showcase {
    padding: 20px;
    border-radius: 24px;
  }

  .page-showcase__title {
    font-size: 24px;
  }

  .page-showcase__heading {
    flex-direction: column;
  }

  .page-showcase__actions {
    justify-content: flex-start;
  }

  .page-showcase__stats {
    grid-template-columns: 1fr;
  }
}
</style>
