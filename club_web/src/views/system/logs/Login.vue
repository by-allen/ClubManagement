<template>
  <el-card class="module-card">
    <template #header>
      <div class="card-header">
        <h2>登录日志</h2>
        <el-tag type="info">开发中</el-tag>
      </div>
    </template>
    <el-empty description="登录审计、异常告警与地理分布稍后补充。" />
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

