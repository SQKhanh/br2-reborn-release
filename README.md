# Bloody Roar 2 Reborn (Releases)

> 🌐 **Ngôn ngữ:** **Tiếng Việt** | [English](README.en.md)

Bản phát hành chính thức của **Bloody Roar 2 Reborn** — client PC native (đồ họa HD + PGXP, không cần giả lập ePSXe), tái hiện hành vi 1:1 theo bản EU (`SLES_017.22`) mà cộng đồng đang chơi.

> **Lưu ý bản quyền (BYO-Disc):** Kho phát hành này **chỉ chứa tệp thực thi client (`br2_app.exe`)** — **không** đính kèm file đĩa game (`BR2RIP.bin`), ảnh BIOS hay tài sản có bản quyền. Người chơi tự cung cấp tệp đĩa `BR2RIP.bin` (bản EU `SLES_017.22`) hợp lệ của mình.

---

## 🎮 Tính Năng Hiện Có (`v0.3.0-lan`)

- **Launcher mới tích hợp gọn trong 1 file `br2_app.exe`:** Mở thẳng Launcher để tự kiểm tra đĩa `BR2RIP.bin`, xem Hướng dẫn chơi, mở Cài đặt (`F1`) và chọn nhanh chế độ Offline hoặc Đấu LAN ngay trước khi vào trận.
- **Chế độ Đấu LAN 2P nội bộ + Khán giả trực tiếp:**
  - Tạo phòng, tự động quét phòng trong mạng LAN hoặc kết nối trực tiếp bằng IP (tùy chỉnh cổng mạng, mặc định `47220`).
  - Xác nhận sẵn sàng cả 2 đấu thủ, đổi bên `P1 ↔ P2`, đổi ghế Đấu thủ ↔ Khán giả và cho phép Chủ phòng ngồi làm Khán giả tổ chức kèo cho 2 người khác đánh.
  - Hỗ trợ Khán giả vào xem từ đầu trận lẫn vào xem giữa trận.
- **Mạng Rollback tối ưu mượt qua WiFi & mạng yếu:**
  - Giữ nhịp 60 FPS ổn định, mượt hình/tiếng kể cả khi WiFi dao động hoặc rớt gói; giảm mạnh băng thông truyền tải.
  - Hỗ trợ thiết lập Rollback 2 chế độ **Tự động** / **Chỉnh tay** kèm nút giải thích (`?`), cùng thanh thông số mạng phím **`Delete`** (Ping, Jitter, Loss, Rollback, Băng thông `KB/s`).
- **Trọn bộ chế độ Offline 1:1:** Đầy đủ `ARCADE` (gồm cả Stage 9 / Red Time), `VS`, `STORY`, `SURVIVAL`, `TIME ATTACK`, `WATCH` và `CUSTOM → PRACTICE` (hỗ trợ COM Practice).
- **Tối ưu cho máy cấu hình thấp & Cửa sổ `F1` 2 tab (`RENDER` + `CONTROLS`):** Chỉnh đồ họa áp dụng sống với 3 preset (`LOW-END (POTATO)`, `BALANCED (DEFAULT)`, `HIGH (HD 2X)`) lưu tại `br2_settings.ini`, gán lại 14 nút lưu tại `br2_keymap.ini`, phím `9` tua nhanh `500 FPS`, `Alt + Enter` toàn màn hình và sửa lỗi lệch chuột trên laptop DPI `125%–200%`.
- **Không cần file Save (`.mcr`):** Mở sẵn toàn bộ 11 võ sĩ, âm lượng mặc định và bảng nút chiến đấu cho cả P1 & P2 (vẫn hỗ trợ `.mcr` tùy chọn đặt cạnh `.exe` hoặc trong `Save/`).

---

## 🚀 Hướng Dẫn Cài Đặt & Chơi

1. Vào mục **[Releases](../../releases)** và tải gói **`br2-reborn-v0.3.0-lan-win64.zip`**.
2. Giải nén ra một thư mục bất kỳ (ví dụ `D:\BR2-Reborn\`).
3. Copy tệp đĩa **`BR2RIP.bin`** (bản EU `SLES_017.22`) đặt **ngay cạnh `br2_app.exe`** (hoặc bên trong thư mục `CD\BR2RIP.bin`).
   ```text
   BR2-Reborn/
   ├── br2_app.exe
   └── BR2RIP.bin          (hoặc CD/BR2RIP.bin)
   ```
4. Chạy **`br2_app.exe`** để mở Launcher, chọn chế độ **Offline** hoặc **Đấu LAN** để vào chơi.

---

## ⌨️ Phím Mặc Định

> Nhấn **`F1`** bất kỳ lúc nào để mở cửa sổ **2 tab `RENDER` / `CONTROLS`** (lưu tại `br2_settings.ini` & `br2_keymap.ini`).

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
| **Thanh thông số mạng** | `Delete` | Bật/tắt Ping, Jitter, Loss, Rollback, `KB/s` (LAN) |
| **Tua nhanh (Fast-Forward)** | `9` | Bật/tắt tua nhanh (mặc định `500 FPS`, Offline) |
| **Toàn màn hình** | `Alt + Enter` | Chuyển đổi cửa sổ / Fullscreen |

---

## ⭐ Ủng Hộ & Báo Lỗi

- Nếu bạn thấy dự án thú vị, hãy để lại **1 Star ⭐** cho repo để tiếp thêm động lực cho các bản cập nhật tiếp theo (**Online Internet**, **Gamepad/XInput**)!
- **Hoan nghênh mở Issue báo lỗi:** Nếu gặp crash, lệch hiển thị, lỗi mạng LAN/Rollback, lỗi âm thanh hay hiệu năng trên máy yếu, hãy mở **[Issue](../../issues)** kèm mô tả chi tiết (cấu hình máy, bước tái hiện, ảnh chụp màn hình nếu có).
- **Lưu ý:** Repo này chỉ phát hành binary và tiếp nhận **Issue / góp ý** (đóng nguồn, không nhận Pull Request).
