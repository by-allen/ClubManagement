<template>
  <el-card class="module-card">
    <template #header>
      <div class="card-header">
        <h2>操作日志</h2>
        <el-tag type="info">开发中</el-tag>
      </div>
    </template>
    <el-empty description="操作审计日志、导出策略将随后上线。" />
  </el-card>
</template>

<script setup>
</script>

<style scoped>
.module-card {
  min-height: 360px;
}

.card-header {
  display: flex;
  justify-content: space-between;
  align-items: center;
}
</style>

