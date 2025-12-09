/*
 Navicat Premium Dump SQL

 Source Server         : 本机
 Source Server Type    : MySQL
 Source Server Version : 90500 (9.5.0)
 Source Host           : localhost:3306
 Source Schema         : db_club

 Target Server Type    : MySQL
 Target Server Version : 90500 (9.5.0)
 File Encoding         : 65001

 Date: 09/12/2025 16:57:19
*/

SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;

-- ----------------------------
-- Table structure for club_activity
-- ----------------------------
DROP TABLE IF EXISTS `club_activity`;
CREATE TABLE `club_activity`  (
  `id` int NOT NULL AUTO_INCREMENT COMMENT '活动ID',
  `club_id` int NOT NULL COMMENT '社团ID',
  `title` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '活动标题',
  `description` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL COMMENT '活动描述',
  `status` int NOT NULL DEFAULT 1 COMMENT '状态 0=取消 1=计划中 2=进行中 3=已结束',
  `start_time` bigint NOT NULL DEFAULT 0 COMMENT '开始时间',
  `end_time` bigint NOT NULL DEFAULT 0 COMMENT '结束时间',
  `address` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL COMMENT '活动地点',
  `join_count` int NOT NULL DEFAULT 0 COMMENT '参与人数',
  `view_count` int NOT NULL DEFAULT 0 COMMENT '浏览量',
  `poster` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '活动海报',
  `forms` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL COMMENT '活动表单JSON',
  `ext_json` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL COMMENT '活动扩展信息JSON',
  `create_time` bigint NOT NULL DEFAULT 0 COMMENT '创建时间',
  `update_time` bigint NOT NULL DEFAULT 0 COMMENT '修改时间',
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `idx_club_id`(`club_id` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 23 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '社团活动表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of club_activity
-- ----------------------------
INSERT INTO `club_activity` VALUES (1, 1, '校园风光摄影大赛', '摄影协会举办的校园风光摄影比赛，旨在发现校园美景，培养学生的审美能力和摄影技巧。参赛作品将在校内展览，优秀作品将获得奖励。', 3, 1682870400000, 1685548800000, '校园各处，作品提交至艺术楼203室', 35, 450, 'https://example.com/posters/photo_contest.jpg', '[{\"name\":\"参赛组别\",\"type\":\"radio\",\"options\":[\"手机组\",\"单反/微单组\"],\"required\":true},{\"name\":\"作品主题\",\"type\":\"select\",\"options\":[\"校园建筑\",\"自然风光\",\"校园生活\",\"人物肖像\"],\"required\":true}]', '{\"judges\":[\"王教授\",\"李老师\",\"张摄影师\"],\"prizes\":[\"一等奖1名\",\"二等奖3名\",\"三等奖5名\",\"优秀奖10名\"]}', 1680278400000, 1682870400000);
INSERT INTO `club_activity` VALUES (2, 2, '街舞社年度公演', '街舞社年度成果展示公演，包括Hip-hop、Breaking、Popping等多种舞蹈风格的表演，展示社团成员一年来的学习成果。', 3, 1688140800000, 1688227200000, '大学体育馆主场', 28, 581, 'https://example.com/posters/dance_show.jpg', '[{\"name\":\"观演方式\",\"type\":\"radio\",\"options\":[\"现场观看\",\"线上直播\"],\"required\":true},{\"name\":\"座位区域\",\"type\":\"select\",\"options\":[\"前区\",\"中区\",\"后区\"],\"required\":true}]', '{\"guest_performers\":[\"城市舞团\",\"校友舞者\"],\"program_count\":12}', 1685548800000, 1688140800000);
INSERT INTO `club_activity` VALUES (3, 3, '编程马拉松', '48小时不间断的编程挑战活动，参与者组队完成创新项目开发，包括Web应用、移动应用、游戏等多个方向。优秀项目有机会获得企业孵化支持。', 3, 1691337600000, 1691510400000, '信息楼502实验室', 40, 320, 'https://example.com/posters/hackathon.jpg', '[{\"name\":\"团队人数\",\"type\":\"select\",\"options\":[\"1-2人\",\"3-4人\",\"5人\"],\"required\":true},{\"name\":\"项目方向\",\"type\":\"checkbox\",\"options\":[\"Web应用\",\"移动应用\",\"游戏开发\",\"数据分析\",\"人工智能\"],\"required\":true}]', '{\"sponsors\":[\"科技公司A\",\"科技公司B\"],\"mentors\":[\"行业专家C\",\"教授D\"]}', 1688745600000, 1691337600000);
INSERT INTO `club_activity` VALUES (4, 4, '名著阅读分享会', '本次分享会聚焦于经典文学作品《百年孤独》，邀请文学教授进行导读，并组织读者分享阅读体验和思考。活动旨在促进深度阅读和思想交流。', 3, 1694016000000, 1694102400000, '图书馆报告厅', 25, 181, 'https://example.com/posters/book_sharing.jpg', '[{\"name\":\"阅读准备\",\"type\":\"radio\",\"options\":[\"已读完\",\"正在阅读\",\"计划阅读\"],\"required\":true},{\"name\":\"关注点\",\"type\":\"checkbox\",\"options\":[\"人物塑造\",\"叙事结构\",\"魔幻现实主义\",\"历史背景\"],\"required\":false}]', '{\"guest_speaker\":\"王教授\",\"recommended_books\":[\"霍乱时期的爱情\",\"枯枝败叶\"]}', 1691942400000, 1694016000000);
INSERT INTO `club_activity` VALUES (5, 5, '校园环保行动日', '环保协会组织的校园清洁和垃圾分类宣传活动，包括垃圾收集、分类示范和环保知识竞赛。参与者将获得志愿服务时长认证。', 3, 1696608000000, 1696694400000, '校园各处，集合地点：科学楼前广场', 45, 251, 'https://example.com/posters/eco_day.jpg', '[{\"name\":\"参与时段\",\"type\":\"select\",\"options\":[\"上午场\",\"下午场\",\"全天\"],\"required\":true},{\"name\":\"负责区域\",\"type\":\"select\",\"options\":[\"教学区\",\"宿舍区\",\"图书馆区\",\"食堂区\"],\"required\":true}]', '{\"equipment_provided\":[\"手套\",\"垃圾袋\",\"分类工具\"],\"service_hours\":4}', 1694534400000, 1696608000000);
INSERT INTO `club_activity` VALUES (6, 6, '原创话剧《青春旅途》首演', '戏剧社原创话剧作品《青春旅途》首次公演，讲述大学生活中的友情、梦想与成长。该剧由社团成员自编自导自演，历时三个月排练完成。', 3, 1699286400000, 1699372800000, '艺术楼剧场', 30, 426, 'https://example.com/posters/drama_show.jpg', '[{\"name\":\"观演方式\",\"type\":\"radio\",\"options\":[\"现场观看\",\"线上直播\"],\"required\":true},{\"name\":\"座位类型\",\"type\":\"select\",\"options\":[\"前排\",\"中排\",\"后排\"],\"required\":true}]', '{\"director\":\"李明\",\"duration\":\"120分钟\",\"act_count\":3}', 1697126400000, 1699286400000);
INSERT INTO `club_activity` VALUES (7, 7, '创业项目路演', '创业协会组织的项目展示和投资对接活动，邀请校友企业家和投资人担任评委，为优秀项目提供资金和孵化支持。', 3, 1701964800000, 1702051200000, '经管楼报告厅', 20, 286, 'https://example.com/posters/startup_pitch.jpg', '[{\"name\":\"项目阶段\",\"type\":\"select\",\"options\":[\"创意阶段\",\"原型阶段\",\"产品阶段\",\"市场阶段\"],\"required\":true},{\"name\":\"融资需求\",\"type\":\"select\",\"options\":[\"无需融资\",\"天使轮\",\"Pre-A轮\",\"A轮\"],\"required\":true}]', '{\"judges\":[\"知名企业家A\",\"投资人B\",\"创业导师C\"],\"prizes\":[\"最佳创新奖\",\"最具商业价值奖\",\"最佳展示奖\"]}', 1699891200000, 1701964800000);
INSERT INTO `club_activity` VALUES (8, 8, '国际文化节', '国际交流协会举办的多元文化展示活动，包括各国美食品尝、传统服饰展示、民族舞蹈表演和语言交流角。活动旨在促进校内多元文化交流和理解。', 3, 1704643200000, 1704729600000, '学生活动中心广场', 60, 761, 'https://example.com/posters/cultural_festival.jpg', '[{\"name\":\"参与方式\",\"type\":\"checkbox\",\"options\":[\"文化展台\",\"表演节目\",\"美食分享\",\"志愿者\"],\"required\":true},{\"name\":\"感兴趣的文化区\",\"type\":\"checkbox\",\"options\":[\"亚洲\",\"欧洲\",\"美洲\",\"非洲\",\"大洋洲\"],\"required\":false}]', '{\"participating_countries\":15,\"exhibition_booths\":20,\"performance_count\":12}', 1702569600000, 1704643200000);
INSERT INTO `club_activity` VALUES (9, 9, '校园棋王争霸赛', '棋艺社举办的综合棋类比赛，包括中国象棋、国际象棋和围棋三个项目。比赛采用循环赛和淘汰赛相结合的方式，决出各棋类校园冠军。', 3, 1707321600000, 1707408000000, '学生活动中心305室', 31, 190, 'https://example.com/posters/chess_competition.jpg', '[{\"name\":\"参赛项目\",\"type\":\"checkbox\",\"options\":[\"中国象棋\",\"国际象棋\",\"围棋\"],\"required\":true},{\"name\":\"比赛级别\",\"type\":\"select\",\"options\":[\"新手组\",\"进阶组\",\"高手组\"],\"required\":true}]', '{\"referee\":\"专业棋手A\",\"prizes\":[\"各项目冠亚季军\",\"最佳新人奖\"]}', 1705248000000, 1707321600000);
INSERT INTO `club_activity` VALUES (10, 10, '校园音乐节', '音乐协会主办的大型音乐表演活动，包括乐队演出、独唱独奏、合唱等多种形式，涵盖古典音乐、流行音乐、民族音乐等多种风格。', 3, 1762982400000, 1763162400000, '校园中央广场', 51, 803, 'https://web-cangqio.oss-cn-hangzhou.aliyuncs.com/club-images/2025/08/02/688e0aa7d404d1a706db2708.jpg?t=1754139304917', '[{\"name\":\"参与方式\",\"type\":\"radio\",\"required\":true,\"options\":[\"表演者\",\"观众\",\"测试\"]},{\"name\":\"音乐偏好\",\"type\":\"checkbox\",\"required\":true,\"options\":[\"古典\",\"流行\",\"摇滚\",\"民谣\",\"电子\",\"民族\",\"rap\"]}]', '{\"stages\":3,\"performance_count\":25,\"special_guest\":\"知名音乐人A\"}', 1707926400000, 1762767066609);
INSERT INTO `club_activity` VALUES (11, 11, '爱心支教行动', '志愿者协会组织的乡村学校支教活动，为期一周，内容包括学科辅导、素质教育、文体活动和心理健康指导。志愿者将深入农村学校，为当地学生提供教育支持。', 2, 1755811200000, 1768294400000, '远郊区希望小学（集合地点：学校东门）', 25, 331, 'https://example.com/posters/teaching_volunteer.jpg', '[{\"name\":\"志愿时长\",\"type\":\"select\",\"options\":[\"1-2天\",\"3-5天\",\"全程\"],\"required\":true},{\"name\":\"支教科目\",\"type\":\"checkbox\",\"options\":[\"语文\",\"数学\",\"英语\",\"科学\",\"艺术\",\"体育\"],\"required\":true}]', '{\"target_school\":\"希望小学\",\"student_count\":120,\"required_materials\":[\"教材\",\"文具\",\"体育用品\"]}', 1710604800000, 1762776070011);
INSERT INTO `club_activity` VALUES (12, 12, '校际辩论赛', '辩论社主办的跨校辩论比赛，邀请周边高校辩论队参赛，围绕社会热点和学术话题展开辩论。比赛采用奥瑞冈制，设置初赛、复赛和决赛三个阶段。', 3, 1755811200000, 1760713600000, '人文楼报告厅', 25, 400, 'https://example.com/posters/debate_competition.jpg', '[{\"name\":\"参与方式\",\"type\":\"radio\",\"options\":[\"辩手\",\"观众\",\"志愿者\"],\"required\":true},{\"name\":\"关注辩题\",\"type\":\"checkbox\",\"options\":[\"教育类\",\"科技类\",\"文化类\",\"社会类\",\"经济类\"],\"required\":false}]', '{\"participating_schools\":8,\"debate_format\":\"奥瑞冈制\",\"judges\":[\"知名教授A\",\"辩论专家B\"]}', 1713283200000, 1762705268810);
INSERT INTO `club_activity` VALUES (13, 13, '科幻电影展映周', '科幻协会组织的经典科幻电影放映活动，每天一部经典作品，放映后组织讨论，探讨科幻作品中的科学元素和人文思考。', 2, 1755811200000, 1763564800000, '图书馆多媒体厅', 34, 335, 'https://example.com/posters/scifi_film_week.jpg', '[{\"name\":\"参与场次\",\"type\":\"checkbox\",\"options\":[\"周一场\",\"周二场\",\"周三场\",\"周四场\",\"周五场\"],\"required\":true},{\"name\":\"感兴趣主题\",\"type\":\"checkbox\",\"options\":[\"太空探索\",\"人工智能\",\"未来社会\",\"平行宇宙\",\"时间旅行\"],\"required\":false}]', '{\"film_list\":[\"2001太空漫游\",\"银翼杀手\",\"星际穿越\",\"头号玩家\",\"黑客帝国\"],\"guest_speaker\":\"科幻作家A\"}', 1715961600000, 1762776070011);
INSERT INTO `club_activity` VALUES (14, 14, '美食文化节', '美食社举办的校园美食展示和交流活动，包括各地特色美食制作展示、品尝交流和烹饪比赛。活动旨在推广饮食文化多样性和健康饮食理念。', 2, 1755811200000, 1765897600000, '学生活动中心厨艺室和广场', 39, 684, 'https://web-cangqio.oss-cn-hangzhou.aliyuncs.com/club-images/2025/07/13/68732354620f61f259171a7a.png?t=1752376149387', '[{\"name\":\"参与方式\",\"type\":\"radio\",\"required\":true,\"options\":[\"美食展示\",\"烹饪比赛\",\"品尝交流\",\"志愿者\"]},{\"name\":\"饮食偏好\",\"type\":\"checkbox\",\"required\":false,\"options\":[\"中式\",\"西式\",\"日韩\",\"东南亚\",\"素食\"]}]', '{\"food_booths\":15,\"competition_categories\":[\"创新菜品\",\"传统美食\",\"健康饮食\"],\"judges\":[\"知名厨师A\",\"美食评论家B\"]}', 1718640000000, 1762777830894);
INSERT INTO `club_activity` VALUES (15, 15, 'COSPLAY嘉年华', '动漫社举办的大型COSPLAY展示和交流活动，包括角色扮演、舞台表演、同人展销和动漫配音比赛。活动旨在为动漫爱好者提供交流和展示平台。', 3, 1753587180000, 1760389874973, '艺术楼广场和剧场', 42, 751, 'https://web-cangqio.oss-cn-hangzhou.aliyuncs.com/club-images/2025/07/08/686cc89b620f04800965ef21.png', '[{\"name\":\"参与形式\",\"type\":\"checkbox\",\"required\":true,\"options\":[\"Cosplay展示\",\"舞台表演\",\"摄影\",\"观众\",\"志愿者\"]},{\"name\":\"角色类型\",\"type\":\"checkbox\",\"required\":true,\"options\":[\"动漫角色\",\"游戏角色\",\"电影角色\",\"原创角色\",\"选项5\"]},{\"name\":\"测试\",\"type\":\"checkbox\",\"required\":true,\"options\":[\"真的\",\"假的\",\"选项3\"]}]', '{\"exhibition_area\":3,\"performance_stage\":1,\"special_guests\":[\"知名Coser A\",\"配音演员B\"],\"competition_categories\":[\"最佳还原\",\"最佳道具\",\"最佳表演\",\"观众最喜爱\"]}', 1721318400000, 1762705268810);
INSERT INTO `club_activity` VALUES (17, 15, '测试', '测试', 3, 1755066600000, 1760344200000, '测试', 0, 31, 'https://web-cangqio.oss-cn-hangzhou.aliyuncs.com/club-images/2025/07/13/68735295620f88a6b70b4e3a.png?t=1752388245720', '[{\"name\":\"参加原因\",\"type\":\"textarea\",\"required\":true,\"options\":[]}]', NULL, 1752388252129, 1762705268810);
INSERT INTO `club_activity` VALUES (19, 15, '测试2', '111111', 2, 1763003040000, 1763183040000, '测试', 42, 56, 'https://web-cangqio.oss-cn-hangzhou.aliyuncs.com/club-images/2025/07/15/6875c567620f7746871684e1.png?t=1752548712245', '[{\"name\":\"参加原因\",\"type\":\"textarea\",\"required\":false,\"options\":[]}]', NULL, 1752548713588, 1762777253901);
INSERT INTO `club_activity` VALUES (21, 14, '密室逃脱', '密室逃脱', 1, 1762861190790, 1763559540000, '大学生活动中心', 1, 13, 'https://web-cangqio.oss-cn-hangzhou.aliyuncs.com/club-images/2025/11/11/691320a3ab1c361684979275.jpg?t=1762861220284', '[{\"name\":\"以前玩过吗\",\"type\":\"checkbox\",\"required\":true,\"options\":[\"玩过\",\"没有\"]},{\"name\":\"心里状况\",\"type\":\"checkbox\",\"required\":true,\"options\":[\"健康\",\"不健康\"]}]', NULL, 1762861314048, 0);
INSERT INTO `club_activity` VALUES (22, 14, '测试', '123', 2, 1763123280000, 1765463280000, '测试', 1, 30, 'https://web-cangqio.oss-cn-hangzhou.aliyuncs.com/club-images/2025/11/11/69132bedab1c9148b7604c84.jpg?t=1762864110347', '[{\"name\":\"参加原因\",\"type\":\"textarea\",\"required\":false,\"options\":[]}]', NULL, 1762864116406, 1762916057843);

-- ----------------------------
-- Table structure for club_activity_apply
-- ----------------------------
DROP TABLE IF EXISTS `club_activity_apply`;
CREATE TABLE `club_activity_apply`  (
  `id` int NOT NULL AUTO_INCREMENT COMMENT '报名ID',
  `activity_id` int NOT NULL COMMENT '活动ID',
  `user_id` int NOT NULL COMMENT '用户ID',
  `status` int NOT NULL DEFAULT 0 COMMENT '状态 0=待审核 1=已通过 2=已拒绝',
  `forms` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL COMMENT '报名表单数据JSON',
  `feedback` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL COMMENT '反馈信息',
  `check_in_status` int NOT NULL DEFAULT 0 COMMENT '签到状态 0=未签到 1=已签到',
  `check_in_time` bigint NOT NULL DEFAULT 0 COMMENT '签到时间',
  `check_in_op_id` int NULL DEFAULT NULL COMMENT '签到操作人ID',
  `ext_json` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL COMMENT '扩展信息JSON',
  `create_time` bigint NOT NULL DEFAULT 0 COMMENT '创建时间',
  `update_time` bigint NOT NULL DEFAULT 0 COMMENT '修改时间',
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `idx_activity_user`(`activity_id` ASC, `user_id` ASC) USING BTREE,
  INDEX `idx_user_id`(`user_id` ASC) USING BTREE,
  INDEX `idx_activity_id`(`activity_id` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 37 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '活动报名表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of club_activity_apply
-- ----------------------------
INSERT INTO `club_activity_apply` VALUES (11, 14, 2, 0, '{\"参与方式\":\"美食展示\",\"饮食偏好\":\"日韩\"}', '管理员已拒绝申请', 0, 0, NULL, NULL, 1750837551289, 1752375937484);
INSERT INTO `club_activity_apply` VALUES (12, 15, 2, 2, NULL, '不符合要求', 0, 0, NULL, NULL, 0, 1752200169318);
INSERT INTO `club_activity_apply` VALUES (14, 11, 3, 0, '{\"志愿时长\":\"1-2天\",\"支教科目\":\"英语,数学\"}', NULL, 0, 0, NULL, NULL, 1751967378191, 0);
INSERT INTO `club_activity_apply` VALUES (27, 12, 3, 0, '{\"参与方式\":\"辩手\",\"关注辩题\":\"文化类\"}', NULL, 0, 0, NULL, NULL, 1752385264321, 0);
INSERT INTO `club_activity_apply` VALUES (29, 15, 7, 0, NULL, NULL, 0, 0, NULL, NULL, 0, 0);
INSERT INTO `club_activity_apply` VALUES (30, 15, 8, 1, NULL, '管理员已通过申请', 0, 0, NULL, NULL, 0, 1752455699382);
INSERT INTO `club_activity_apply` VALUES (32, 14, 3, 1, '{\"参与方式\":\"美食展示\",\"饮食偏好\":\"\"}', NULL, 1, 1765270039447, 2, NULL, 1754975962572, 0);
INSERT INTO `club_activity_apply` VALUES (33, 10, 3, 1, '{\"参与方式\":\"观众\",\"音乐偏好\":\"民谣\"}', '管理员已通过申请', 0, 0, NULL, NULL, 1762767086609, 1762767111472);
INSERT INTO `club_activity_apply` VALUES (35, 22, 3, 0, '{\"参加原因\":\"\"}', '管理员已通过申请', 0, 0, NULL, NULL, 1762864172278, 1762916937072);
INSERT INTO `club_activity_apply` VALUES (36, 19, 2, 0, '{\"参加原因\":\"\"}', '管理员已通过申请', 0, 0, NULL, NULL, 1762916173952, 1762916774236);

-- ----------------------------
-- Table structure for club_admin
-- ----------------------------
DROP TABLE IF EXISTS `club_admin`;
CREATE TABLE `club_admin`  (
  `id` int NOT NULL AUTO_INCREMENT COMMENT '管理员ID',
  `username` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '管理员名称',
  `password` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '密码',
  `description` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '描述',
  `phone` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '手机号',
  `login_count` int NOT NULL DEFAULT 0 COMMENT '登录次数',
  `type` int NOT NULL DEFAULT 0 COMMENT '类型 0=普通管理员 1=超级管理员',
  `status` int NOT NULL DEFAULT 1 COMMENT '状态 0=禁用 1=正常',
  `last_login_time` bigint NOT NULL DEFAULT 0 COMMENT '最后登录时间',
  `ext_json` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL COMMENT '管理员扩展信息JSON',
  `create_time` bigint NOT NULL DEFAULT 0 COMMENT '创建时间',
  `update_time` bigint NOT NULL DEFAULT 0 COMMENT '修改时间',
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `idx_username`(`username` ASC) USING BTREE COMMENT '管理员用户名唯一索引'
) ENGINE = InnoDB AUTO_INCREMENT = 8 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '管理员表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of club_admin
-- ----------------------------
INSERT INTO `club_admin` VALUES (1, 'admin', 'e10adc3949ba59abbe56e057f20f883e', '超级管理员', '19079950171', 10, 1, 1, 1754978954104, NULL, 1750125581000, 1763604249096);
INSERT INTO `club_admin` VALUES (4, 'xhy', 'e10adc3949ba59abbe56e057f20f883e', '测试', '19079980909', 25, 1, 1, 1763604339943, NULL, 0, 1763614137610);
INSERT INTO `club_admin` VALUES (5, '张三', 'e10adc3949ba59abbe56e057f20f883e', '', '17197444743', 2, 0, 0, 1754978918493, NULL, 1753351211802, 1753707451082);
INSERT INTO `club_admin` VALUES (6, '张三丰', 'e10adc3949ba59abbe56e057f20f883e', '', '123456', 0, 0, 0, 0, NULL, 1754986194258, 1763604213487);
INSERT INTO `club_admin` VALUES (7, '测试', 'e10adc3949ba59abbe56e057f20f883e', NULL, '19079989090', 1, 0, 1, 1763604312762, NULL, 1763604297837, 0);

-- ----------------------------
-- Table structure for club_apply
-- ----------------------------
DROP TABLE IF EXISTS `club_apply`;
CREATE TABLE `club_apply`  (
  `id` int NOT NULL AUTO_INCREMENT COMMENT '申请ID',
  `user_id` int NOT NULL COMMENT '用户ID',
  `club_id` int NOT NULL COMMENT '社团ID',
  `recruitment_id` int NOT NULL COMMENT '招新ID',
  `status` int NOT NULL DEFAULT 0 COMMENT '状态 0=待审核 1=已通过 2=已拒绝 3=已面试 4=已入社',
  `interview_time` bigint NOT NULL DEFAULT 0 COMMENT '面试时间',
  `interview_place` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '面试地点',
  `forms` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '申请表单数据JSON',
  `feedback` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL COMMENT '反馈意见',
  `ext_json` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL COMMENT '申请扩展信息JSON',
  `create_time` bigint NOT NULL DEFAULT 0 COMMENT '创建时间',
  `update_time` bigint NOT NULL DEFAULT 0 COMMENT '修改时间',
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `idx_user_recruit`(`user_id` ASC, `recruitment_id` ASC) USING BTREE,
  INDEX `idx_club_id`(`club_id` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 14 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '社团申请表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of club_apply
-- ----------------------------
INSERT INTO `club_apply` VALUES (9, 3, 21, 4, 2, 0, NULL, '{\"申请理由\":\"1111\",\"性别\":\"男\",\"recruitmentId\":\"4\"}', '不通过，没用申请理由', NULL, 1753686062866, 1753964953064);
INSERT INTO `club_apply` VALUES (10, 3, 21, 5, 0, 0, NULL, '{\"申请理由\":\"1111\",\"recruitmentId\":\"5\"}', NULL, NULL, 1753965035897, 1753965035897);
INSERT INTO `club_apply` VALUES (13, 2, 15, 6, 4, 0, NULL, '{\"申请理由\":\"555\"}', '', NULL, 1763019193558, 1763019216920);

-- ----------------------------
-- Table structure for club_chat_group
-- ----------------------------
DROP TABLE IF EXISTS `club_chat_group`;
CREATE TABLE `club_chat_group`  (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '群组名称',
  `avatar` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '群组头像',
  `owner_id` int NOT NULL COMMENT '创建者ID',
  `club_id` int NULL DEFAULT NULL COMMENT '关联的社团ID',
  `type` tinyint NOT NULL COMMENT '群组类型：0-公共群 1-部门群 2-管理员群',
  `create_time` bigint NOT NULL COMMENT '创建时间',
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `idx_club_id`(`club_id` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 8 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '聊天群组表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of club_chat_group
-- ----------------------------
INSERT INTO `club_chat_group` VALUES (1, '测试群组', 'https://web-cangqio.oss-cn-hangzhou.aliyuncs.com/club-images/2025/07/19/687b0a1629fcf347c271b55d.jpg', 1, 1, 0, 1650000000000);
INSERT INTO `club_chat_group` VALUES (2, '动漫社群', 'https://web-cangqio.oss-cn-hangzhou.aliyuncs.com/club-images/2025/11/14/6916912b3df2e56c07fdd003.jpg', 3, 15, 0, 1650000000000);
INSERT INTO `club_chat_group` VALUES (4, '滑板社', 'https://web-cangqio.oss-cn-hangzhou.aliyuncs.com/club-images/2025/11/14/691696603df21e59deb4957a.jpg', 2, 21, 0, 1753368425957);
INSERT INTO `club_chat_group` VALUES (7, '11', '', 9, 25, 0, 1754980675027);

-- ----------------------------
-- Table structure for club_chat_group_member
-- ----------------------------
DROP TABLE IF EXISTS `club_chat_group_member`;
CREATE TABLE `club_chat_group_member`  (
  `id` int NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `group_id` int NOT NULL COMMENT '群组ID',
  `user_id` int NOT NULL COMMENT '用户ID',
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `idx_group_user`(`group_id` ASC, `user_id` ASC) USING BTREE,
  INDEX `idx_user_id`(`user_id` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 16 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '聊天群组成员表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of club_chat_group_member
-- ----------------------------
INSERT INTO `club_chat_group_member` VALUES (2, 1, 2);
INSERT INTO `club_chat_group_member` VALUES (3, 1, 3);
INSERT INTO `club_chat_group_member` VALUES (14, 2, 2);
INSERT INTO `club_chat_group_member` VALUES (4, 2, 3);
INSERT INTO `club_chat_group_member` VALUES (5, 4, 2);
INSERT INTO `club_chat_group_member` VALUES (6, 5, 9);
INSERT INTO `club_chat_group_member` VALUES (7, 6, 9);
INSERT INTO `club_chat_group_member` VALUES (8, 7, 9);

-- ----------------------------
-- Table structure for club_chat_message
-- ----------------------------
DROP TABLE IF EXISTS `club_chat_message`;
CREATE TABLE `club_chat_message`  (
  `id` int NOT NULL AUTO_INCREMENT,
  `chat_id` int NOT NULL COMMENT '聊天群ID',
  `sender_id` int NOT NULL COMMENT '发送者ID',
  `content` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '消息内容',
  `content_type` tinyint NOT NULL DEFAULT 0 COMMENT '内容类型：0-文本 1-图片 2-文件 3-位置',
  `media_url` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '文件地址',
  `create_time` bigint NOT NULL COMMENT '发送时间',
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `idx_chat_id`(`chat_id` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 118 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '聊天消息表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of club_chat_message
-- ----------------------------
INSERT INTO `club_chat_message` VALUES (1, 1, 1, '欢迎来到测试群组！', 0, NULL, 1650000001000);
INSERT INTO `club_chat_message` VALUES (2, 1, 2, '谢谢邀请！', 0, NULL, 1650000002000);
INSERT INTO `club_chat_message` VALUES (3, 1, 1, '这是一张测试图片', 1, 'https://web-cangqio.oss-cn-hangzhou.aliyuncs.com/club-images/2025/07/19/687b0a1629fcf347c271b55d.jpg', 1650000003000);
INSERT INTO `club_chat_message` VALUES (4, 1, 3, '这是一个测试文件', 2, NULL, 1650000004000);
INSERT INTO `club_chat_message` VALUES (5, 1, 2, '{\"name\":\"测试地点\",\"address\":\"测试地址\",\"latitude\":31.2304,\"longitude\":121.4737}', 3, NULL, 1650000005000);
INSERT INTO `club_chat_message` VALUES (6, 2, 3, '测试', 0, NULL, 1650000005000);
INSERT INTO `club_chat_message` VALUES (7, 1, 3, '111', 0, NULL, 1752892478590);
INSERT INTO `club_chat_message` VALUES (8, 1, 3, '1111', 0, NULL, 1752892511475);
INSERT INTO `club_chat_message` VALUES (10, 1, 3, '', 1, 'https://web-cangqio.oss-cn-hangzhou.aliyuncs.com/club-images/2025/07/19/687b0a1629fcf347c271b55d.jpg', 1752893975887);
INSERT INTO `club_chat_message` VALUES (11, 1, 3, '1111', 0, NULL, 1752894404788);
INSERT INTO `club_chat_message` VALUES (12, 1, 3, '2222', 0, NULL, 1752897088813);
INSERT INTO `club_chat_message` VALUES (13, 1, 3, '333', 0, NULL, 1752897677368);
INSERT INTO `club_chat_message` VALUES (14, 1, 3, '444', 0, NULL, 1752897898710);
INSERT INTO `club_chat_message` VALUES (23, 1, 3, '', 2, 'https://web-cangqio.oss-cn-hangzhou.aliyuncs.com/club-images/2025/07/19/687b263d29fcf347c271b55e.pdf', 1752901184591);
INSERT INTO `club_chat_message` VALUES (24, 1, 3, '', 2, 'https://web-cangqio.oss-cn-hangzhou.aliyuncs.com/club-images/2025/07/19/687b28e329fcf347c271b55f.docx', 1752901861321);
INSERT INTO `club_chat_message` VALUES (25, 1, 3, '测试', 0, NULL, 1752908407216);
INSERT INTO `club_chat_message` VALUES (26, 1, 3, '{\"name\":\"\",\"address\":\"上海市上海市\",\"latitude\":31.23037,\"longitude\":121.4737}', 3, NULL, 1752908826938);
INSERT INTO `club_chat_message` VALUES (29, 1, 3, '{\"name\":\"泾县榔桥镇大湖滩\",\"address\":\"安徽省宣城市泾县\",\"latitude\":30.524162130876114,\"longitude\":118.39315075988769}', 3, NULL, 1752909251763);
INSERT INTO `club_chat_message` VALUES (32, 1, 3, '{\"name\":\"长沙南站\",\"address\":\"湖南省长沙市雨花区花侯路以东\",\"latitude\":28.146841,\"longitude\":113.065296}', 3, NULL, 1752909405056);
INSERT INTO `club_chat_message` VALUES (33, 1, 3, '{\"name\":\"广州站\",\"address\":\"广东省广州市越秀区环市西路159号\",\"latitude\":23.149004,\"longitude\":113.258436}', 3, NULL, 1752909432181);
INSERT INTO `club_chat_message` VALUES (34, 1, 3, '测试连接', 0, NULL, 1752971894896);
INSERT INTO `club_chat_message` VALUES (35, 2, 3, '测试连接', 0, NULL, 1752971908015);
INSERT INTO `club_chat_message` VALUES (36, 1, 3, '测试连接', 0, NULL, 1752975326010);
INSERT INTO `club_chat_message` VALUES (38, 2, 3, '{\"name\":\"深圳市民中心\",\"address\":\"广东省深圳市福田区福中三路\",\"latitude\":22.54286,\"longitude\":114.05956}', 3, NULL, 1752981497328);
INSERT INTO `club_chat_message` VALUES (39, 2, 3, '测试', 0, NULL, 1752981564400);
INSERT INTO `club_chat_message` VALUES (40, 2, 3, '{\"name\":\"深圳市民中心B区\",\"address\":\"广东省深圳市福田区市民中心1层\",\"latitude\":22.543713,\"longitude\":114.059522}', 3, NULL, 1752981776756);
INSERT INTO `club_chat_message` VALUES (52, 1, 3, '测试个蛋', 0, NULL, 1752992996550);
INSERT INTO `club_chat_message` VALUES (54, 1, 3, '今天吃了什么', 0, NULL, 1752995085272);
INSERT INTO `club_chat_message` VALUES (55, 1, 2, '要你管', 0, NULL, 1752995099652);
INSERT INTO `club_chat_message` VALUES (56, 1, 2, '', 1, 'https://web-cangqio.oss-cn-hangzhou.aliyuncs.com/club-images/2025/07/20/687c9a72089a2de0df23a84b.jpg', 1752996468345);
INSERT INTO `club_chat_message` VALUES (57, 1, 3, '', 1, 'https://web-cangqio.oss-cn-hangzhou.aliyuncs.com/club-images/2025/07/20/687c9aa0089a2de0df23a84c.jpg', 1752996512358);
INSERT INTO `club_chat_message` VALUES (58, 1, 2, '1111', 0, NULL, 1752996532694);
INSERT INTO `club_chat_message` VALUES (59, 1, 2, '晚上出去吗', 0, NULL, 1752998762870);
INSERT INTO `club_chat_message` VALUES (60, 1, 3, '不去了', 0, NULL, 1752998816899);
INSERT INTO `club_chat_message` VALUES (61, 1, 2, '那去干嘛', 0, NULL, 1752998846441);
INSERT INTO `club_chat_message` VALUES (62, 1, 3, '睡觉', 0, NULL, 1752998855226);
INSERT INTO `club_chat_message` VALUES (63, 1, 3, '睡觉', 0, NULL, 1752998866326);
INSERT INTO `club_chat_message` VALUES (65, 1, 2, '你是谁', 0, NULL, 1752999206955);
INSERT INTO `club_chat_message` VALUES (66, 1, 2, '你是谁', 0, NULL, 1752999213118);
INSERT INTO `club_chat_message` VALUES (68, 1, 3, '扣1送地狱火', 0, NULL, 1752999295197);
INSERT INTO `club_chat_message` VALUES (69, 1, 2, '送你大巴', 0, NULL, 1752999302904);
INSERT INTO `club_chat_message` VALUES (70, 1, 2, '不给你送了', 0, NULL, 1752999469710);
INSERT INTO `club_chat_message` VALUES (71, 1, 3, '666', 0, NULL, 1752999476774);
INSERT INTO `club_chat_message` VALUES (72, 1, 3, '我还不想要呢', 0, NULL, 1752999489917);
INSERT INTO `club_chat_message` VALUES (73, 1, 2, '装货', 0, NULL, 1752999499527);
INSERT INTO `club_chat_message` VALUES (74, 1, 2, '扣1送地狱火', 0, NULL, 1752999524351);
INSERT INTO `club_chat_message` VALUES (75, 1, 3, '11111', 0, NULL, 1752999528799);
INSERT INTO `club_chat_message` VALUES (76, 1, 2, '打台球去不', 0, NULL, 1753012154227);
INSERT INTO `club_chat_message` VALUES (77, 1, 3, '1', 0, NULL, 1753012318400);
INSERT INTO `club_chat_message` VALUES (78, 1, 3, '不去了', 0, NULL, 1753012324387);
INSERT INTO `club_chat_message` VALUES (79, 1, 2, '八点', 0, NULL, 1753012388086);
INSERT INTO `club_chat_message` VALUES (80, 1, 3, '好', 0, NULL, 1753012395048);
INSERT INTO `club_chat_message` VALUES (81, 1, 2, '1', 0, NULL, 1753012734978);
INSERT INTO `club_chat_message` VALUES (82, 1, 2, '[图片]', 1, 'https://web-cangqio.oss-cn-hangzhou.aliyuncs.com/club-images/2025/08/01/688c1d8fb4788880530167ec.jpg', 1754013073478);
INSERT INTO `club_chat_message` VALUES (83, 1, 2, '{\"name\":\"深圳市政务服务中心东厅\",\"address\":\"广东省深圳市福田区福中三路市民中心B区首层\",\"latitude\":22.542992,\"longitude\":114.059881}', 3, NULL, 1754013094324);
INSERT INTO `club_chat_message` VALUES (84, 1, 2, '答辩补充.docx', 2, 'https://web-cangqio.oss-cn-hangzhou.aliyuncs.com/club-images/2025/08/01/688c1e93b4788880530167ed.docx', 1754013332763);
INSERT INTO `club_chat_message` VALUES (85, 4, 2, '测试', 0, NULL, 1754033889308);
INSERT INTO `club_chat_message` VALUES (86, 4, 2, '今天是八月三号', 0, NULL, 1754034485797);
INSERT INTO `club_chat_message` VALUES (87, 4, 2, '根据您最初的描述，您想要的是用例图。但是您提供的代码中出现了序列图的消息传递，因此我猜测您可能混淆了两种图。请确认您需要的是用例图还是序列图。', 0, NULL, 1754034515116);
INSERT INTO `club_chat_message` VALUES (92, 1, 3, '[图片]', 1, 'https://web-cangqio.oss-cn-hangzhou.aliyuncs.com/club-images/2025/08/10/6898927cb4787faba97f9b83.jpg', 1754829441808);
INSERT INTO `club_chat_message` VALUES (93, 1, 3, '123', 0, NULL, 1762766854027);
INSERT INTO `club_chat_message` VALUES (94, 1, 2, '222', 0, NULL, 1762772300240);
INSERT INTO `club_chat_message` VALUES (95, 1, 3, '[图片]', 1, 'https://web-cangqio.oss-cn-hangzhou.aliyuncs.com/club-images/2025/11/10/6911c569710881962bc78b45.jpg', 1762772330785);
INSERT INTO `club_chat_message` VALUES (96, 1, 2, '22', 0, NULL, 1762774041872);
INSERT INTO `club_chat_message` VALUES (97, 1, 3, '11', 0, NULL, 1762774076892);
INSERT INTO `club_chat_message` VALUES (98, 1, 3, '[图片]', 1, 'https://web-cangqio.oss-cn-hangzhou.aliyuncs.com/club-images/2025/11/10/6911cc9a710881962bc78b46.jpg', 1762774171259);
INSERT INTO `club_chat_message` VALUES (99, 1, 3, '2222', 0, NULL, 1762917545847);
INSERT INTO `club_chat_message` VALUES (100, 1, 3, '11', 0, NULL, 1762917570291);
INSERT INTO `club_chat_message` VALUES (101, 1, 3, '123', 0, NULL, 1762917890065);
INSERT INTO `club_chat_message` VALUES (102, 1, 2, '2', 0, NULL, 1762918428309);
INSERT INTO `club_chat_message` VALUES (103, 1, 3, '1', 0, NULL, 1762918439817);
INSERT INTO `club_chat_message` VALUES (104, 1, 3, '2', 0, NULL, 1762925823937);
INSERT INTO `club_chat_message` VALUES (105, 1, 2, '2', 0, NULL, 1762929823735);
INSERT INTO `club_chat_message` VALUES (106, 1, 2, '8', 0, NULL, 1762929941061);
INSERT INTO `club_chat_message` VALUES (107, 1, 3, '{\"name\":\"长沙市人民政府\",\"address\":\"湖南省长沙市岳麓区岳麓大道218号\",\"latitude\":28.22778,\"longitude\":112.93886}', 3, NULL, 1762929956332);
INSERT INTO `club_chat_message` VALUES (108, 1, 2, '1', 0, NULL, 1762930177957);
INSERT INTO `club_chat_message` VALUES (109, 1, 3, '测试', 0, NULL, 1762930260601);
INSERT INTO `club_chat_message` VALUES (110, 1, 2, '好', 0, NULL, 1762930267775);
INSERT INTO `club_chat_message` VALUES (111, 1, 2, '测试聊天', 0, NULL, 1762930702939);
INSERT INTO `club_chat_message` VALUES (112, 1, 2, '有问题吗', 0, NULL, 1762930712217);
INSERT INTO `club_chat_message` VALUES (113, 1, 3, '没有问题', 0, NULL, 1762930719989);
INSERT INTO `club_chat_message` VALUES (114, 1, 2, 'Hi', 0, NULL, 1762938696282);
INSERT INTO `club_chat_message` VALUES (115, 1, 3, '收到', 0, NULL, 1762938707202);
INSERT INTO `club_chat_message` VALUES (116, 2, 2, '2', 0, NULL, 1763020948537);
INSERT INTO `club_chat_message` VALUES (117, 1, 2, '111', 0, NULL, 1765266991516);

-- ----------------------------
-- Table structure for club_info
-- ----------------------------
DROP TABLE IF EXISTS `club_info`;
CREATE TABLE `club_info`  (
  `id` int NOT NULL AUTO_INCREMENT COMMENT '社团ID',
  `name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '社团名称',
  `logo` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '社团logo',
  `description` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL COMMENT '社团简介',
  `status` int NOT NULL DEFAULT 1 COMMENT '状态 0=禁用 1=正常',
  `order_num` int NOT NULL DEFAULT 9999 COMMENT '排序号',
  `type` int NOT NULL DEFAULT 0 COMMENT '社团类型 0=普通社团 1=院级社团 2=校级社团',
  `member_count` int NOT NULL DEFAULT 0 COMMENT '社团成员数',
  `view_count` int NOT NULL DEFAULT 0 COMMENT '浏览量',
  `address` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '社团地址',
  `contact` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '联系方式',
  `create_user_id` int NOT NULL DEFAULT 0 COMMENT '创建人ID(系统管理员)',
  `forms` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL COMMENT '社团自定义表单',
  `ext_json` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL COMMENT '社团扩展信息JSON',
  `create_time` bigint NOT NULL DEFAULT 0 COMMENT '创建时间',
  `update_time` bigint NOT NULL DEFAULT 0 COMMENT '修改时间',
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `idx_name`(`name` ASC) USING BTREE COMMENT '社团名称唯一索引'
) ENGINE = InnoDB AUTO_INCREMENT = 26 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '社团信息表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of club_info
-- ----------------------------
INSERT INTO `club_info` VALUES (1, '摄影协会', 'https://web-cangqio.oss-cn-hangzhou.aliyuncs.com/club-images/2025/11/19/691dbad9539f497d459a8bf3.jpg', '摄影协会是一个致力于培养学生摄影技能和艺术鉴赏能力的社团。我们定期组织摄影展览、外出采风和技术交流活动，欢迎所有对摄影有兴趣的同学加入。', 1, 2, 0, 45, 1250, '艺术楼203室1', '13800138001', 1, '[{\"name\":\"摄影经验\",\"type\":\"select\",\"options\":[\"无经验\",\"1年以下\",\"1-3年\",\"3年以上\"],\"required\":true},{\"name\":\"拥有设备\",\"type\":\"checkbox\",\"options\":[\"单反相机\",\"微单相机\",\"摄影灯\",\"三脚架\",\"无\"],\"required\":true}]', '{\"founded_year\":2015,\"awards\":[\"校园摄影大赛团体一等奖\",\"全国高校摄影展铜奖\"]}', 1672502400000, 1763612771843);
INSERT INTO `club_info` VALUES (2, '街舞社', 'https://example.com/logos/dance.png', '街舞社是校内最具活力的舞蹈社团，专注于Hip-hop、Breaking、Popping等街舞风格的学习和表演。我们拥有专业的训练场地和经验丰富的指导老师，定期举办舞会和比赛。', 1, 200, 1, 38, 980, '体育馆舞蹈室', '13800138002', 1, '[{\"name\":\"舞蹈基础\",\"type\":\"radio\",\"options\":[\"零基础\",\"初级\",\"中级\",\"高级\"],\"required\":true},{\"name\":\"感兴趣的舞种\",\"type\":\"checkbox\",\"options\":[\"Hip-hop\",\"Breaking\",\"Popping\",\"Locking\",\"Waacking\"],\"required\":true}]', '{\"founded_year\":2017,\"awards\":[\"校园舞蹈大赛冠军\",\"城市街舞挑战赛亚军\"]}', 1675180800000, 1706716800000);
INSERT INTO `club_info` VALUES (3, '编程俱乐部', 'https://example.com/logos/coding.png', '编程俱乐部致力于培养学生的编程能力和计算思维，涵盖Web开发、移动应用、人工智能等多个领域。我们提供项目实践机会和企业参观活动，帮助成员积累实战经验。', 1, 150, 2, 60, 1500, '信息楼502实验室', '13800138003', 1, '[{\"name\":\"编程语言\",\"type\":\"checkbox\",\"options\":[\"Java\",\"Python\",\"C++\",\"JavaScript\",\"其他\"],\"required\":true},{\"name\":\"项目经验\",\"type\":\"textarea\",\"required\":false}]', '{\"founded_year\":2016,\"awards\":[\"ACM程序设计大赛团体二等奖\",\"黑客马拉松最佳创意奖\"]}', 1677859200000, 1709308800000);
INSERT INTO `club_info` VALUES (4, '读书会', 'https://example.com/logos/book.png', '读书会是一个分享阅读体验和思想交流的平台，涵盖文学、哲学、历史等多个领域的经典著作和当代佳作。我们定期举办读书分享会、作者讲座和主题讨论活动。', 1, 300, 0, 42, 850, '图书馆研讨室', '13800138004', 1, '[{\"name\":\"阅读偏好\",\"type\":\"checkbox\",\"options\":[\"文学\",\"哲学\",\"历史\",\"科学\",\"艺术\"],\"required\":true},{\"name\":\"每月阅读量\",\"type\":\"select\",\"options\":[\"1-2本\",\"3-5本\",\"5本以上\"],\"required\":true}]', '{\"founded_year\":2018,\"special_events\":[\"名家讲座\",\"跨校交流读书会\"]}', 1680537600000, 1711900800000);
INSERT INTO `club_info` VALUES (5, '环保协会', 'https://example.com/logos/eco.png', '环保协会致力于推广环保理念和实践，组织校园环保活动和社区服务项目。我们关注气候变化、垃圾分类、生物多样性保护等环境议题，欢迎有环保意识的同学加入。', 1, 400, 1, 35, 720, '科学楼102室', '13800138005', 1, '[{\"name\":\"环保经验\",\"type\":\"radio\",\"options\":[\"无经验\",\"有参与经历\",\"有组织经历\"],\"required\":true},{\"name\":\"关注领域\",\"type\":\"checkbox\",\"options\":[\"垃圾分类\",\"节能减排\",\"生物多样性\",\"环保宣传\"],\"required\":true}]', '{\"founded_year\":2019,\"projects\":[\"校园垃圾分类推广\",\"社区环保宣传\"]}', 1683129600000, 1714579200000);
INSERT INTO `club_info` VALUES (6, '戏剧社', 'https://example.com/logos/drama.png', '戏剧社是一个集编剧、导演、表演、舞台设计于一体的综合性艺术社团。我们每学期排演原创和经典剧目，提供表演技巧培训和舞台实践机会。', 1, 250, 2, 30, 890, '艺术楼剧场', '13800138006', 1, '[{\"name\":\"戏剧经验\",\"type\":\"select\",\"options\":[\"无经验\",\"表演经验\",\"编导经验\",\"舞台技术经验\"],\"required\":true},{\"name\":\"感兴趣的岗位\",\"type\":\"checkbox\",\"options\":[\"演员\",\"导演\",\"编剧\",\"舞美\",\"灯光音效\"],\"required\":true}]', '{\"founded_year\":2014,\"performances\":[\"《等待戈多》\",\"《雷雨》\",\"《暗恋桃花源》\"]}', 1685808000000, 1717257600000);
INSERT INTO `club_info` VALUES (7, '创业协会', 'https://example.com/logos/startup.png', '创业协会为有创业梦想的同学提供资源、指导和交流平台。我们邀请成功创业者分享经验，组织创业竞赛和项目路演，帮助成员将创意转化为现实。', 1, 180, 1, 48, 1100, '经管楼创新创业中心', '13800138007', 1, '[{\"name\":\"创业经历\",\"type\":\"radio\",\"options\":[\"无经验\",\"有创业想法\",\"正在创业\",\"有成功经验\"],\"required\":true},{\"name\":\"关注领域\",\"type\":\"checkbox\",\"options\":[\"科技\",\"文创\",\"社会企业\",\"电子商务\",\"其他\"],\"required\":true}]', '{\"founded_year\":2017,\"events\":[\"创业点子大赛\",\"投资人见面会\"]}', 1688486400000, 1719936000000);
INSERT INTO `club_info` VALUES (8, '国际交流协会', 'https://example.com/logos/international.png', '国际交流协会致力于促进校内外的国际文化交流，组织语言角、文化节和国际学生交流活动。我们为留学生提供校园适应帮助，也为本校学生提供国际视野拓展机会。', 1, 220, 2, 55, 1300, '外语楼多功能厅', '13800138008', 1, '[{\"name\":\"语言能力\",\"type\":\"checkbox\",\"options\":[\"英语\",\"法语\",\"德语\",\"日语\",\"韩语\",\"其他\"],\"required\":true},{\"name\":\"国际经历\",\"type\":\"select\",\"options\":[\"无\",\"短期交流\",\"长期留学\",\"工作经历\"],\"required\":true}]', '{\"founded_year\":2015,\"annual_events\":[\"国际文化节\",\"语言交换计划\"]}', 1691164800000, 1722614400000);
INSERT INTO `club_info` VALUES (9, '棋艺社', 'https://example.com/logos/chess.png', '棋艺社涵盖中国象棋、国际象棋、围棋等多种棋类活动，为棋类爱好者提供交流和比赛平台。我们定期举办校内比赛和邀请专业棋手进行指导。', 0, 500, 0, 25, 650, '学生活动中心305室', '13800138009', 1, '[{\"name\":\"棋类基础\",\"type\":\"select\",\"options\":[\"初学者\",\"业余水平\",\"专业水平\"],\"required\":true},{\"name\":\"擅长棋类\",\"type\":\"checkbox\",\"options\":[\"中国象棋\",\"国际象棋\",\"围棋\",\"五子棋\",\"其他\"],\"required\":true}]', '{\"founded_year\":2016,\"achievements\":[\"校际围棋比赛团体冠军\",\"全国大学生象棋邀请赛个人亚军\"]}', 1693843200000, 1725292800000);
INSERT INTO `club_info` VALUES (10, '音乐协会', 'https://example.com/logos/music.png', '音乐协会是一个集合各类音乐爱好者的平台，涵盖声乐、器乐、作曲等多个方向。我们拥有专业的排练室和设备，定期举办音乐会和校园歌手大赛。', 1, 120, 2, 65, 1450, '艺术楼音乐厅', '13800138010', 1, '[{\"name\":\"音乐经验\",\"type\":\"select\",\"options\":[\"爱好者\",\"1-3年学习经历\",\"3-5年学习经历\",\"5年以上专业训练\"],\"required\":true},{\"name\":\"音乐方向\",\"type\":\"checkbox\",\"options\":[\"声乐\",\"钢琴\",\"吉他\",\"管弦乐\",\"电子音乐\",\"作曲\"],\"required\":true}]', '{\"founded_year\":2013,\"performances\":[\"校园音乐节\",\"毕业季音乐会\"]}', 1696521600000, 1727971200000);
INSERT INTO `club_info` VALUES (11, '志愿者协会', 'https://web-cangqio.oss-cn-hangzhou.aliyuncs.com/club-images/2025/11/20/691e9b298f7c650a5060c559.jpg', '志愿者协会组织各类公益活动和社会服务项目，包括社区服务、支教扶贫、环境保护和特殊群体关爱。我们致力于培养学生的社会责任感和奉献精神。', 1, 99, 1, 70, 1600, '人文楼204室', '13800138011', 1, '[{\"name\":\"志愿服务经验\",\"type\":\"radio\",\"options\":[\"无经验\",\"少于50小时\",\"50-100小时\",\"100小时以上\"],\"required\":true},{\"name\":\"服务方向\",\"type\":\"checkbox\",\"options\":[\"教育支持\",\"环境保护\",\"医疗援助\",\"文化保护\",\"社区服务\"],\"required\":true}]', '{\"founded_year\":2014,\"annual_hours\":1200,\"partner_organizations\":[\"红十字会\",\"希望工程\"]}', 1699200000000, 1763613484202);
INSERT INTO `club_info` VALUES (12, '辩论社', '', '辩论社致力于培养学生的批判性思维和公开演讲能力，定期举办校内辩论赛和参加校际比赛。我们提供系统的辩论训练和实战机会，欢迎有思想、善表达的同学加入。', 1, 280, 0, 32, 780, '人文楼报告厅', '13800138012', 1, '[{\"name\":\"辩论经验\",\"type\":\"select\",\"options\":[\"无经验\",\"校内比赛\",\"地区比赛\",\"全国比赛\"],\"required\":true},{\"name\":\"擅长角色\",\"type\":\"radio\",\"options\":[\"一辩\",\"二辩\",\"三辩\",\"四辩\",\"未定\"],\"required\":true}]', '{\"founded_year\":2017,\"achievements\":[\"全国大学生辩论赛八强\",\"校际辩论邀请赛冠军\"]}', 1701878400000, 1733328000000);
INSERT INTO `club_info` VALUES (13, '科幻协会', '', '科幻协会是一个探索未来科技和文化的社团，组织科幻小说创作、科幻电影赏析和科技前沿讨论。我们鼓励想象力和创造力，关注科技发展对人类社会的影响。', 1, 450, 1, 28, 620, '图书馆创意空间', '13800138013', 1, '[{\"name\":\"科幻兴趣\",\"type\":\"checkbox\",\"options\":[\"科幻文学\",\"科幻影视\",\"科幻游戏\",\"前沿科技\",\"未来学\"],\"required\":true},{\"name\":\"创作经验\",\"type\":\"radio\",\"options\":[\"无经验\",\"有阅读经验\",\"有创作经验\"],\"required\":true}]', '{\"founded_year\":2018,\"publications\":[\"《未来视界》社刊\",\"《星际梦想》作品集\"]}', 1704556800000, 1736006400000);
INSERT INTO `club_info` VALUES (14, '美食社', '', '美食社是一个探索各地美食文化和烹饪技艺的社团，组织美食制作工作坊、餐厅探访和美食文化讲座。我们关注饮食健康和可持续发展，提倡健康饮食理念。', 1, 350, 0, 40, 950, '学生活动中心厨艺室', '13800138014', 1, '[{\"name\":\"烹饪经验\",\"type\":\"select\",\"options\":[\"新手\",\"有一定基础\",\"熟练\",\"专业水平\"],\"required\":true},{\"name\":\"感兴趣的菜系\",\"type\":\"checkbox\",\"options\":[\"中餐\",\"西餐\",\"日韩料理\",\"东南亚美食\",\"烘焙甜点\"],\"required\":true}]', '{\"founded_year\":2019,\"events\":[\"校园美食节\",\"跨文化烹饪比赛\"]}', 1707235200000, 1738684800000);
INSERT INTO `club_info` VALUES (15, '动漫社', 'https://web-cangqio.oss-cn-hangzhou.aliyuncs.com/club-images/2025/07/15/6875c6c4620f9e1ea124969f.jpg', '动漫社是一个聚集动漫爱好者的社团，涵盖动漫鉴赏、Cosplay、原创漫画创作和声优配音等多个方向。我们定期举办动漫展、绘画比赛和配音大赛，为成员提供展示才华的平台。', 1, 230, 1, 52, 1200, '艺术楼创意工作室', '13800138015', 1, '[{\"name\":\"动漫经验\",\"type\":\"radio\",\"options\":[\"爱好者\",\"创作者\",\"Coser\",\"配音爱好者\"],\"required\":true},{\"name\":\"喜欢的类型\",\"type\":\"checkbox\",\"options\":[\"少年漫\",\"少女漫\",\"治愈系\",\"科幻\",\"奇幻\",\"悬疑\",\"选项7\"],\"required\":true}]', '{\"founded_year\":2016,\"annual_events\":[\"校园动漫展\",\"原创漫画大赛\"]}', 1709913600000, 1741363200000);
INSERT INTO `club_info` VALUES (21, '滑板社', 'https://web-cangqio.oss-cn-hangzhou.aliyuncs.com/club-images/2025/07/24/6882475adeb895027a7f07b1.png', '滑板社', 1, 1, 0, 0, 0, '大学生活动中心', '134432121', 1, '[{\"name\":\"测试社团报名\",\"type\":\"text\",\"required\":true,\"options\":[]}]', NULL, 1753368425947, 1763612773894);
INSERT INTO `club_info` VALUES (25, '11', '', '', 1, 9999, 0, 0, 0, '', '', 1, NULL, NULL, 1754980675023, 0);

-- ----------------------------
-- Table structure for club_member
-- ----------------------------
DROP TABLE IF EXISTS `club_member`;
CREATE TABLE `club_member`  (
  `id` int NOT NULL AUTO_INCREMENT COMMENT '成员ID',
  `user_id` int NOT NULL COMMENT '用户ID',
  `club_id` int NOT NULL COMMENT '社团ID',
  `type` int NOT NULL DEFAULT 0 COMMENT '成员类型 0=普通成员 1=干部 2=社长',
  `status` int NOT NULL DEFAULT 1 COMMENT '状态 0=禁用 1=正常 2=退社申请中',
  `join_time` bigint NOT NULL DEFAULT 0 COMMENT '加入时间',
  `quit_time` bigint NOT NULL DEFAULT 0 COMMENT '退出时间',
  `ext_json` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL COMMENT '成员扩展信息JSON',
  `create_time` bigint NOT NULL DEFAULT 0 COMMENT '创建时间',
  `update_time` bigint NOT NULL DEFAULT 0 COMMENT '修改时间',
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `idx_user_club`(`user_id` ASC, `club_id` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 29 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '社团成员表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of club_member
-- ----------------------------
INSERT INTO `club_member` VALUES (2, 2, 14, 2, 1, 0, 0, NULL, 0, 0);
INSERT INTO `club_member` VALUES (3, 3, 10, 1, 1, 0, 0, NULL, 0, 0);
INSERT INTO `club_member` VALUES (6, 8, 15, 0, 2, 0, 0, NULL, 0, 1752409763255);
INSERT INTO `club_member` VALUES (7, 3, 15, 2, 1, 0, 0, NULL, 0, 1752409763222);
INSERT INTO `club_member` VALUES (16, 2, 21, 2, 1, 1753368425963, 0, NULL, 1753368425963, 0);
INSERT INTO `club_member` VALUES (17, 3, 1, 0, 1, 0, 0, NULL, 0, 0);
INSERT INTO `club_member` VALUES (21, 9, 25, 2, 1, 1754980675032, 0, NULL, 1754980675032, 0);
INSERT INTO `club_member` VALUES (28, 2, 15, 1, 1, 1763019216920, 0, NULL, 1763019216920, 1763040080520);

-- ----------------------------
-- Table structure for club_recruitment
-- ----------------------------
DROP TABLE IF EXISTS `club_recruitment`;
CREATE TABLE `club_recruitment`  (
  `id` int NOT NULL AUTO_INCREMENT COMMENT '招新ID',
  `club_id` int NOT NULL COMMENT '社团ID',
  `config_id` int NOT NULL COMMENT '招新配置ID',
  `title` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '招新标题',
  `description` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL COMMENT '招新描述',
  `status` int NOT NULL DEFAULT 0 COMMENT '状态 0=审核中 1=进行中 2=已结束 3=已驳回',
  `start_time` bigint NOT NULL DEFAULT 0 COMMENT '开始时间',
  `end_time` bigint NOT NULL DEFAULT 0 COMMENT '结束时间',
  `plan_count` int NOT NULL DEFAULT 0 COMMENT '计划招收人数',
  `join_count` int NOT NULL DEFAULT 0 COMMENT '已申请人数',
  `pass_count` int NOT NULL DEFAULT 0 COMMENT '已通过人数',
  `need_interview` int NOT NULL DEFAULT 0 COMMENT '是否需要面试 0=不需要 1=需要',
  `poster` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '招新海报',
  `forms` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '招新表单JSON',
  `review_comment` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL COMMENT '审核意见',
  `ext_json` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL COMMENT '招新扩展信息JSON',
  `create_time` bigint NOT NULL DEFAULT 0 COMMENT '创建时间',
  `update_time` bigint NOT NULL DEFAULT 0 COMMENT '修改时间',
  `interview_place` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '面试地点',
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `idx_club_recruitment_title`(`club_id` ASC, `title` ASC) USING BTREE COMMENT '同一社团下招新标题唯一索引',
  INDEX `idx_club_id`(`club_id` ASC) USING BTREE,
  INDEX `idx_config_id`(`config_id` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 7 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '社团招新表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of club_recruitment
-- ----------------------------
INSERT INTO `club_recruitment` VALUES (4, 21, 2, '测试招新', '测试招新', 2, 1753660800000, 1753660900000, 21, 1, 0, 0, '', '[{\"name\":\"申请理由\",\"type\":\"textarea\",\"required\":true},{\"name\":\"性别\",\"type\":\"checkbox\",\"required\":false,\"options\":[\"男\",\"女\"]}]', NULL, NULL, 1753685839573, 1755052500130, NULL);
INSERT INTO `club_recruitment` VALUES (5, 21, 2, '111', '滑板社招新', 2, 1753920000000, 1766013726641, 66, 1, 0, 1, 'https://web-cangqio.oss-cn-hangzhou.aliyuncs.com/club-images/2025/07/31/688b6023b478acd1d05af345.jpg', '[{\"name\":\"申请理由\",\"type\":\"textarea\",\"required\":true}]', '', NULL, 1753963252918, 1762705269453, '大学生活动中心');
INSERT INTO `club_recruitment` VALUES (6, 15, 4, '动漫社第一次招新', '动漫社第一次招新', 0, 1762992000000, 1767013726641, 11, 3, 10, 1, 'https://web-cangqio.oss-cn-hangzhou.aliyuncs.com/club-images/2025/11/12/691471cc39c86ff67a359b1a.jpg', '[{\"name\":\"申请理由\",\"type\":\"textarea\",\"required\":true}]', '', NULL, 1762949398953, 1763002330064, '10323');

-- ----------------------------
-- Table structure for club_recruitment_config
-- ----------------------------
DROP TABLE IF EXISTS `club_recruitment_config`;
CREATE TABLE `club_recruitment_config`  (
  `id` int NOT NULL AUTO_INCREMENT COMMENT '配置ID',
  `name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '配置名称',
  `semester` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '学期(如2023-2024-1)',
  `global_start_time` bigint NOT NULL DEFAULT 0 COMMENT '全局招新开始时间',
  `global_end_time` bigint NOT NULL DEFAULT 0 COMMENT '全局招新结束时间',
  `status` int NOT NULL DEFAULT 1 COMMENT '状态 0=禁用 1=启用',
  `description` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '配置说明',
  `create_user_id` int NOT NULL DEFAULT 0 COMMENT '创建人ID',
  `create_time` bigint NOT NULL DEFAULT 0 COMMENT '创建时间',
  `update_time` bigint NOT NULL DEFAULT 0 COMMENT '修改时间',
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `idx_semester`(`semester` ASC) USING BTREE COMMENT '学期唯一索引'
) ENGINE = InnoDB AUTO_INCREMENT = 8 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '招新配置表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of club_recruitment_config
-- ----------------------------
INSERT INTO `club_recruitment_config` VALUES (2, '测试创建招新', '2024-2025-2', 1753421726641, 1766013726641, 1, '测试数据', 1, 1753421754168, 1763599547912);
INSERT INTO `club_recruitment_config` VALUES (4, '2025年第一次社团招新', '2024-2025-1', 1761926400000, 1763308800000, 0, '2025社团第一次招新', 4, 1753421839629, 1763599107755);

-- ----------------------------
-- Table structure for club_user
-- ----------------------------
DROP TABLE IF EXISTS `club_user`;
CREATE TABLE `club_user`  (
  `id` int NOT NULL AUTO_INCREMENT COMMENT '用户ID',
  `username` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '用户名称',
  `status` int NOT NULL DEFAULT 1 COMMENT '状态 0=禁用 1=正常',
  `avatar` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '头像',
  `gender` int NOT NULL DEFAULT 0 COMMENT '性别 0=未知 1=男 2=女',
  `mobile` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '手机号',
  `email` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '邮箱',
  `openid` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '微信OpenID',
  `unionid` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '微信UnionID',
  `student_id` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '学号',
  `college` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '学院',
  `major` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '专业',
  `class_name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '班级',
  `forms` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL COMMENT '用户表单数据JSON',
  `ext_json` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL COMMENT '用户扩展信息JSON',
  `create_time` bigint NOT NULL DEFAULT 0 COMMENT '创建时间',
  `update_time` bigint NOT NULL DEFAULT 0 COMMENT '修改时间',
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `idx_student_id`(`student_id` ASC) USING BTREE COMMENT '学号唯一索引',
  UNIQUE INDEX `idx_openid`(`openid` ASC) USING BTREE COMMENT '微信OpenID唯一索引',
  UNIQUE INDEX `idx_unionid`(`unionid` ASC) USING BTREE COMMENT '微信UnionID唯一索引'
) ENGINE = InnoDB AUTO_INCREMENT = 13 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '用户表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of club_user
-- ----------------------------
INSERT INTO `club_user` VALUES (2, '测试号', 1, 'https://web-cangqio.oss-cn-hangzhou.aliyuncs.com/club-images/2025/07/20/687c93d0089a2de0df23a849.jpg', 1, '13800138000', 'test@example.com', 'phoneLogin', '', '2024010101', '信息工程学院', '计算机科学与技术', '计算机科学与技术2班', '', '', 0, 0);
INSERT INTO `club_user` VALUES (3, 'wx175021706031', 1, 'https://web-cangqio.oss-cn-hangzhou.aliyuncs.com/club-images/2025/06/19/6853623b7b6b945e266ed66b.jpg', 2, '19079950171', '11', 'oSbrz602ZdZVflygNVFzuSti4nLc', NULL, '111', '机械工程学院', '计科', '11', NULL, NULL, 1750217060310, 0);
INSERT INTO `club_user` VALUES (6, '张三', 0, NULL, 1, '11', '22', NULL, NULL, '11', '艺术学院', '艺术', '艺术三班', NULL, NULL, 0, 0);
INSERT INTO `club_user` VALUES (7, '李四', 1, NULL, 1, '11', '11', NULL, NULL, '22', '体育学院', '体育', '体育四班', NULL, NULL, 0, 0);
INSERT INTO `club_user` VALUES (8, '张三丰', 1, NULL, 1, '11', '11', NULL, NULL, '44', '测试号', '测试', '测试', NULL, NULL, 0, 0);
INSERT INTO `club_user` VALUES (9, '张三测试', 0, NULL, 0, NULL, NULL, NULL, NULL, '20250001', '测试学院', '测试专业', NULL, NULL, NULL, 1752459090000, 1752459090000);
INSERT INTO `club_user` VALUES (12, 'wx1762778307195', 1, 'https://web-cangqio.oss-cn-hangzhou.aliyuncs.com/club-images/2025/11/10/6911dcdb7108533d75656471.jpg', 1, '19079950171', '22', 'oSbrz6wy2KlH7DEm6yIJHZqM36iI', NULL, '40', '信息工程学院', '软件技术', '40', NULL, NULL, 1762778307195, 0);

-- ----------------------------
-- Table structure for system_announcement
-- ----------------------------
DROP TABLE IF EXISTS `system_announcement`;
CREATE TABLE `system_announcement`  (
  `id` int NOT NULL AUTO_INCREMENT COMMENT '公告ID',
  `title` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '公告标题',
  `content` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '公告内容',
  `status` int NOT NULL DEFAULT 1 COMMENT '状态 0=禁用 1=正常',
  `type` int NOT NULL DEFAULT 0 COMMENT '类型 0=普通公告 1=重要公告 2=紧急公告',
  `view_count` int NOT NULL DEFAULT 0 COMMENT '浏览量',
  `publisher_id` int NOT NULL COMMENT '发布者ID(管理员ID)',
  `cover_image` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '封面图片',
  `is_top` int NOT NULL DEFAULT 0 COMMENT '是否置顶 0=否 1=是',
  `ext_json` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL COMMENT '公告扩展信息JSON',
  `create_time` bigint NOT NULL DEFAULT 0 COMMENT '创建时间',
  `update_time` bigint NOT NULL DEFAULT 0 COMMENT '修改时间',
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `idx_status_type`(`status` ASC, `type` ASC) USING BTREE,
  INDEX `idx_is_top`(`is_top` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 6 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '系统公告表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of system_announcement
-- ----------------------------
INSERT INTO `system_announcement` VALUES (2, '明天放假', '11111', 1, 1, 13, 1, 'https://web-cangqio.oss-cn-hangzhou.aliyuncs.com/club-images/2025/07/31/688b6023b478acd1d05af345.jpg', 1, NULL, 1753330056820, 1754982621704);
INSERT INTO `system_announcement` VALUES (3, '7月24日', '程序功能大体完成', 1, 2, 10, 1, '', 0, NULL, 1753370487298, 1754982712420);
INSERT INTO `system_announcement` VALUES (4, '毕设终于写完了', '开始写毕业设计论文部分', 1, 0, 8, 5, '', 0, NULL, 1753423306365, 1754022140052);
INSERT INTO `system_announcement` VALUES (5, '测试', '测试', 1, 1, 0, 4, NULL, 1, NULL, 1763599274375, 1763599283736);

-- ----------------------------
-- Table structure for user_notification
-- ----------------------------
DROP TABLE IF EXISTS `user_notification`;
CREATE TABLE `user_notification`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '通知ID',
  `user_id` bigint NOT NULL COMMENT '用户ID',
  `type` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '通知类型: activity_cancel=活动取消, check_in=签到成功, apply_approved=活动报名审核通过, apply_rejected=活动报名审核拒绝, club_apply_approved=社团申请审核通过, club_apply_rejected=社团申请审核拒绝, activity_reminder=活动开始提醒',
  `title` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '通知标题',
  `message` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '通知内容',
  `related_id` bigint NULL DEFAULT NULL COMMENT '关联ID（如活动ID、申请ID等）',
  `is_read` tinyint NULL DEFAULT 0 COMMENT '是否已读 0=未读 1=已读',
  `ext_data` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL COMMENT '扩展数据JSON',
  `create_time` bigint NOT NULL COMMENT '创建时间',
  `read_time` bigint NULL DEFAULT NULL COMMENT '已读时间',
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `idx_user_id`(`user_id` ASC) USING BTREE,
  INDEX `idx_is_read`(`is_read` ASC) USING BTREE,
  INDEX `idx_create_time`(`create_time` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 198 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '用户消息通知表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of user_notification
-- ----------------------------
INSERT INTO `user_notification` VALUES (3, 3, 'activity_cancel', '活动取消通知', '您报名的活动 \"测试\" 已被取消', 22, 1, NULL, 1762866353975, 1762867105883);
INSERT INTO `user_notification` VALUES (8, 3, 'activity_cancel', '活动取消通知', '您报名的活动 \"测试\" 已被取消', 22, 1, NULL, 1762873766720, 1762915330982);
INSERT INTO `user_notification` VALUES (9, 3, 'apply_approved', '报名审核通过', '您的活动\"测试\"报名申请已通过', 22, 1, NULL, 1762915260480, 1762915329878);
INSERT INTO `user_notification` VALUES (10, 3, 'apply_rejected', '报名审核未通过', '您的活动\"测试\"报名申请未通过', 22, 1, NULL, 1762915313593, 1762915326671);
INSERT INTO `user_notification` VALUES (11, 3, 'activity_cancel', '活动取消通知', '您报名的活动 \"测试\" 已被取消', 22, 1, NULL, 1762916057862, 1762934686863);
INSERT INTO `user_notification` VALUES (13, 2, 'apply_approved', '报名审核通过', '您的活动\"测试2\"报名申请已通过', 19, 1, NULL, 1762916252193, 1762916317288);
INSERT INTO `user_notification` VALUES (14, 2, 'apply_approved', '报名审核通过', '您的活动\"测试2\"报名申请已通过', 19, 1, NULL, 1762916688252, 1763020419840);
INSERT INTO `user_notification` VALUES (15, 2, 'apply_approved', '报名审核通过', '您的活动\"测试2\"报名申请已通过', 19, 1, NULL, 1762916774237, 1763020419840);
INSERT INTO `user_notification` VALUES (16, 3, 'apply_approved', '报名审核通过', '您的活动\"测试\"报名申请已通过', 22, 1, NULL, 1762916937087, 1762934685425);
INSERT INTO `user_notification` VALUES (19, 3, 'system_broadcast', '系统广播通知', '这是一条系统广播消息', NULL, 1, NULL, 1762937788700, 1762937795968);
INSERT INTO `user_notification` VALUES (20, 6, 'system_broadcast', '系统广播通知', '这是一条系统广播消息', NULL, 0, NULL, 1762937788719, NULL);
INSERT INTO `user_notification` VALUES (21, 7, 'system_broadcast', '系统广播通知', '这是一条系统广播消息', NULL, 0, NULL, 1762937788730, NULL);
INSERT INTO `user_notification` VALUES (22, 8, 'system_broadcast', '系统广播通知', '这是一条系统广播消息', NULL, 0, NULL, 1762937788753, NULL);
INSERT INTO `user_notification` VALUES (23, 9, 'system_broadcast', '系统广播通知', '这是一条系统广播消息', NULL, 0, NULL, 1762937788768, NULL);
INSERT INTO `user_notification` VALUES (24, 12, 'system_broadcast', '系统广播通知', '这是一条系统广播消息', NULL, 0, NULL, 1762937788785, NULL);
INSERT INTO `user_notification` VALUES (27, 6, 'system_broadcast', '系统广播通知1111', '这是一条系统广播消息1111', NULL, 0, NULL, 1762937808450, NULL);
INSERT INTO `user_notification` VALUES (28, 7, 'system_broadcast', '系统广播通知1111', '这是一条系统广播消息1111', NULL, 0, NULL, 1762937808463, NULL);
INSERT INTO `user_notification` VALUES (29, 8, 'system_broadcast', '系统广播通知1111', '这是一条系统广播消息1111', NULL, 0, NULL, 1762937808476, NULL);
INSERT INTO `user_notification` VALUES (30, 9, 'system_broadcast', '系统广播通知1111', '这是一条系统广播消息1111', NULL, 0, NULL, 1762937808485, NULL);
INSERT INTO `user_notification` VALUES (31, 12, 'system_broadcast', '系统广播通知1111', '这是一条系统广播消息1111', NULL, 0, NULL, 1762937808493, NULL);
INSERT INTO `user_notification` VALUES (34, 6, 'system_broadcast', '系统广播通知1111', '这是一条系统广播消息1111', NULL, 0, NULL, 1762937822676, NULL);
INSERT INTO `user_notification` VALUES (35, 7, 'system_broadcast', '系统广播通知1111', '这是一条系统广播消息1111', NULL, 0, NULL, 1762937822684, NULL);
INSERT INTO `user_notification` VALUES (36, 8, 'system_broadcast', '系统广播通知1111', '这是一条系统广播消息1111', NULL, 0, NULL, 1762937822692, NULL);
INSERT INTO `user_notification` VALUES (37, 9, 'system_broadcast', '系统广播通知1111', '这是一条系统广播消息1111', NULL, 0, NULL, 1762937822700, NULL);
INSERT INTO `user_notification` VALUES (38, 12, 'system_broadcast', '系统广播通知1111', '这是一条系统广播消息1111', NULL, 0, NULL, 1762937822710, NULL);
INSERT INTO `user_notification` VALUES (41, 6, 'system_broadcast', '系统广播通知1111', '这是一条系统广播消息1111', NULL, 0, NULL, 1762937830468, NULL);
INSERT INTO `user_notification` VALUES (42, 7, 'system_broadcast', '系统广播通知1111', '这是一条系统广播消息1111', NULL, 0, NULL, 1762937830481, NULL);
INSERT INTO `user_notification` VALUES (43, 8, 'system_broadcast', '系统广播通知1111', '这是一条系统广播消息1111', NULL, 0, NULL, 1762937830493, NULL);
INSERT INTO `user_notification` VALUES (44, 9, 'system_broadcast', '系统广播通知1111', '这是一条系统广播消息1111', NULL, 0, NULL, 1762937830506, NULL);
INSERT INTO `user_notification` VALUES (45, 12, 'system_broadcast', '系统广播通知1111', '这是一条系统广播消息1111', NULL, 0, NULL, 1762937830520, NULL);
INSERT INTO `user_notification` VALUES (48, 6, 'system_broadcast', '系统广播通知1111', '这是一条系统广播消息1111', NULL, 0, NULL, 1762937847673, NULL);
INSERT INTO `user_notification` VALUES (49, 7, 'system_broadcast', '系统广播通知1111', '这是一条系统广播消息1111', NULL, 0, NULL, 1762937847684, NULL);
INSERT INTO `user_notification` VALUES (50, 8, 'system_broadcast', '系统广播通知1111', '这是一条系统广播消息1111', NULL, 0, NULL, 1762937847695, NULL);
INSERT INTO `user_notification` VALUES (51, 9, 'system_broadcast', '系统广播通知1111', '这是一条系统广播消息1111', NULL, 0, NULL, 1762937847705, NULL);
INSERT INTO `user_notification` VALUES (52, 12, 'system_broadcast', '系统广播通知1111', '这是一条系统广播消息1111', NULL, 0, NULL, 1762937847711, NULL);
INSERT INTO `user_notification` VALUES (55, 6, 'system_broadcast', '系统广播通知1111', '这是一条系统广播消息1111', NULL, 0, NULL, 1762937871335, NULL);
INSERT INTO `user_notification` VALUES (56, 7, 'system_broadcast', '系统广播通知1111', '这是一条系统广播消息1111', NULL, 0, NULL, 1762937871345, NULL);
INSERT INTO `user_notification` VALUES (57, 8, 'system_broadcast', '系统广播通知1111', '这是一条系统广播消息1111', NULL, 0, NULL, 1762937871354, NULL);
INSERT INTO `user_notification` VALUES (58, 9, 'system_broadcast', '系统广播通知1111', '这是一条系统广播消息1111', NULL, 0, NULL, 1762937871365, NULL);
INSERT INTO `user_notification` VALUES (59, 12, 'system_broadcast', '系统广播通知1111', '这是一条系统广播消息1111', NULL, 0, NULL, 1762937871374, NULL);
INSERT INTO `user_notification` VALUES (62, 6, 'system_broadcast', '系统广播通知1111', '这是一条系统广播消息1111', NULL, 0, NULL, 1762937901767, NULL);
INSERT INTO `user_notification` VALUES (63, 7, 'system_broadcast', '系统广播通知1111', '这是一条系统广播消息1111', NULL, 0, NULL, 1762937901774, NULL);
INSERT INTO `user_notification` VALUES (64, 8, 'system_broadcast', '系统广播通知1111', '这是一条系统广播消息1111', NULL, 0, NULL, 1762937901781, NULL);
INSERT INTO `user_notification` VALUES (65, 9, 'system_broadcast', '系统广播通知1111', '这是一条系统广播消息1111', NULL, 0, NULL, 1762937901790, NULL);
INSERT INTO `user_notification` VALUES (66, 12, 'system_broadcast', '系统广播通知1111', '这是一条系统广播消息1111', NULL, 0, NULL, 1762937901799, NULL);
INSERT INTO `user_notification` VALUES (69, 6, 'system_broadcast', '系统广播通知1111', '这是一条系统广播消息1111', NULL, 0, NULL, 1762938391647, NULL);
INSERT INTO `user_notification` VALUES (70, 7, 'system_broadcast', '系统广播通知1111', '这是一条系统广播消息1111', NULL, 0, NULL, 1762938391651, NULL);
INSERT INTO `user_notification` VALUES (71, 8, 'system_broadcast', '系统广播通知1111', '这是一条系统广播消息1111', NULL, 0, NULL, 1762938391656, NULL);
INSERT INTO `user_notification` VALUES (72, 9, 'system_broadcast', '系统广播通知1111', '这是一条系统广播消息1111', NULL, 0, NULL, 1762938391663, NULL);
INSERT INTO `user_notification` VALUES (73, 12, 'system_broadcast', '系统广播通知1111', '这是一条系统广播消息1111', NULL, 0, NULL, 1762938391668, NULL);
INSERT INTO `user_notification` VALUES (76, 6, 'system_broadcast', '系统广播通知1111', '这是一条系统广播消息222', NULL, 0, NULL, 1762938406833, NULL);
INSERT INTO `user_notification` VALUES (77, 7, 'system_broadcast', '系统广播通知1111', '这是一条系统广播消息222', NULL, 0, NULL, 1762938406840, NULL);
INSERT INTO `user_notification` VALUES (78, 8, 'system_broadcast', '系统广播通知1111', '这是一条系统广播消息222', NULL, 0, NULL, 1762938406845, NULL);
INSERT INTO `user_notification` VALUES (79, 9, 'system_broadcast', '系统广播通知1111', '这是一条系统广播消息222', NULL, 0, NULL, 1762938406851, NULL);
INSERT INTO `user_notification` VALUES (80, 12, 'system_broadcast', '系统广播通知1111', '这是一条系统广播消息222', NULL, 0, NULL, 1762938406855, NULL);
INSERT INTO `user_notification` VALUES (81, 3, 'admin_notification', '测试通知', '这是一条测试消息', NULL, 1, NULL, 1762938432576, 1762938443141);
INSERT INTO `user_notification` VALUES (82, 2, 'admin_notification', '测试通知', '这是一条测试消息', NULL, 1, NULL, 1762938496378, 1763020419840);
INSERT INTO `user_notification` VALUES (83, 2, 'admin_notification', '测试通知', '这是一条测试消息', NULL, 1, NULL, 1762938990086, 1763020419840);
INSERT INTO `user_notification` VALUES (85, 2, 'club_apply_approved', '社团申请通过', '恭喜！您加入社团 \"动漫社\" 的申请已通过', 15, 1, NULL, 1762999350756, 1762999387212);
INSERT INTO `user_notification` VALUES (86, 2, 'system_broadcast', '系统广播通知1111', '这是一条系统广播消息222', NULL, 1, NULL, 1762999376822, 1763020419840);
INSERT INTO `user_notification` VALUES (87, 3, 'system_broadcast', '系统广播通知1111', '这是一条系统广播消息222', NULL, 1, NULL, 1762999376834, 1763020175413);
INSERT INTO `user_notification` VALUES (88, 6, 'system_broadcast', '系统广播通知1111', '这是一条系统广播消息222', NULL, 0, NULL, 1762999376845, NULL);
INSERT INTO `user_notification` VALUES (89, 7, 'system_broadcast', '系统广播通知1111', '这是一条系统广播消息222', NULL, 0, NULL, 1762999377180, NULL);
INSERT INTO `user_notification` VALUES (90, 8, 'system_broadcast', '系统广播通知1111', '这是一条系统广播消息222', NULL, 0, NULL, 1762999377193, NULL);
INSERT INTO `user_notification` VALUES (91, 9, 'system_broadcast', '系统广播通知1111', '这是一条系统广播消息222', NULL, 0, NULL, 1762999377202, NULL);
INSERT INTO `user_notification` VALUES (92, 12, 'system_broadcast', '系统广播通知1111', '这是一条系统广播消息222', NULL, 0, NULL, 1762999377213, NULL);
INSERT INTO `user_notification` VALUES (93, 2, 'club_apply_approved', '社团申请通过', '恭喜！您加入社团 \"动漫社\" 的申请已通过', 15, 1, NULL, 1763001279701, 1763001561936);
INSERT INTO `user_notification` VALUES (94, 2, 'club_apply_rejected', '社团申请未通过', '很遗憾，您加入社团 \"动漫社\" 的申请未通过。原因：理由不够充分', 15, 1, NULL, 1763001321149, 1763001558676);
INSERT INTO `user_notification` VALUES (95, 2, 'club_apply_approved', '社团申请通过', '恭喜！您加入社团 \"动漫社\" 的申请已通过', 15, 1, NULL, 1763016064230, 1763016204675);
INSERT INTO `user_notification` VALUES (96, 2, 'club_apply_approved', '社团申请通过', '恭喜！您加入社团 \"动漫社\" 的申请已通过', 15, 1, NULL, 1763016253797, 1763020419840);
INSERT INTO `user_notification` VALUES (99, 8, 'club_quit_apply', '退社申请', '成员 \"测试号\" 申请退出社团 \"动漫社\"', 15, 0, NULL, 1763019226598, NULL);
INSERT INTO `user_notification` VALUES (100, 3, 'club_quit_apply', '退社申请', '成员 \"测试号\" 申请退出社团 \"动漫社\"', 15, 1, NULL, 1763019226601, 1763020175413);
INSERT INTO `user_notification` VALUES (101, 2, 'club_quit_rejected', '退社申请拒绝', '您的退社申请未通过，您仍是社团 \"动漫社\" 的成员', 15, 1, NULL, 1763019247555, 1763019286182);
INSERT INTO `user_notification` VALUES (102, 2, 'system_broadcast', '系统广播通知', '这是一条系统广播消息', NULL, 0, NULL, 1763022930879, NULL);
INSERT INTO `user_notification` VALUES (103, 3, 'system_broadcast', '系统广播通知', '这是一条系统广播消息', NULL, 1, NULL, 1763022930914, 1763606354954);
INSERT INTO `user_notification` VALUES (104, 6, 'system_broadcast', '系统广播通知', '这是一条系统广播消息', NULL, 0, NULL, 1763022930922, NULL);
INSERT INTO `user_notification` VALUES (105, 7, 'system_broadcast', '系统广播通知', '这是一条系统广播消息', NULL, 0, NULL, 1763022930933, NULL);
INSERT INTO `user_notification` VALUES (106, 8, 'system_broadcast', '系统广播通知', '这是一条系统广播消息', NULL, 0, NULL, 1763022930942, NULL);
INSERT INTO `user_notification` VALUES (107, 9, 'system_broadcast', '系统广播通知', '这是一条系统广播消息', NULL, 0, NULL, 1763022930950, NULL);
INSERT INTO `user_notification` VALUES (108, 12, 'system_broadcast', '系统广播通知', '这是一条系统广播消息', NULL, 0, NULL, 1763022930959, NULL);
INSERT INTO `user_notification` VALUES (109, 2, 'system_broadcast', '系统广播通知', '这是一条系统广播消息', NULL, 0, NULL, 1763023254412, NULL);
INSERT INTO `user_notification` VALUES (110, 3, 'system_broadcast', '系统广播通知', '这是一条系统广播消息', NULL, 1, NULL, 1763023254422, 1763606354954);
INSERT INTO `user_notification` VALUES (111, 6, 'system_broadcast', '系统广播通知', '这是一条系统广播消息', NULL, 0, NULL, 1763023254430, NULL);
INSERT INTO `user_notification` VALUES (112, 7, 'system_broadcast', '系统广播通知', '这是一条系统广播消息', NULL, 0, NULL, 1763023254437, NULL);
INSERT INTO `user_notification` VALUES (113, 8, 'system_broadcast', '系统广播通知', '这是一条系统广播消息', NULL, 0, NULL, 1763023254445, NULL);
INSERT INTO `user_notification` VALUES (114, 9, 'system_broadcast', '系统广播通知', '这是一条系统广播消息', NULL, 0, NULL, 1763023254452, NULL);
INSERT INTO `user_notification` VALUES (115, 12, 'system_broadcast', '系统广播通知', '这是一条系统广播消息', NULL, 0, NULL, 1763023254457, NULL);
INSERT INTO `user_notification` VALUES (116, 2, 'system_broadcast', '系统广播通知', '这是一条系统广播消息', NULL, 0, NULL, 1763605723840, NULL);
INSERT INTO `user_notification` VALUES (117, 3, 'system_broadcast', '系统广播通知', '这是一条系统广播消息', NULL, 1, NULL, 1763605723882, 1763606354954);
INSERT INTO `user_notification` VALUES (118, 6, 'system_broadcast', '系统广播通知', '这是一条系统广播消息', NULL, 0, NULL, 1763605723913, NULL);
INSERT INTO `user_notification` VALUES (119, 7, 'system_broadcast', '系统广播通知', '这是一条系统广播消息', NULL, 0, NULL, 1763605723924, NULL);
INSERT INTO `user_notification` VALUES (120, 8, 'system_broadcast', '系统广播通知', '这是一条系统广播消息', NULL, 0, NULL, 1763605723935, NULL);
INSERT INTO `user_notification` VALUES (121, 9, 'system_broadcast', '系统广播通知', '这是一条系统广播消息', NULL, 0, NULL, 1763605723949, NULL);
INSERT INTO `user_notification` VALUES (122, 12, 'system_broadcast', '系统广播通知', '这是一条系统广播消息', NULL, 0, NULL, 1763605723966, NULL);
INSERT INTO `user_notification` VALUES (123, 3, 'admin_notification', '管理员消息', '11213', NULL, 1, NULL, 1763606017897, 1763606354954);
INSERT INTO `user_notification` VALUES (124, 3, 'admin_notification', '管理员消息', '111', NULL, 1, NULL, 1763606344068, 1763606354954);
INSERT INTO `user_notification` VALUES (125, 3, 'admin_notification', '管理员消息', '2312', NULL, 0, NULL, 1763610233818, NULL);
INSERT INTO `user_notification` VALUES (126, 3, 'admin_notification', '管理员消息', '312321', NULL, 0, NULL, 1763610248706, NULL);
INSERT INTO `user_notification` VALUES (127, 2, 'system_broadcast', '系统公告', '这是一条全员广播消息', NULL, 0, NULL, 1763610282152, NULL);
INSERT INTO `user_notification` VALUES (128, 3, 'system_broadcast', '系统公告', '这是一条全员广播消息', NULL, 0, NULL, 1763610282178, NULL);
INSERT INTO `user_notification` VALUES (129, 6, 'system_broadcast', '系统公告', '这是一条全员广播消息', NULL, 0, NULL, 1763610282191, NULL);
INSERT INTO `user_notification` VALUES (130, 7, 'system_broadcast', '系统公告', '这是一条全员广播消息', NULL, 0, NULL, 1763610282297, NULL);
INSERT INTO `user_notification` VALUES (131, 8, 'system_broadcast', '系统公告', '这是一条全员广播消息', NULL, 0, NULL, 1763610282315, NULL);
INSERT INTO `user_notification` VALUES (132, 9, 'system_broadcast', '系统公告', '这是一条全员广播消息', NULL, 0, NULL, 1763610282325, NULL);
INSERT INTO `user_notification` VALUES (133, 12, 'system_broadcast', '系统公告', '这是一条全员广播消息', NULL, 0, NULL, 1763610282334, NULL);
INSERT INTO `user_notification` VALUES (134, 3, 'admin_notification', '系统通知', '这是一条来自管理员的系统通知', NULL, 0, NULL, 1763610290114, NULL);
INSERT INTO `user_notification` VALUES (135, 3, 'admin_notification', '管理员消息', '12323', NULL, 0, NULL, 1763610296317, NULL);
INSERT INTO `user_notification` VALUES (136, 3, 'admin_notification', '管理员消息', '123321', NULL, 0, NULL, 1763610506534, NULL);
INSERT INTO `user_notification` VALUES (137, 3, 'admin_notification', '管理员消息', '1233213', NULL, 0, NULL, 1763610530674, NULL);
INSERT INTO `user_notification` VALUES (138, 3, 'admin_notification', '管理员消息', '2123123', NULL, 0, NULL, 1763611045094, NULL);
INSERT INTO `user_notification` VALUES (139, 3, 'admin_notification', '系统通知', '这是一条来自管理员的系统通知', NULL, 0, NULL, 1763611054759, NULL);
INSERT INTO `user_notification` VALUES (140, 2, 'system_broadcast', '系统公告', '这是一条全员广播消息', NULL, 0, NULL, 1763611060647, NULL);
INSERT INTO `user_notification` VALUES (141, 3, 'system_broadcast', '系统公告', '这是一条全员广播消息', NULL, 0, NULL, 1763611060655, NULL);
INSERT INTO `user_notification` VALUES (142, 6, 'system_broadcast', '系统公告', '这是一条全员广播消息', NULL, 0, NULL, 1763611060661, NULL);
INSERT INTO `user_notification` VALUES (143, 7, 'system_broadcast', '系统公告', '这是一条全员广播消息', NULL, 0, NULL, 1763611060670, NULL);
INSERT INTO `user_notification` VALUES (144, 8, 'system_broadcast', '系统公告', '这是一条全员广播消息', NULL, 0, NULL, 1763611060676, NULL);
INSERT INTO `user_notification` VALUES (145, 9, 'system_broadcast', '系统公告', '这是一条全员广播消息', NULL, 0, NULL, 1763611060682, NULL);
INSERT INTO `user_notification` VALUES (146, 12, 'system_broadcast', '系统公告', '这是一条全员广播消息', NULL, 0, NULL, 1763611060691, NULL);
INSERT INTO `user_notification` VALUES (147, 3, 'admin_notification', '管理员消息', '21', NULL, 0, NULL, 1763611565460, NULL);
INSERT INTO `user_notification` VALUES (148, 3, 'admin_notification', '系统通知', '这是一条来自管理员的系统通知', NULL, 0, NULL, 1763612083260, NULL);
INSERT INTO `user_notification` VALUES (149, 3, 'admin_notification', '管理员消息', '322', NULL, 0, NULL, 1763612096259, NULL);
INSERT INTO `user_notification` VALUES (150, 3, 'admin_notification', '系统通知', '这是一条来自管理员的系统通知', NULL, 0, NULL, 1763612100475, NULL);
INSERT INTO `user_notification` VALUES (151, 3, 'admin_notification', '系统通知', '这是一条来自管理员的系统通知', NULL, 0, NULL, 1763612957890, NULL);
INSERT INTO `user_notification` VALUES (152, 3, 'admin_notification', '管理员消息', '2312', NULL, 0, NULL, 1763612963586, NULL);
INSERT INTO `user_notification` VALUES (153, 3, 'admin_notification', '系统通知', '这是一条来自管理员的系统通知', NULL, 0, NULL, 1763613290180, NULL);
INSERT INTO `user_notification` VALUES (154, 3, 'admin_notification', '管理员消息', '123', NULL, 0, NULL, 1763613299084, NULL);
INSERT INTO `user_notification` VALUES (155, 3, 'admin_notification', '系统通知', '这是一条来自管理员的系统通知', NULL, 0, NULL, 1763613523238, NULL);
INSERT INTO `user_notification` VALUES (156, 3, 'admin_notification', '系统通知', '这是一条来自管理员的系统通知', NULL, 0, NULL, 1763613604807, NULL);
INSERT INTO `user_notification` VALUES (157, 3, 'admin_notification', '系统通知', '这是一条来自管理员的系统通知', NULL, 0, NULL, 1763613617582, NULL);
INSERT INTO `user_notification` VALUES (158, 3, 'admin_notification', '系统通知', '这是一条来自管理员的系统通知', NULL, 0, NULL, 1763613934849, NULL);
INSERT INTO `user_notification` VALUES (159, 3, 'admin_notification', '系统通知', '这是一条来自管理员的系统通知', NULL, 0, NULL, 1763613945543, NULL);
INSERT INTO `user_notification` VALUES (160, 3, 'admin_notification', '系统通知', '这是一条来自管理员的系统通知', NULL, 0, NULL, 1763614103878, NULL);
INSERT INTO `user_notification` VALUES (161, 3, 'admin_notification', '系统通知', '这是一条来自管理员的系统通知', NULL, 0, NULL, 1763614114832, NULL);
INSERT INTO `user_notification` VALUES (162, 3, 'admin_notification', '系统通知', '这是一条来自管理员的系统通知', NULL, 0, NULL, 1763614243218, NULL);
INSERT INTO `user_notification` VALUES (163, 3, 'admin_notification', '系统通知', '这是一条来自管理员的系统通知', NULL, 0, NULL, 1763614317239, NULL);
INSERT INTO `user_notification` VALUES (164, 3, 'admin_notification', '系统通知', '这是一条来自管理员的系统通知', NULL, 0, NULL, 1763614378771, NULL);
INSERT INTO `user_notification` VALUES (165, 2, 'system_broadcast', '系统公告', '这是一条全员广播消息', NULL, 0, NULL, 1763614624667, NULL);
INSERT INTO `user_notification` VALUES (166, 3, 'system_broadcast', '系统公告', '这是一条全员广播消息', NULL, 0, NULL, 1763614624756, NULL);
INSERT INTO `user_notification` VALUES (167, 6, 'system_broadcast', '系统公告', '这是一条全员广播消息', NULL, 0, NULL, 1763614624777, NULL);
INSERT INTO `user_notification` VALUES (168, 7, 'system_broadcast', '系统公告', '这是一条全员广播消息', NULL, 0, NULL, 1763614624799, NULL);
INSERT INTO `user_notification` VALUES (169, 8, 'system_broadcast', '系统公告', '这是一条全员广播消息', NULL, 0, NULL, 1763614624817, NULL);
INSERT INTO `user_notification` VALUES (170, 9, 'system_broadcast', '系统公告', '这是一条全员广播消息', NULL, 0, NULL, 1763614624834, NULL);
INSERT INTO `user_notification` VALUES (171, 12, 'system_broadcast', '系统公告', '这是一条全员广播消息', NULL, 0, NULL, 1763614624856, NULL);
INSERT INTO `user_notification` VALUES (172, 3, 'admin_notification', '系统通知', '这是一条来自管理员的系统通知', NULL, 0, NULL, 1763614631805, NULL);
INSERT INTO `user_notification` VALUES (173, 3, 'admin_notification', '管理员消息', '2331', NULL, 0, NULL, 1763614638121, NULL);
INSERT INTO `user_notification` VALUES (174, 2, 'system_broadcast', '系统公告', '这是一条全员广播消息', NULL, 0, NULL, 1765265207888, NULL);
INSERT INTO `user_notification` VALUES (175, 3, 'system_broadcast', '系统公告', '这是一条全员广播消息', NULL, 0, NULL, 1765265207917, NULL);
INSERT INTO `user_notification` VALUES (176, 6, 'system_broadcast', '系统公告', '这是一条全员广播消息', NULL, 0, NULL, 1765265207922, NULL);
INSERT INTO `user_notification` VALUES (177, 7, 'system_broadcast', '系统公告', '这是一条全员广播消息', NULL, 0, NULL, 1765265207930, NULL);
INSERT INTO `user_notification` VALUES (178, 8, 'system_broadcast', '系统公告', '这是一条全员广播消息', NULL, 0, NULL, 1765265207936, NULL);
INSERT INTO `user_notification` VALUES (179, 9, 'system_broadcast', '系统公告', '这是一条全员广播消息', NULL, 0, NULL, 1765265207942, NULL);
INSERT INTO `user_notification` VALUES (180, 12, 'system_broadcast', '系统公告', '这是一条全员广播消息', NULL, 0, NULL, 1765265207950, NULL);
INSERT INTO `user_notification` VALUES (181, 2, 'admin_notification', '管理员消息', '899', NULL, 0, NULL, 1765265495720, NULL);
INSERT INTO `user_notification` VALUES (182, 2, 'system_broadcast', '系统公告', '这是一条全员广播消息', NULL, 0, NULL, 1765267043949, NULL);
INSERT INTO `user_notification` VALUES (183, 3, 'system_broadcast', '系统公告', '这是一条全员广播消息', NULL, 0, NULL, 1765267043989, NULL);
INSERT INTO `user_notification` VALUES (184, 6, 'system_broadcast', '系统公告', '这是一条全员广播消息', NULL, 0, NULL, 1765267044013, NULL);
INSERT INTO `user_notification` VALUES (185, 7, 'system_broadcast', '系统公告', '这是一条全员广播消息', NULL, 0, NULL, 1765267044034, NULL);
INSERT INTO `user_notification` VALUES (186, 8, 'system_broadcast', '系统公告', '这是一条全员广播消息', NULL, 0, NULL, 1765267044056, NULL);
INSERT INTO `user_notification` VALUES (187, 9, 'system_broadcast', '系统公告', '这是一条全员广播消息', NULL, 0, NULL, 1765267044079, NULL);
INSERT INTO `user_notification` VALUES (188, 12, 'system_broadcast', '系统公告', '这是一条全员广播消息', NULL, 0, NULL, 1765267044111, NULL);
INSERT INTO `user_notification` VALUES (189, 2, 'system_broadcast', '系统公告', '这是一条全员广播消息', NULL, 0, NULL, 1765268048160, NULL);
INSERT INTO `user_notification` VALUES (190, 3, 'system_broadcast', '系统公告', '这是一条全员广播消息', NULL, 0, NULL, 1765268048196, NULL);
INSERT INTO `user_notification` VALUES (191, 6, 'system_broadcast', '系统公告', '这是一条全员广播消息', NULL, 0, NULL, 1765268048203, NULL);
INSERT INTO `user_notification` VALUES (192, 7, 'system_broadcast', '系统公告', '这是一条全员广播消息', NULL, 0, NULL, 1765268048210, NULL);
INSERT INTO `user_notification` VALUES (193, 8, 'system_broadcast', '系统公告', '这是一条全员广播消息', NULL, 0, NULL, 1765268048216, NULL);
INSERT INTO `user_notification` VALUES (194, 9, 'system_broadcast', '系统公告', '这是一条全员广播消息', NULL, 0, NULL, 1765268048224, NULL);
INSERT INTO `user_notification` VALUES (195, 12, 'system_broadcast', '系统公告', '这是一条全员广播消息', NULL, 0, NULL, 1765268048229, NULL);
INSERT INTO `user_notification` VALUES (196, 3, 'check_in', '签到成功', '您已成功签到活动 \"美食文化节\"', 14, 0, NULL, 1765268148541, NULL);
INSERT INTO `user_notification` VALUES (197, 3, 'check_in', '签到成功', '您已成功签到活动 \"美食文化节\"', 14, 0, NULL, 1765270039459, NULL);

SET FOREIGN_KEY_CHECKS = 1;
