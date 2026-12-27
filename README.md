# Bloody Roar 2 Reborn (Releases)

> 🌐 **Ngôn ngữ:** **Tiếng Việt** | [English](README.en.md)

Bản phát hành chính thức của **Bloody Roar 2 Reborn** — client PC native viết bằng Rust + `wgpu` (đồ họa HD + Native PGXP, không cần giả lập ePSXe), tái hiện hành vi 1:1 theo bản EU (`SLES_017.22`) mà cộng đồng đang chơi.

> **Lưu ý bản quyền (BYO-Disc):** Kho phát hành này **chỉ chứa tệp thực thi client (`br2_app.exe`)** — **không** đính kèm file đĩa game (`BR2RIP.bin`), ảnh BIOS hay tài sản có bản quyền. Người chơi tự cung cấp tệp đĩa `BR2RIP.bin` (bản EU `SLES_017.22`) hợp lệ của mình.

---

## 🎮 Tính Năng Hiện Có (`v0.2.1-offline`)

- **Trọn bộ chế độ Offline 1:1:** Đầy đủ `ARCADE` (gồm cả Stage 9 / Red Time), `VS`, `STORY`, `SURVIVAL`, `TIME ATTACK`, `WATCH` và `CUSTOM → PRACTICE` (hỗ trợ đầy đủ COM Practice & tùy chỉnh).
- **Tối ưu cực mạnh cho máy cấu hình thấp:** Hỗ trợ cấu hình đồ họa trực tiếp với 3 mức cài sẵn (`LOW-END (POTATO)`, `BALANCED (DEFAULT)`, `HIGH (HD 2X)`) cùng 9 tùy chọn (`MSAA OFF/4X`, `Scale 1X/Native/2X`, `PGXP`, `Filter`, `VSync`, `Aspect 4:3/Stretch`, `Alt+Enter` toàn màn hình).
- **Cửa sổ `F1` nâng cấp 2 tab (`RENDER` + `CONTROLS`):** Nhấn `F1` bất kỳ lúc nào để chỉnh đồ họa áp dụng sống tức thì (lưu `br2_settings.ini`) và gán lại 14 nút tay cầm PS1 (lưu `br2_keymap.ini`) ngay cạnh `br2_app.exe`.
- **Phím `9` tua nhanh chuẩn cảm giác ePSXe:** Mặc định giới hạn `500 FPS` (tùy chỉnh `300 / 500 / 800 / Unlimited` trong `F1 → RENDER`), vẫn giữ âm thanh và trạng thái chính xác khi tua.
- **Đồ họa HD Native + PGXP & Âm thanh 1:1:** Render trực tiếp trên GPU hiện đại (`wgpu`), hỗ trợ đầy đủ SFX và nhạc nền (BGM/XA) từ đĩa game.
- **Không cần file Save (`.mcr`):** Mở sẵn toàn bộ 11 võ sĩ và cấu hình âm lượng mặc định (vẫn hỗ trợ file `.mcr` tùy chọn đặt cạnh `.exe` hoặc trong `Save/`).

---

## 🚀 Hướng Dẫn Cài Đặt & Chơi

1. Vào mục **[Releases](../../releases)** và tải gói **`br2-reborn-v0.2.1-offline-win64.zip`**.
2. Giải nén ra một thư mục bất kỳ (ví dụ `D:\BR2-Reborn\`).
3. Copy tệp đĩa **`BR2RIP.bin`** (bản EU `SLES_017.22`) đặt **ngay cạnh `br2_app.exe`** (hoặc bên trong thư mục `CD\BR2RIP.bin`).
   ```text
   BR2-Reborn/
   ├── br2_app.exe
   └── BR2RIP.bin          (hoặc CD/BR2RIP.bin)
   ```
4. Chạy **`br2_app.exe`** để vào game và chơi toàn bộ các chế độ Offline.

---

## ⌨️ Phím Mặc Định

> Nhấn **`F1`** bất kỳ lúc nào trong game để mở cửa sổ **2 tab `RENDER` / `CONTROLS`** (lưu tại `br2_settings.ini` & `br2_keymap.ini`).

| Nút / Phím tắt | Phím mặc định | Chức năng |
| :--- | :--- | :--- |
| **Lên / Xuống / Trái / Phải** | `Num5` / `Num2` / `Num1` / `Num3` | Di chuyển / Chọn menu |
| **△ (Triangle)** | `Y` | Đánh / Nút △ |
| **○ (Circle)** | `U` | Biến thú / Xác nhận |
| **× (Cross)** | `H` | Đá / Hủy |
| **□ (Square)** | `J` | Đấm |
| **R1** | `V` | Đỡ / R1 |
| **L1 / L2 / R2** | `Num4` | L1 / L2 / R2 |
| **START** | `P` | Tạm dừng / Mở `PRACTICE MENU` |
| **SELECT** | `O` | Reset trạng thái trong `PRACTICE` |
| **Cấu hình đồ họa & phím** | `F1` | Mở cửa sổ 2 tab `RENDER` + `CONTROLS` |
| **Tua nhanh (Fast-Forward)** | `9` | Bật/tắt tua nhanh (mặc định `500 FPS`) |
| **Toàn màn hình** | `Alt + Enter` | Chuyển đổi cửa sổ / Fullscreen |

---

## ⭐ Ủng Hộ & Báo Lỗi

- Nếu bạn thấy dự án thú vị, hãy để lại **1 Star ⭐** cho repo để tiếp thêm động lực cho các bản cập nhật tiếp theo (**Online Rollback Netcode**, **Gamepad/XInput**)!
- **Hoan nghênh mở Issue báo lỗi:** Nếu gặp crash, lệch hiển thị, lỗi âm thanh, lỗi điều khiển hoặc hiệu năng trên máy yếu, hãy mở **[Issue](../../issues)** kèm mô tả chi tiết (cấu hình máy, bước tái hiện, ảnh chụp màn hình nếu có).
- **Lưu ý:** Repo này chỉ phát hành binary và tiếp nhận **Issue / góp ý** (đóng nguồn, không nhận Pull Request).
