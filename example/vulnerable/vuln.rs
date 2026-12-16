use std::process::Command;

pub fn unsafe_shell(arg: &str) -> std::io::Result<std::process::Output> {
    Command::new("sh").arg("-c").arg(arg).output()
}
