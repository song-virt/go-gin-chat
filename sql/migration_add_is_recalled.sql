-- 为 messages 表添加 is_recalled 列的迁移脚本
-- 执行此脚本以在现有数据库中添加撤回功能所需的列

SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;

-- 检查并添加 is_recalled 列
ALTER TABLE `messages` 
ADD COLUMN IF NOT EXISTS `is_recalled` tinyint(1) NULL DEFAULT 0 COMMENT '是否已撤回' 
AFTER `image_url`;

SET FOREIGN_KEY_CHECKS = 1;
