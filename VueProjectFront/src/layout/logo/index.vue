<template>
	<div class="layout-logo" v-if="setShowLogo" @click="onThemeConfigChange">
		<img :src="logo" class="layout-logo-medium-img" />
		<span >{{ getThemeConfig.globalTitle }}</span>
	</div>
	<div class="layout-logo-size" v-else @click="onThemeConfigChange">
		<img :src="logo" class="layout-logo-size-img" />
	</div>
</template>

<script lang="ts">
import { computed, getCurrentInstance } from 'vue';
import { useStore } from '/@/store/index';
import logo from '/@/assets/logo1.png'
export default {
	name: 'layoutLogo',
	setup() {
		const { proxy } = getCurrentInstance() as any;
		const store = useStore();
		// 获取布局配置信息
		const getThemeConfig = computed(() => {
			return store.state.themeConfig.themeConfig;
		});
		// 设置 logo 的显示。classic 经典布局默认显示 logo
		const setShowLogo = computed(() => {
			let { isCollapse, layout } = store.state.themeConfig.themeConfig;
			return !isCollapse || layout === 'classic' || document.body.clientWidth < 1000;
		});
		// logo 点击实现菜单展开/收起
		const onThemeConfigChange = () => {
			if (store.state.themeConfig.themeConfig.layout === 'transverse') return false;
			proxy.mittBus.emit('onMenuClick');
			store.state.themeConfig.themeConfig.isCollapse = !store.state.themeConfig.themeConfig.isCollapse;
		};
		return {
			logo,
			setShowLogo,
			getThemeConfig,
			onThemeConfigChange,
		};
	},
};
</script>

<style scoped lang="scss">
.layout-logo {
	width: 220px;
	height: 72px;
	display: flex;
	align-items: center;
	justify-content: flex-start;
	gap: 12px;
	padding: 0 18px;
	color: #3d2d20;
	font-size: 17px;
	font-weight: 800;
	letter-spacing: 0.08em;
	cursor: pointer;
	animation: logoAnimation 0.3s ease-in-out;
	background: transparent;
	&:hover {
		span {
			color: #1f6f63;
		}
	}
	&-medium-img {
		width: 34px;
		padding: 6px;
		border-radius: 14px;
		background: #ffffff;
		box-shadow: 0 12px 24px rgba(93, 64, 36, 0.14);
	}
}
.layout-logo-size {
	width: 100%;
	height: 72px;
	display: flex;
	cursor: pointer;
	background: transparent;
	animation: logoAnimation 0.3s ease-in-out;
	&-img {
		width: 34px;
		margin: auto;
		padding: 6px;
		border-radius: 14px;
		background: #ffffff;
		box-shadow: 0 12px 24px rgba(93, 64, 36, 0.14);
	}
	&:hover {
		img {
			animation: logoAnimation 0.3s ease-in-out;
		}
	}
}
</style>
