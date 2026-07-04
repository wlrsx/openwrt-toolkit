#!/bin/sh

echo "========================="
echo " OpenWrt Architecture Detect"
echo "========================="

ARCH=$(uname -m)
echo "uname -m: $ARCH"

CPU_PART=$(grep -m1 "CPU part" /proc/cpuinfo 2>/dev/null | awk '{print $4}')
echo "CPU part: $CPU_PART"

echo "-------------------------"
echo "Detected Result:"

case "$ARCH" in
  x86_64)
    echo "✔ x86_64 → use x86_64 build"
    ;;

  i386|i686)
    echo "✔ x86 → use x86/i386 build"
    ;;

  aarch64)
    case "$CPU_PART" in
      0xd03)
        echo "✔ ARM64 Cortex-A53 → aarch64_cortex-a53"
        ;;
      0xd07)
        echo "✔ ARM64 Cortex-A57 → aarch64_cortex-a57"
        ;;
      0xd08)
        echo "✔ ARM64 Cortex-A72 → aarch64_cortex-a72"
        ;;
      0xd0a)
        echo "✔ ARM64 Cortex-A75/A76 → aarch64_cortex-a76"
        ;;
      *)
        echo "✔ ARM64 generic → aarch64_generic"
        ;;
    esac
    ;;

  armv7l|armv7*)
    echo "✔ ARM32 (armv7) → arm_cortex-a7/a9/a15"
    ;;

  mips|mips64)
    echo "✔ MIPS → mips/mipsel/mips64 (check /proc/cpuinfo for 24kc/74kc)"
    ;;

  riscv64)
    echo "✔ RISC-V 64 → riscv64_generic"
    ;;

  loongarch64)
    echo "✔ LoongArch64 → loongarch64_generic"
    ;;

  *)
    echo "⚠ Unknown architecture: $ARCH"
    echo "→ fallback: generic build"
    ;;
esac

echo "-------------------------"
echo "Done."
