# Bloody Roar 2 Reborn (Releases)

> 🌐 **Ngôn ngữ:** **Tiếng Việt** | [English](README.en.md)

Bản phát hành chính thức của **Bloody Roar 2 Reborn** — client PC native viết bằng Rust + `wgpu` (đồ họa HD + Native PGXP, không cần giả lập ePSXe), tái hiện hành vi 1:1 theo bản EU (`SLES_017.22`) mà cộng đồng đang chơi.

> **Lưu ý bản quyền (BYO-Disc):** Kho phát hành này **chỉ chứa tệp thực thi client (`br2_app.exe`)** — **không** đính kèm file đĩa game (`BR2RIP.bin`), ảnh BIOS hay tài sản có bản quyền. Người chơi tự cung cấp tệp đĩa `BR2RIP.bin` (bản EU `SLES_017.22`) hợp lệ của mình.

---

## 🎮 Tính Năng Hiện Có (`v0.1.0-practice`)

- **Chế độ `CUSTOM → PRACTICE`:** Vào chọn võ sĩ, chọn sân, tập combo, bấm `O` (`SELECT`) để reset vị trí/trạng thái, bấm `P` (`START`) để mở `PRACTICE MENU` (`RESUME` / `QUIT`).
- **Đồ họa HD Native + PGXP:** Render trực tiếp trên GPU hiện đại (`wgpu`), hình sắc nét, giảm méo/rung polygon của PS1 gốc.
- **Âm thanh 1:1:** Hỗ trợ đầy đủ SFX và nhạc nền (BGM/XA) trực tiếp từ đĩa game.
- **Cửa sổ gán phím riêng (`F1`):** Nhấn `F1` bất kỳ lúc nào để mở cửa sổ cấu hình tay cầm 14 nút, tự động lưu vào tệp `br2_keymap.ini` ngay cạnh `br2_app.exe`.
- **Không cần file Save (`.mcr`):** Mở sẵn toàn bộ 11 võ sĩ và cấu hình âm lượng mặc định (nếu muốn dùng file save cũ vẫn có thể đặt tệp `.mcr` vào cạnh `.exe` hoặc thư mục `Save/`).

---

## 🚀 Hướng Dẫn Cài Đặt & Chơi

1. Vào mục **[Releases](../../releases)** và tải gói **`br2-reborn-v0.1.0-practice-win64.zip`**.
2. Giải nén ra một thư mục bất kỳ (ví dụ `D:\BR2-Reborn\`).
3. Copy tệp đĩa **`BR2RIP.bin`** (bản EU `SLES_017.22`) đặt **ngay cạnh `br2_app.exe`** (hoặc bên trong thư mục `CD\BR2RIP.bin`).
   ```text
   BR2-Reborn/
   ├── br2_app.exe
   └── BR2RIP.bin          (hoặc CD/BR2RIP.bin)
   ```
4. Chạy **`br2_app.exe`** để vào game.
5. Ở Menu chính, chọn **`CUSTOM`** → **`GAME START (PRACTICE)`** để vào phòng tập.

---

## ⌨️ Phím Mặc Định

> Nhấn **`F1`** bất kỳ lúc nào trong game để mở cửa sổ gán lại phím theo ý muốn (lưu tại `br2_keymap.ini`).

| Nút PS1 | Phím mặc định | Chức năng nhanh trong Practice |
| :--- | :--- | :--- |
| **Lên / Xuống / Trái / Phải** | `Num5` / `Num2` / `Num1` / `Num3` | Di chuyển / Chọn menu |
| **△ (Triangle)** | `Y` | Đánh / Nút △ |
| **○ (Circle)** | `U` | Biến thú / Xác nhận |
| **× (Cross)** | `H` | Đá / Hủy |
| **□ (Square)** | `J` | Đấm |
| **R1** | `V` | Đỡ / R1 |
| **L1 / L2 / R2** | `Num4` | L1 / L2 / R2 |
| **START** | `P` | Mở `PRACTICE MENU` (`RESUME` / `QUIT`) |
| **SELECT** | `O` | Reset trạng thái trong `PRACTICE` |
| **Cấu hình phím** | `F1` | Mở cửa sổ gán lại 14 nút |

---

## ⭐ Ủng Hộ & Báo Lỗi

- Nếu bạn thấy dự án thú vị, hãy để lại **1 Star ⭐** cho repo để tiếp thêm động lực cho các chế độ tiếp theo (`ARCADE`, `VS 2P`, `Online Rollback Netcode`)!
- **Hoan nghênh mở Issue báo lỗi:** Đây là bản phát hành sớm tập trung cho chế độ `PRACTICE`. Nếu gặp crash, lệch hiển thị, lỗi âm thanh hay lỗi điều khiển, hãy mở **[Issue](../../issues)** kèm mô tả chi tiết (cấu hình máy, bước tái hiện, ảnh chụp màn hình nếu có).
- **Lưu ý:** Repo này chỉ phát hành binary và tiếp nhận **Issue / góp ý** (đóng nguồn, không nhận Pull Request).
