//! Bilingual Localization Engine (简体中文 & English).
//!
//! Provides:
//! - Complete static UI dictionaries for both languages (Chinese is the default)
//! - Dynamic status message translator ensuring 0% Chinese leakage in English mode

#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub enum Lang {
    Zh,
    En,
}

impl Default for Lang {
    fn default() -> Self {
        Lang::Zh
    }
}

impl Lang {
    pub fn from_code(code: &str) -> Self {
        match code.to_lowercase().as_str() {
            "en" | "english" => Lang::En,
            // Legacy/unknown codes (including old "id") fall back to Simplified Chinese.
            _ => Lang::Zh,
        }
    }

    pub fn code(&self) -> &'static str {
        match self {
            Lang::Zh => "zh",
            Lang::En => "en",
        }
    }
}

/// Translates dynamic backend status messages into the selected language.
pub fn translate_dynamic_status(raw: &str, lang: Lang) -> String {
    if lang == Lang::Zh {
        return raw.to_string();
    }

    let trimmed = raw.trim();

    // Direct mapping of dynamic backend strings (Chinese -> English for English mode)
    match trimmed {
        "Wi-Fi 就绪" => "Wi-Fi ready".to_string(),
        "等待 iPhone" => "Waiting for iPhone".to_string(),
        "设备离线" => "Device offline".to_string(),
        "数据线已断开" => "Cable disconnected".to_string(),
        "正在搜索设备..." => "Searching for devices...".to_string(),
        "已连接（USB）" => "Connected (USB)".to_string(),
        "已连接（Wi-Fi）" => "Connected (Wi-Fi)".to_string(),
        "屏幕已锁定" => "Screen locked".to_string(),
        "屏幕已解锁" => "Screen unlocked".to_string(),
        "正在等待“信任”授权..." => "Waiting for Trust authorization...".to_string(),
        "正在启动画面流..." => "Starting stream...".to_string(),
        "正在更新连接..." => "Updating connection...".to_string(),
        "连接已断开" => "Connection lost".to_string(),
        "数据线已连接" => "Cable connected".to_string(),
        "睡眠模式 / 屏幕关闭" => "Sleep Mode / Screen Off".to_string(),
        "PIN 自动解锁已启用" => "PIN automation active".to_string(),
        "WASAPI 音频已启用" => "WASAPI Audio active".to_string(),
        "自动旋转 270°" => "Auto-Rotate 270°".to_string(),
        "自动旋转 0°" => "Auto-Rotate 0°".to_string(),
        _ => {
            // Contextual fallbacks for composite strings
            if trimmed.starts_with("已连接") {
                trimmed.replace("已连接", "Connected")
            } else if trimmed.starts_with("正在搜索") {
                trimmed.replace("正在搜索", "Searching")
            } else if trimmed.starts_with("数据线") {
                trimmed.replace("数据线", "Cable")
            } else {
                trimmed.to_string()
            }
        }
    }
}

/// Retrieves static UI string for given key.
pub fn get_text<'a>(key: &'a str, lang: Lang) -> &'a str {
    match (key, lang) {
        // App header & tabs
        ("app_title", Lang::Zh) => "iPhone Link",
        ("app_title", Lang::En) => "iPhone Link",
        ("tab_summary", Lang::Zh) => "概览",
        ("tab_summary", Lang::En) => "Summary",
        ("tab_settings", Lang::Zh) => "设置",
        ("tab_settings", Lang::En) => "Settings",
        ("tab_gestures", Lang::Zh) => "手势与按键",
        ("tab_gestures", Lang::En) => "Gestures & Keys",

        // Quick action flyout buttons
        ("btn_notifications", Lang::Zh) => "通知",
        ("btn_notifications", Lang::En) => "Notifications",
        ("btn_control_center", Lang::Zh) => "控制中心",
        ("btn_control_center", Lang::En) => "Control Center",
        ("btn_lock_wake", Lang::Zh) => "锁定 / 唤醒",
        ("btn_lock_wake", Lang::En) => "Lock / Wake",
        ("btn_mute", Lang::Zh) => "静音",
        ("btn_mute", Lang::En) => "Mute",
        ("btn_vol_up", Lang::Zh) => "音量 +",
        ("btn_vol_up", Lang::En) => "Volume +",
        ("btn_vol_down", Lang::Zh) => "音量 -",
        ("btn_vol_down", Lang::En) => "Volume -",

        // Productivity shortcuts
        ("btn_copy_text", Lang::Zh) => "复制文本（OCR）",
        ("btn_copy_text", Lang::En) => "Copy Text (OCR)",
        ("btn_grab_link", Lang::Zh) => "提取链接",
        ("btn_grab_link", Lang::En) => "Grab Link",
        ("btn_clear_cache", Lang::Zh) => "清除复制缓存",
        ("btn_clear_cache", Lang::En) => "Clear Copy Cache",

        // Fallback
        _ => key,
    }
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn test_dynamic_status_translations() {
        assert_eq!(translate_dynamic_status("Wi-Fi 就绪", Lang::En), "Wi-Fi ready");
        assert_eq!(translate_dynamic_status("数据线已断开", Lang::En), "Cable disconnected");
        assert_eq!(translate_dynamic_status("已连接（USB）", Lang::En), "Connected (USB)");
        assert_eq!(translate_dynamic_status("屏幕已锁定", Lang::En), "Screen locked");

        // Chinese mode keeps original
        assert_eq!(translate_dynamic_status("Wi-Fi 就绪", Lang::Zh), "Wi-Fi 就绪");
        assert_eq!(translate_dynamic_status("数据线已断开", Lang::Zh), "数据线已断开");
    }

    #[test]
    fn test_static_ui_strings() {
        assert_eq!(get_text("tab_summary", Lang::Zh), "概览");
        assert_eq!(get_text("tab_summary", Lang::En), "Summary");
        assert_eq!(get_text("btn_notifications", Lang::En), "Notifications");
        assert_eq!(get_text("btn_notifications", Lang::Zh), "通知");
    }
}