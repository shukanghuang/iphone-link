use std::env;
use std::fs;
use std::path::PathBuf;
use std::process::Command;

fn main() {
    println!("cargo:rerun-if-changed=ui/main_window.slint");
    println!("cargo:rerun-if-changed=ui/icons.slint");
    println!("cargo:rerun-if-changed=ui/assets/logo.png");
    slint_build::compile("ui/main_window.slint").expect("Failed to compile ui/main_window.slint");

    // Embed the application icon into the Windows executable resources so that
    // Explorer, shortcuts, taskbar and Alt-Tab all show the iPhone Link logo.
    if env::var("CARGO_CFG_TARGET_OS").unwrap_or_default() == "windows" {
        let manifest_dir = PathBuf::from(env::var("CARGO_MANIFEST_DIR").expect("CARGO_MANIFEST_DIR"));
        let out_dir = PathBuf::from(env::var("OUT_DIR").expect("OUT_DIR"));
        let ico = manifest_dir.join("..").join("..").join("..").join("assets").join("iphone_link.ico");
        println!("cargo:rerun-if-changed={}", ico.display());
        if ico.exists() {
            let ico_rc = ico.to_string_lossy().replace('\\', "/");
            let rc_path = out_dir.join("iphone_link_icon.rc");
            let res_path = out_dir.join("iphone_link_icon.res");
            fs::write(&rc_path, format!("1 ICON \"{}\"\n", ico_rc)).expect("write icon rc");
            let windres = env::var("RC_x86_64_pc_windows_gnu")
                .or_else(|_| env::var("WINDRES_x86_64_pc_windows_gnu"))
                .unwrap_or_else(|_| "x86_64-w64-mingw32-windres".to_string());
            let status = Command::new(&windres)
                .args(["--input-format=rc", "--output-format=coff", "-i"])
                .arg(&rc_path)
                .arg("-o")
                .arg(&res_path)
                .status()
                .expect("failed to execute windres");
            assert!(status.success(), "windres failed with status {}", status);
            println!("cargo:rustc-link-arg={}", res_path.display());
        }
    }
}
