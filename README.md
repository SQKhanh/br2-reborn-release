# Bloody Roar 2 Reborn (Releases)

> 🌐 **Ngôn ngữ:** **Tiếng Việt** | [English](README.en.md)

Bản phát hành chính thức của **Bloody Roar 2 Reborn** — client PC native (đồ họa HD sắc nét, không cần giả lập ePSXe), tái hiện hành vi 1:1 theo bản EU mà cộng đồng đang chơi.

> **Lưu ý bản quyền (BYO-Disc):** Kho phát hành này **chỉ chứa tệp thực thi client (`br2_app.exe`)** — **không** đính kèm file đĩa game, ảnh BIOS hay tài sản có bản quyền. Người chơi tự cung cấp tệp đĩa game (bản EU) hợp lệ của mình.

> 📱 **Bản Android ARM64 Cross-Play (Đấu chéo PC ↔ Mobile):** [Tải tại `SQKhanh/br2-reborn-release-android`](https://github.com/SQKhanh/br2-reborn-release-android)

---

## 🎮 Tính Năng Hiện Có (`v0.8.2`)

- **Vá kẹt di chuyển PC khi Alt+Tab/F1, Tự lưu Replay cho Khán giả & Bỏ cảnh báo Replay thừa (`v0.8.2`):**
  - **Vá lỗi kẹt di chuyển sang trái trên PC khi quay lại cửa sổ trận đấu 3D:** khắc phục triệt để tình trạng nhân vật tự đi sang trái sau khi Alt+Tab, bấm ra ngoài cửa sổ hoặc đóng/mở menu Cài đặt `F1`.
  - **Tự động lưu Replay `.br2rep` cho Khán giả (PC & Android, Online & LAN):** tự lưu trọn vẹn từ đầu trận hoặc từ thời điểm vào xem giữa trận, nối liền mạch khi được đổi ghế lên thi đấu; có công tắc `Tự lưu Replay khi xem trận` trong Cài đặt (`Hệ thống`).
  - **Bỏ cảnh báo lệch phiên bản Replay thừa:** không còn hiện cảnh báo vàng với các tệp Replay cùng lõi tương thích (`v0.7.5` – `v0.8.2`), vẫn giữ cảnh báo khi gặp tệp thực sự không tương thích.

- **Nâng cấp `NET v18 · ONLINE v9` — Đại tu Đổi ghế nóng 2 pha, 3 Chế độ kết nối phòng, Tải đĩa 1-chạm & HUD `PERF` (`v0.8.1`):**
  - **Đại tu Đổi ghế nóng (Hot-Swap) & Chống Desync:** cơ chế đổi ghế nóng 2 pha đồng bộ giữa PC và Android (tự đồng bộ cấu hình nút và bảo toàn Replay), sửa triệt để các nguyên nhân lệch trạng thái khi đổi ghế giữa chừng hoặc chơi Cross-Play PC ↔ Mobile; sửa lỗi cắt hiển thị ping (`SRV ...ms`) trên màn hình PC cỡ nhỏ / 125% DPI.
  - **Kết nối Online, LAN & Tải đĩa 1-chạm:** điền sẵn liên kết tải đĩa 1-chạm mặc định; 3 chế độ kết nối phòng Online (`Tự động`, `Chỉ P2P`, `Buộc Relay`) đổi nóng ngay trong trận; sao chép đa địa chỉ phòng LAN (Mã mời / WAN / LAN, mặc định che mờ IP); hiện biểu tượng nền tảng (`PC`/`Mobile`) & loại mạng (`LAN`/`Wi-Fi`/`4G`), thẻ tên 2 đấu thủ căn chuẩn thanh máu kèm huy hiệu chuỗi thắng `★ NW`, và tùy chọn **`PERF (CPU | GPU ms)`** trên thanh HUD.

- **Đấu chéo PC ↔ Android (Cross-Play 60 FPS), Vá kẹt GPU Laptop, Emoji Màu & Giảm 91.8% RAM (`v0.8.0`):**
  - **Đấu chéo PC ↔ Android (Cross-Play chuẩn xác từng khung hình 60 FPS):** đồng bộ 100% với người chơi trên điện thoại Android ARM64 qua cùng máy chủ Online & LAN IPv6.
  - **Khắc phục triệt để lỗi kẹt GPU phần mềm (`safe_gpu=true` / WARP) gây lag trên laptop đồ họa tích hợp (như Intel i3-8145U):** nâng ngưỡng watchdog khởi tạo GPU lên `20 giây`, tự động dọn cờ cũ của bản `v0.7.15`, thêm nút gạt thủ công chế độ tương thích WARP trong `F1` và nút 1-Click **"Khôi phục GPU phần cứng"** ngay trên banner cảnh báo.
  - **Emoji màu thật (`Segoe UI Emoji`) & Gõ Tiếng Việt IME:** hiển thị Emoji màu trực tiếp trong khung chat sảnh/phòng, thẻ tên và toast trong trận.
  - **Tối ưu RAM (`-91.8%` RAM rollback ring ~12 MB HD):** mượt hơn cho máy cấu hình thấp; thêm tùy chọn **Vị trí Toast Chat 4 góc** (`Dưới giữa`, `Trên giữa`, `Góc trái`, `Góc phải`) trong `F1` và nút tải đĩa game qua URL trực tiếp (Google Drive / HTTP).

- **Vá nóng Văng trận khi Minimize (`-1073740791`) & Văng Xuất MP4 chuyển khung hình (`v0.7.15-online`):**
  - **Vá triệt để lỗi tự văng giữa trận Online/LAN/Khán giả (`-1073740791`) khi thu nhỏ cửa sổ (Minimize) hoặc kéo hẹp màn hình:** sửa lỗi bố cục thẻ tên ở cỡ siêu nhỏ và tự tạm dừng vẽ đồ họa khi cửa sổ thu nhỏ mà vẫn giữ kết nối mạng chạy nền ổn định, không rớt trận.
  - **Vá triệt để lỗi tự văng khi xuất video MP4 ở các đoạn chuyển khung hình Replay (`512×478` / `512×480`):** khóa an toàn biên bộ đệm khung hình mềm trước khi co giãn xuất video; cải thiện thông báo chẩn đoán VI/EN khi tiến trình dừng đột ngột (`0xC0000409`).

- **Vá văng `-1073741571` khi Xuất MP4/Replay, Bật/Tắt Màn VS trong Replay & Cứng hóa Tải FFmpeg (`v0.7.14-online`):**
  - **Sửa triệt để lỗi tự văng tràn ngăn xếp (`-1073741571`) khi xuất video MP4 & xem Replay:** tối ưu bộ nhớ ngăn xếp và chia sẻ trực tiếp thiết bị đồ họa GPU sang luồng xuất video, giảm mạnh RAM tiêu thụ.
  - **Bật/tắt Màn chờ VS & giọng đọc tên trong Replay và Xuất MP4 (mặc định BẬT):** bấm nút **`VS`** (hoặc phím **`V`**) trên thanh Replay để xem lại đầy đủ màn VS + giọng đọc tên PS1 gốc; hộp thoại Xuất MP4 thêm tùy chọn **`Kèm Màn VS & đọc tên`**.
  - **Cứng hóa bộ tải FFmpeg 1-Click:** hỗ trợ tự nối tiếp tải dở (`resume`), tự chuyển sang GitHub CDN dự phòng (khắc phục dứt điểm `DownloadFailed 28`), thông báo lỗi rõ ràng VI/EN và thêm nút **`Mở thư mục tools\`**.

- **Tổng đại tu UI/UX Responsive, Cài đặt `F1` 4 Tab, Bỏ qua màn chờ VS (`NET v17`) & Song ngữ VI/EN 100% (`v0.7.13-online`):**
  - **UI/UX Responsive & HUD tinh gọn:** mở rộng Launcher mặc định `1120×700` (tự hạ khung Chat khi cửa sổ hẹp, hết chồng chữ ở `100%–140%`); bố trí lại Phòng chờ với nút **`Rời phòng`** viền đỏ ở thanh đáy trái; nhãn Ping tường minh (**`SRV XXms`**, **`~Relay XXms`**, **`LAN XXms`**) thang màu 4 bậc; thanh HUD trên cùng dịu mắt `55%` mặc định (rê chuột sáng `100%`, chỉnh được `35%–100%` trong `F1`).
  - **Cài đặt `F1` 4 Tab & Bỏ qua màn chờ VS / đọc tên (mặc định BẬT):** tách 4 tab rõ ràng (`Đồ họa & Âm thanh`, `Hệ thống & Tiện ích`, `Điều khiển`, `Phím tắt`); tùy chọn **Bỏ qua màn chờ VS / đọc tên tướng** vào thẳng sàn đấu (`0` khung chờ), đồng bộ cả phòng Online/LAN/Khán giả/Replay qua `NET v17` (tương thích ngược toàn bộ Replay cũ).
  - **Sửa lỗi font UTF-8 / Mojibake & Song ngữ VI/EN 100%:** tự động khôi phục tệp `.ini` cũ bị lỗi font tiếng Việt và phủ dịch 100% thông báo Server Online, phòng LAN, hộp thoại và nút bấm UI (`1,426` khóa song ngữ).

- **Nâng cấp giao thức `NET v16` — Mượt kèo Ping cao `300–400ms`, P2P xuyên NAT & Ưu tiên 2 đấu thủ (`v0.7.12-online`):**
  - **Tối ưu mượt hình ảnh kèo ping cao / xuyên quốc gia (`300–400ms`):** tự động mở rộng lên `7F` (`>= 330ms`) và `8F` (`>= 360ms`) cùng bộ đệm hồi phục rollback lên `18` khung, giảm rõ rệt giật hình và nhảy vị trí khi đánh đường dài mà vẫn giữ nguyên `100%` độ nhạy cho kèo mạng gần (`< 300ms`).
  - **Nâng cấp kết nối trực tiếp P2P xuyên NAT:** mở rộng dải dò cổng NAT lên 16 cổng, tự mở lại nhịp bắt tay khi đối thủ vào trận trễ và tăng độ bền khi mất gói — tăng mạnh tỉ lệ nối thẳng P2P trong khi vẫn bảo toàn cơ chế chống đứng hình NAT 1 chiều.
  - **Ưu tiên tuyệt đối 2 đấu thủ & `Độ trễ phím tối thiểu` (`Minimum Input Delay`) trong `F1`:** thu nhỏ mạnh nhịp xả dữ liệu tải cảnh khán giả ở đường truyền xa/yếu để không gây nhảy ping cho 2 đấu thủ; giữ mức độ trễ quen tay khi mạng mượt và tự nâng theo phòng khi gặp kèo ping cao.

- **Vá nóng Màn hình đen HD (GPU) trên card AMD Polaris DX12 (`v0.7.11-online`):**
  - Khắc phục tận gốc lỗi màn hình đen ở chế độ `HD (GPU)` trên một số dòng card AMD Polaris (`RX 580 2048SP`) chạy DirectX 12: tách bộ nhớ tham số khung hình sang Root CBV độc lập, bỏ `centroid` ở chế độ `1×`, và bổ sung cơ chế tự kiểm tra khung hình thật lúc khởi động để tự động chuyển sang `Vulkan` (hoặc hạ mức an toàn) mà không ảnh hưởng máy AMD Ryzen 5 5500U.

- **Vá nóng Vị trí thẻ tên đấu thủ & Đa ngôn ngữ 4 nút Chat nhanh (`v0.7.10-online`):**
  - **Sửa vị trí thẻ tên 2 đấu thủ trong trận:** kéo thẻ tên P1/P2 lên gọn đúng khe phía trên 2 thanh máu (tự căn tỉ lệ theo `800×600` đến `1080p` / `Wide FOV`), không che thanh máu, không chạm thanh HUD và không đè `CHAMPION X WINS`.
  - **Sửa đa ngôn ngữ (i18n) cho 4 nút Chat nhanh trong Phòng Online:** gửi đúng nội dung theo ngôn ngữ đang chọn (Tiếng Anh / gói ngôn ngữ cộng đồng) thay vì gửi cứng Tiếng Việt.

- **Chat Phòng nhanh trong trận, Thẻ tên 2 đấu thủ, HUD cố định & Tab `Phím tắt hệ thống` (`v0.7.9-online`):**
  - **Sửa bộ đếm `RB` (Rollback) & HUD cố định không co giật:** chỉ số `RB` hiển thị theo cửa sổ trượt `2 giây gần nhất / đỉnh 10 giây` (tự hạ về `0/0` khi mạng ổn định); khóa cố định bề rộng từng ô HUD; rê chuột lên từng ô HUD để xem chú thích tức thì (VI/EN); thêm Tab `04 · HUD & Mạng` trong Hướng dẫn.
  - **Thẻ tên 2 đấu thủ rõ nét & Chat Phòng nhanh ngay trong trận:** hiện thẻ tên P1 (đỏ) / P2 (xanh) phía trên thanh máu (Online, LAN, Khán giả, Replay; tự cập nhật khi đổi ghế nóng; bật/tắt trong `F1`); nhấn **`Enter`** để mở ô Chat Phòng trực tiếp sát đáy kèm 4 tin gần nhất (hỗ trợ EVKey/Unikey & IME, tự khóa phím đánh khi gõ, phóng to Chat Toast).
  - **Tab 3 `Phím tắt hệ thống` trong `F1`:** tùy chỉnh tự do `F1`, `F2`, `F3`, Chat nhanh (`Enter`), Bật/tắt HUD (`Delete`), Toàn màn hình (`F11`), Tạm dừng (`0`), Tua nhanh (`9`); hỗ trợ chuột giữa/`×` xóa về `NONE` và chặn trùng cứng phím đánh P1/P2.

- **Chống đứng hình NAT 1 chiều, Tùy chọn `Buộc Relay` cấp phòng & Ổn định Khán giả (`v0.7.8-online` · `ONLINE v8`):**
  - **Sửa triệt để lỗi mạng đứng hình / `rollback lạ` / Khán giả tụt `FPS 0.0` khi gặp NAT/tường lửa 1 chiều:** chỉ chuyển sang P2P khi xác thực thông suốt 2 chiều thật, tự chuyển về Relay nhanh trước ngưỡng dừng trận và giới hạn thử lại để trận đấu luôn mượt.
  - **Tùy chọn `Buộc Relay` cấp phòng cho Chủ phòng (Phòng chờ Online & Cài đặt nóng `F3`):** buộc toàn bộ phòng chạy qua Server Relay ổn định (áp dụng cả khi Chủ phòng ngồi xem hoặc đổi ghế nóng `Hot-Swap`), **có hiệu lực ngay lập tức giữa trận đang đánh** mà không cần tắt trận.
  - **Cải thiện hiển thị Khán giả & độ bền luồng phát:** chuyển `SYNC OK` → `WAIT` sau `0.8s` và hiện thông báo chờ tín hiệu sau `1.5s` nếu 2 đấu thủ tạm khựng mạng (tự biến mất khi trận chạy tiếp).

- **Mã hóa GPU cho Xuất Highlight `.mp4` & Vá kẹt cỡ cửa sổ Launcher (`v0.7.7-online`):**
  - **Xuất Highlight `.mp4` bằng GPU (`Tự động | NVENC | AMD VCE | Intel QSV | CPU x264`):** tự kiểm tra phần cứng thực tế và ưu tiên GPU giúp xuất 60 FPS siêu nhanh, không quá tải CPU (tự dự phòng mượt nếu GPU đang bận như khi bật OBS), kết hợp nhảy thẳng mốc trạng thái gần nhất và đẩy khung hình song song sang FFmpeg.
  - **Vá triệt để lỗi cửa sổ Launcher bị thu nhỏ dưới `800×600`:** khắc phục hoàn toàn tình trạng sau khi mở/ẩn cửa sổ Phòng & Chat (`F3`) trong trận rồi đóng game thì Launcher bị kẹt cỡ hẹp `460×660` hoặc sai tỉ lệ hiển thị ở mọi chế độ.

- **Bản vá nóng Kiểm tra đĩa Online/LAN & Tự đồng bộ phiên Online (`v0.7.6-online`):**
  - Khắc phục triệt để lỗi kiểm tra đĩa khi vào Online & LAN (phát sinh ở `v0.7.5`), nơi góc dưới trái đã hiện xanh nhận đĩa và chơi Offline bình thường nhưng vẫn bị chặn Chat sảnh, Tạo phòng hoặc Vào phòng.
  - Tự động đồng bộ lại phiên kết nối Online ngay khi quét đĩa xong hoặc sau khi bấm quét lại (`↻`) — chat và tạo/vào phòng tức thì không cần đổi server thủ công.

- **Nâng cấp lớn `NET v15 · ONLINE v7 · Replay v2` (`v0.7.5-online`):**
  - **Đổi ghế nóng siêu tốc (`Zero-Snapshot Fast Hot-Swap`) & Input Delay cá nhân:** thay người đánh tiếp sức tức thì gần như 0 độ trễ (tự dự phòng đồng bộ nền khi tụt xa); tùy chỉnh **Input Delay cá nhân (`Theo phòng | 0f..8f`)** sống ngay giữa trận trong `F1` mà không ép đối thủ.
  - **Cài đặt `F1` & Companion `F3` toàn diện:** thanh trượt âm lượng `0–100%` + Mute + tự tắt tiếng khi mất focus; cấu hình **`CONTROLLER CONFIG` (Đòn trong game)** tự đồng bộ 2 chiều theo từng đấu thủ xuyên suốt ghế P2 và đổi ghế nóng; Chủ phòng chỉnh nóng giới hạn Khán giả, Công khai/Riêng tư, mật khẩu phòng và đuổi khán giả ngay trong `F3` + nút xóa lịch sử chat cục bộ; màn hình chờ mượt khi tự cập nhật 1-Click.
  - **Xuất video Highlight `.mp4` (60 FPS) trong Replay & Sắc nét 1:1 HiDPI/4K:** bấm **`● REC`** (hoặc phím **`R`**) chọn đoạn `A–B` để xuất `.mp4` (`800×600` / `720p` / `1080p`, tích hợp tải `ffmpeg` 1-Click vào `tools\ffmpeg.exe`); Overlay & HUD sắc nét 1:1 trên 1080p/1440p/4K; gắn nhãn phiên bản trong `.br2rep`; tự cứu treo `Not Responding` khi mở Launcher (AMD Ryzen/Vega) và hỗ trợ đầy đủ đường dẫn Unicode/ký tự đặc biệt.

- **Bản vá nóng Đổi ghế không nuốt phím (`v0.7.4-online`):**
  - Gỡ bỏ hoàn toàn phím tắt `Y` / `N` trên banner lời mời đổi ghế nóng trong trận (tránh trùng nút `△` mặc định của P1 gây tự đồng ý giữa lúc đang bấm combo).
  - Lời mời đổi ghế trong trận nay **chỉ xác nhận/từ chối bằng chuột** trực tiếp vào nút **`Đồng ý` / `Từ chối`** (hoặc trong cửa sổ Phòng `F3`); nếu không bấm sẽ tự hủy êm sau `15s` mà không bao giờ nuốt phím hay ngắt combo.

- **Cứng hóa Tự cập nhật 1-Click, Tự động Scale Overlay 1080p/HiDPI & Xác thực đĩa chuẩn chống Desync:**
  - **Tự cập nhật 1-Click bền bỉ & song ngữ 100% VI/EN:** hỗ trợ hủy tải tức thì, kiểm tra toàn vẹn kích thước & cấu trúc thực thi 64-bit, tự đóng sạch Cài đặt (`F1`) trước khi thay tệp, thông báo rõ khi tệp bị khóa/thiếu quyền, tự dọn tệp tạm cũ lúc khởi động, bổ sung thanh cuộn + nút **`Chi tiết`** xem ghi chú bản mới và biểu tượng **`↻`** ở góc phải chân trang.
  - **Tự động scale Overlay sắc nét (1080p/2K/HiDPI) & mượt hơn ở Sảnh/Phòng chờ:** toàn bộ Overlay trong game (HUD, thanh Replay, bảng `?`, menu `Phòng ▾`, Chat Toast) tự động phóng sắc nét theo độ phân giải cửa sổ; đồng bộ tức thì số khung khi kéo thanh tua Replay; đồng bộ nóng ngôn ngữ trên mọi tab `F1`; giảm vẽ lại thừa ở Sảnh Online và tối ưu bộ nhớ Phòng chờ / cửa sổ `F3`.
  - **Xác thực đĩa game chuẩn bản EU:** tự động kiểm tra toàn vẹn tệp đĩa khi mở Launcher (báo rõ `Đĩa không hợp lệ` nếu tệp bị sửa hoặc khác bản để tránh lệch đồng bộ khi đấu mạng) và chuẩn bị sẵn nền tảng hỗ trợ đa phiên bản cho các bản tới (`v0.7.4+`).

- **Tối ưu CPU & RAM Launcher (`~0.0%` khi nghỉ), Tự cập nhật 1-Click trong Launcher & Nâng cỡ chữ sắc nét:**
  - Khắc phục triệt để tình trạng Launcher tốn `17–19%` CPU khi đứng im, thu nhỏ xuống thanh tác vụ hoặc chạy trên GPU đời cũ — nay hạ về **`~0.0%` CPU** và tối ưu RAM.
  - **Tự cập nhật 1-Click khép kín ngay trong Launcher:** Bấm trực tiếp từ Banner báo bản mới, hộp thoại lệch phiên bản hoặc nhãn phiên bản góc dưới bên phải Launcher (`v0.7.2-online · NET v14`) để tự tải, xác thực và cập nhật êm mượt mà vẫn giữ nguyên 100% đĩa game, cài đặt, Replay, ngôn ngữ và lịch sử chat (vẫn giữ `update.bat` dự phòng).
  - Nâng cỡ chữ to, đậm và sắc nét hơn trên toàn bộ Sảnh, Phòng chờ, cửa sổ Chat (`F3`), Cài đặt (`F1`), Replay, Input Display, menu `Phòng ▾` và Chat Toast nổi; tinh chỉnh luồng relay khán giả/phòng mạng ổn định hơn.

- **Vá tụt FPS khi hiện tin nhắn nổi (Chat Toast) & Hoàn thiện Đổi ghế nóng (Online & LAN):**
  - Loại bỏ tình trạng tụt từ `60 FPS` xuống `~30 FPS` mỗi khi có tin nhắn chat phòng hoặc lời mời đổi ghế xuất hiện trong trận, giữ khung hình mượt đều `60 FPS` ổn định.
  - Sửa triệt để lỗi tự ngắt kết nối hoặc bật hộp thoại chờ nối lại khi bấm đổi ghế giữa trận; khán giả chuyển vai và người xem đang theo dõi chuyển phiên mượt mà, không còn bị thoát cửa sổ game.
  - Mở lại nút **`→P1 / →P2`** cho chính Chủ phòng khi Chủ phòng đang ngồi Khán giả để tự lên ghế đánh tiếp sức.

- **Đa ngôn ngữ (`VI ▾ / EN ▾`) + Gói ngôn ngữ cộng đồng (`lang\*.ini`):**
  - Nút chọn ngôn ngữ nhanh **`VI ▾ / EN ▾`** ngay trên thanh tiêu đề Launcher, tự động đồng bộ nóng sang toàn bộ Launcher, Cài đặt `F1`, Phòng/Chat `F3` và HUD trong trận (lưu tại `br2_launcher.ini`).
  - Hỗ trợ cộng đồng tự dịch ngôn ngữ mới: bấm **"Xuất file mẫu & Mở lang\"** trong menu ngôn ngữ để tạo `lang\template_en.ini`, lưu bản dịch UTF-8 (`ja.ini`, `es.ini`...) vào thư mục `lang\` cạnh `br2_app.exe` rồi bấm **"Tải lại"**.
- **Mở nhiều cửa sổ cùng lúc (Multi-Window), Đặt/Đổi tên tại Sảnh & Vá kẹt rời phòng:**
  - Hỗ trợ mở song song nhiều cửa sổ `br2_app.exe` kết nối cùng lúc vào Server Online (Server chỉ tự dọn kết nối treo/im lặng `>= 8s`, không đá cửa sổ đang hoạt động).
  - Bỏ tên mặc định `Player1` — yêu cầu đặt Tên hiển thị trước khi vào Online/LAN (tên riêng đã đặt trước đó vẫn giữ nguyên 100%); bấm `ONLINE` mở thẳng danh sách `SERVER` + thanh đặt tên; bổ sung nút **`Đổi tên` / `Rename`** ngay trong Sảnh Online (tự khóa khi đang trong phòng).
  - Vá triệt để lỗi kẹt giao diện khi rời phòng Online.

- **Vá triệt để lỗi văng trận `-1073741571` & Ổn định vòng đời phòng (Online + LAN):**
  - Khắc phục triệt để tình trạng văng game khi khán giả vào xem giữa trận, nối lại khi đánh ping cao (`340ms+`) hoặc đổi ghế nóng.
  - Quyền Chủ phòng gắn bền vững theo máy (tự khôi phục quyền chủ khi nối lại trận), thêm nút **Chuyển chủ** trong Phòng chờ & cửa sổ Phòng nhỏ (`F3`), tự dọn kết nối trùng / trạng thái nối lại kẹt và đổi ghế nóng 2 pha an toàn.
- **Tỉ lệ khung hình `Đầy màn (Mở rộng FOV)` trong `F1` & Chữ rõ hơn:**
  - Khi chơi chế độ **HD**, trận đấu 3D mở rộng góc nhìn thật sang hai bên đầy màn hình `16:9` / `21:9` mà vẫn giữ nguyên 100% tỉ lệ nhân vật, sân đấu và HUD 4:3 căn giữa — không kéo giãn, không méo hình và không lệch đồng bộ khi đánh Online/LAN với người để `4:3`.
  - Khắc phục cửa sổ Phòng nhỏ (`F3`) bị co 50%, tăng cỡ chữ toàn bộ Launcher/Phòng/Chat, thêm mốc **`UI Scale 140%`** trong nút `Bố cục`, và sửa menu thả xuống **`Phòng ▾`** luôn nổi trên thanh `FPS/NET`.

- **Vá triệt để đen màn hình trên GPU đời cũ (WARP) & Tự tối ưu 60 FPS:**
  - Khắc phục dứt điểm tình trạng thanh tiêu đề vẫn hiện nhưng khung game đen thui trên các PC dùng GPU tích hợp đời cũ (Intel HD không có DX12/Vulkan như Pentium G3240, Core i5-3470...) chạy DX12 WARP (`Microsoft Basic Render Driver`).
  - Tự động ép về **`SOFT 1:1 (CPU)`** và tắt **`MSAA`** khi phát hiện chạy software renderer (kể cả khi `br2_settings.ini` cũ từng lưu `HD`), giúp máy yếu chạy mượt 60 FPS thay vì tụt ~22 FPS; bổ sung log chẩn đoán GPU cho cửa sổ F1 vào `br2_diag.log`.
- **Bộ Luật Nhanh chuẩn Máy thùng (`Máy thùng (2·60s·3H)`):**
  - Trong cửa sổ **`Chỉnh luật`** (Offline, Phòng LAN và Phòng Online) bổ sung nút chọn nhanh **`Máy thùng (2·60s·3H)`** (*Sát thương mức 2 · 60 giây · 3 hiệp thắng / FT3*), giữ nguyên mặc định `Chuẩn PS1 (4·60s·2H)`.

- **Đánh Tiếp Sức & Phòng/Chat ngay trong trận (Online & LAN — không cần tắt game về sảnh):**
  - Thêm nút **`[Phòng ▾]`** trên thanh tiêu đề cửa sổ game (báo số tin chưa đọc + chấm vàng khi có lời mời đổi ghế) và phím tắt **`F3`** (dùng được cả Toàn màn hình).
  - Mở cửa sổ Phòng & Chat gọn nổi cạnh cửa sổ game (có nút **`Ghim nổi`**, hiện danh sách đấu thủ + khán giả với trạng thái **`ĐANG XEM`** / **`NGOÀI PHÒNG`**, chat Phòng/Sảnh trực tiếp); tin nhắn nổi mỏng 1–3 dòng ở đáy giữa màn hình (tự mờ sau 5 giây, có công tắc bật/tắt).
  - **Đổi ghế nóng (Hot-Swap) không tắt game:** Chủ phòng đổi thẳng bên `P1 ↔ P2` hoặc xếp khán giả **`ĐANG XEM`** lên đấu tiếp sức; đấu thủ mời đổi ghế kèm banner `Đồng ý (Y) / Từ chối (N)`. Giữ nguyên **1 tệp Replay `.br2rep` liên tục** xuyên suốt cả buổi đánh tiếp sức.
- **Trình Xem Replay Hardcore & Kho Replay 2 cột (`.br2rep` / `.br2idx`):**
  - Thanh điều khiển 2 tầng tự ẩn sau 2.5s, di chuột lên thanh thời gian xem trước thời điểm & tên chương; mọi chọn Tốc độ (9 mức `0.1X..8X`), Đồ họa (4 mức), Mục lục Chương/Bookmark đều là **Menu 1-click**.
  - Đầy đủ phím tắt chuyên sâu (bấm **`?`** trong Replay để xem bảng hướng dẫn 2 cột): `Space/K` Phát/Dừng, `,` **Lùi `-1F` tức thì `< 1ms`** & `.` `+1F`, `←/→` `±5s`, `Ctrl+←/→` `±1s`, `J/L` `±30s`, **Giữ `Z` Slow-Mo `0.25X`**, `1..7` chọn tốc độ, `[/]/\` vòng lặp `A–B`, `PgUp/PgDn` nhảy Chương, `M` gắn Bookmark, **`I` Bật/tắt Lịch sử phím bấm P1/P2**, `H` Chế độ sạch ẩn HUD.
  - Tự lập mục lục Trận / Hiệp / K.O. / Đổi ghế (`.br2idx`) ngay lúc đánh và **quét nền tự động** cho cả file Replay cũ dài 30–60 phút (tự lưu cache `.br2idx`); **Kho Replay 2 cột** kéo thả tỷ lệ trên Launcher hỗ trợ Tìm kiếm, Sắp xếp, đặt Tiêu đề & Ghi chú riêng cho từng trận.
- **Cập nhật máy chủ chính thức:** Hiển thị đúng khu vực **`VN - TP.HCM`** cho `br2.khanhdz.id.vn:47230`.

- **Launcher Responsive trọn màn hình & Nút `Bố cục` linh hoạt:**
  - Tương thích từ `800×638` tới `1080p`, hỗ trợ **kéo thanh chia cột/hàng (`↔ / ↕`)** tùy ý + nút **`Bố cục`** trên thanh tiêu đề (chỉnh vị trí khung Chat, chế độ tràn màn hình / căn giữa `1320px`, tỷ lệ chữ `UI Scale 90%–125%`, đặt lại bố cục 1 chạm).
- **Sảnh Online 3 tab (`SERVER | SẢNH & CHAT | PHÒNG CỦA TÔI`) & Chat Sảnh/Phòng:**
  - Vào phòng riêng vẫn tự do quay ra xem sảnh & chat mà không mất phòng (có dải báo *Đang giữ phòng*, chấm đỏ báo tin mới, bấm `Esc` về sảnh không rời phòng), kèm trình duyệt danh sách máy chủ & lưu máy chủ yêu thích.
  - Chat Sảnh Online & Chat Phòng (Online + LAN): lưu lịch sử sảnh cục bộ, khóa cuộn khi đọc tin cũ kèm nút nhảy nhanh `↓ N tin mới`, menu chuột phải (`@ Nhắc tên`, `Tắt tiếng cục bộ`), chống spam tự động và 4 nút nhắn nhanh trong phòng.
- **Vào xem giữa trận nhẹ hơn 5.5×, Tự lưu `CONTROLLER CONFIG.` cá nhân & Tua Replay mượt:**
  - Giảm dung lượng truyền tải trạng thái khi xem giữa trận / nối lại từ `~1.72 MB` xuống còn `~307 KB` nhờ nạp sẵn tài nguyên cục bộ từ đĩa game + truyền phần chênh lệch.
  - Tự lưu `CONTROLLER CONFIG.` cá nhân cho P1/P2 khi chỉnh nút combo trong `PAUSE` lúc đấu Online/LAN (không ghi đè cấu hình của đối thủ).
  - Tối ưu tua Replay trận dài 30–60 phút: không còn đơ cửa sổ, có vòng xoay loading + thanh tiến độ + thời gian dự kiến (`CÒN XS`) + kéo thanh tua xem trước 60 FPS + bấm `Esc` (hoặc nút trên màn hình) để dừng tua tức thì tại điểm hiện tại.

- **Cửa sổ Cài đặt `F1` mới hoàn toàn (đồng bộ giao diện Launcher):**
  - Chữ đậm rõ dễ đọc, đồng bộ phong cách đỏ/vàng, hỗ trợ kéo viền đổi kích thước + nút Phóng to + tự nhớ kích thước & vị trí, hiển thị trọn vẹn 14 nút Bàn phím & Tay cầm không cần cuộn.
  - Sửa lỗi gán phím `Backspace` (`BKSP`), `CapsLock` (`CAPS`) và `` ` ``; để xóa nút về `NONE`, nhấp **Chuột giữa** vào ô nút hoặc bấm nút **`×`** nhỏ bên cạnh (hỗ trợ cả Bàn phím lẫn Tay cầm).
- **Thiết lập Luật Trận ngoài phòng (Offline · LAN · Online) & `CONTROLLER CONFIG.` 1:1:**
  - Bấm **Chỉnh luật** ngay trên Launcher với 3 bộ luật nhanh (*Chuẩn mặc định*, *Dame cao 6 · 60s*, *Vô hạn giờ ∞ · 4H*), chọn 1-click *Sát thương (1–8)*, *Thời gian hiệp (20s/40s/60s/90s/∞)*, *Số hiệp thắng (1–4)*, *Chọn tướng (Thường / Nhanh)*, *Khi vào game (Menu chính / Vào thẳng VS / Vào thẳng Custom VS)* và **`Tùy biến nâng cao (CUSTOM)`**; hiển thị tag luật ngay trên danh sách phòng Sảnh LAN/Online và tự động đồng bộ 100% cho P1, P2 và Khán giả.
  - Mở khóa **`CONTROLLER CONFIG.`** chuẩn gốc 1:1 ngay trong `OPTIONS`, `PAUSE MENU` và `PRACTICE MENU` (gán tổ hợp `P / K / B / G / P+K / P+K+B` cho 8 nút), tự lưu vào `br2_config.ini` và tự động đồng bộ theo từng người chơi khi đấu LAN/Online.

- **Tự động cập nhật 1-click với `update.bat`:** Chỉ cần bấm đúp `update.bat` ngay cạnh `br2_app.exe` để tự kiểm tra, tải và cập nhật lên phiên bản mới nhất mà vẫn giữ nguyên 100% tệp đĩa game, cài đặt `.ini`, `Save\` và `replays\`. (Người dùng các bản cũ hơn có thể tải riêng [`update.bat`](update.bat) đặt cạnh `br2_app.exe` rồi chạy.)
- **Chủ phòng ngồi xem trận & Thao tác Trọng tài 1-click (LAN / Trực tiếp & Online):**
  - Chủ phòng có thể bấm **Xuống Khán giả** ngay trên thẻ ghế đấu của mình để 2 người khác thi đấu trong cùng phòng (LAN / Trực tiếp chạy gọn trên đúng 1 cổng `47220` duy nhất, không cần mở thêm cổng; sửa lỗi khán giả vào sớm bị đứng ở màn hình chờ).
  - Chủ phòng 1-click xếp khán giả lên ghế đấu trống (**Lên P1** / **Lên P2**), và có nút **DỪNG TRẬN** ngay cạnh **VÀO XEM TRẬN** để dừng ván đấu về phòng chờ mà không đuổi ai.
  - Danh sách phòng Online hiển thị rõ nhãn **TRỐNG 0/2** khi phòng chưa có người ngồi ghế đấu.
- **Vá triệt để phím `F1` & Hộp thoại cập nhật phiên bản rõ ràng:**
  - Bấm `F1` 1 lần mở ngay cửa sổ Cài đặt, không còn lỗi tự đóng hoặc nhấp nháy khi giữ phím (ổn định cả ngoài Launcher lẫn trong trận).
  - Tự động hiện hộp thoại lớn căn giữa khi phiên bản giữa người chơi với Server Online hoặc Chủ phòng LAN không khớp, so sánh rõ phiên bản hiện tại và yêu cầu kèm nút **Tải bản mới & Thoát game**.
  - Hiển thị thông báo bảo trì Server Online ngay trong trận và ngoài sảnh; các trận đang kết nối trực tiếp (P2P) tiếp tục đánh mượt không bị ngắt khi Server bảo trì.

- **Nâng cấp giao thức mạng `NET v10` — Tối ưu P2P & Relay:**
  - **Chọn tuyến P2P / Relay thông minh theo chất lượng thật:** liên tục đo độ trễ, độ rung và mất gói riêng biệt giữa kết nối trực tiếp (P2P) và máy chủ trung chuyển (Relay) trong trận; tự động chuyển sang tuyến nhanh và êm hơn khi đường truyền nhà mạng gặp sự cố (có ngưỡng chống nhảy tuyến giữa combo).
  - **Chế độ Dual-Path lệch pha thông minh:** khi mạng yếu hoặc mất gói, gói điều khiển đi đồng thời hai tuyến P2P và Relay lệch pha 4 ms giúp chống rớt gói liên tiếp mà giảm một nửa lượng gói phát ra, nhẹ hơn rõ rệt trên WiFi.
  - **Tối ưu gói tin & chống mất gói sâu (`NET v10`):** rút gọn kích thước gói điều khiển thêm `10–13%` bằng nén Delta-RLE, cải thiện tỷ lệ nối P2P qua NAT phức tạp (4G / CGNAT), tự nối lại 0-RTT khi router đổi cổng NAT và đánh dấu ưu tiên gói game trên router WiFi (WMM).
  - *(Toàn bộ tệp Replay `.br2rep` đã lưu từ `v0.5.0` vẫn tương thích mở xem 100%.)*

- **Thông báo cập nhật ngay trong Launcher:** Tự kiểm tra bản mới nhẹ nhàng khi mở ứng dụng và hiện thanh thông báo kèm nút **Tải bản mới**.
- **Tự nối lại trận Online lên tới 5 phút (Reconnect):**
  - Mất mạng thoáng qua tự động nối tiếp mượt mà; kể cả lỡ đóng cửa sổ hay crash game, mở lại Launcher trong 5 phút và bấm **Vào lại trận đang dở** để đồng bộ lại đúng khung hình trận đấu (chống chiếm chỗ bằng khóa định danh máy cục bộ; Khán giả đang xem không bị văng).
  - Người đang đợi thấy bộ đếm ngược `05:00`, có thể bấm **`F5`** (`+1 phút`, tối đa 3 lần) để chờ thêm hoặc **`F8`** (`Kết thúc sớm`, mở sau 15 giây) nếu đối thủ không quay lại.
- **Ghi hình & Kho Replay trận đấu (`.br2rep`):**
  - Thêm mục **`04 REPLAY`** ngay trên màn hình chính Launcher: lọc **Online / LAN / Offline / Đã ghim / Desync**, **Xem lại**, **Ghim** vĩnh viễn, **Xóa**, **Mở thư mục `replays/`** và **Nhập tệp `.br2rep`** từ bạn bè chia sẻ.
  - Tự động ghi toàn bộ trận **Online & LAN** (~10–15 KB/phút, tự giữ xoay vòng 30 trận gần nhất không ghim; trận đã Ghim được giữ vĩnh viễn); hỗ trợ bật **Offline Replay (`OFF/ON`)** trong cài đặt **`F1`**.
  - **Trình phát Replay tương tác:** `Space` (Tạm dừng/Phát), `.` hoặc `→` khi tạm dừng (nhích từng khung hình `+1F`), `←`/`→` tua `-5s/+5s`, kéo thanh thời gian nhảy tới mốc bất kỳ, chọn tốc độ `0.25x / 0.5x / 1x / 2x / 4x`, `H`/`Delete` ẩn/hiện thanh điều khiển, và đổi đồ họa **`F2` (`HD ↔ SOFT`)** ngay lúc xem lại.

- **Chế độ `03 ONLINE` — Kết nối máy chủ Việt Nam chính thức (`br2.khanhdz.id.vn`):**
  - Tự động kết nối máy chủ chính thức `br2.khanhdz.id.vn` (có nút **Đổi server** nếu muốn nối máy chủ khác), **không cần đăng ký tài khoản** và **không cần mở cổng router**.
  - Hệ thống Phòng Online linh hoạt: tạo Phòng Công khai, Phòng Riêng tư hoặc Phòng có Mật khẩu; chia sẻ nhanh bằng **Mã phòng 6 ký tự**; đầy đủ ghế `P1` / `P2` / Khán giả (xem từ đầu hoặc vào giữa trận), tự chuyển Chủ phòng khi rời phòng, Chủ phòng có quyền Đuổi người chơi, cùng **4 nút Nhắn nhanh** trong phòng (*"Sẵn sàng đi!"*, *"Chờ 1 phút"*, *"Đổi ghế nhé"*, *"GG!"*).
  - **Kết nối thông minh Hybrid + Bảo vệ IP:** Tự ưu tiên kết nối trực tiếp P2P (IPv6/IPv4) để tối ưu độ trễ, tự động dự phòng qua máy chủ trung chuyển (Relay) và chạy song song 2 tuyến khi mạng dao động để giảm rớt gói; thêm công tắc **`Ẩn IP`** chạy 100% qua Relay cho người chơi không muốn lộ địa chỉ cá nhân. Nhấn **`Delete`** trong trận để xem trạng thái tuyến mạng (`P2P6` / `P2P4` / `DUAL` / `RELAY`).
  - Sửa lỗi thông báo dài bị tràn khung ở góc phải Launcher.

- **Đấu trực tiếp khác mạng qua IPv6 & Mã mời gọn `BR2-...`:**
  - Mở 1 phòng duy nhất hỗ trợ song song cả **Cùng mạng (WiFi/LAN)** lẫn **Khác mạng (IPv6 / IPv4)** trên đúng 1 cổng `47220 (TCP+UDP)` cho cả Đánh 1v1 và Khán giả (xem từ đầu & giữa trận).
  - Tự động phát hiện **IPv6 công khai** trên máy Chủ phòng và tạo **Mã mời gọn `BR2-...`** (có kiểm lỗi copy thiếu ký tự). Nếu cả 2 bên đều có IPv6, có thể nối thẳng qua Internet không cần mở port NAT phức tạp (chỉ cần cho phép `br2_app.exe` qua Windows Firewall; nếu modem Chủ phòng chặn IPv6 vào thì đổi người kia tạo phòng). Nếu chưa có IPv6, hệ thống tự fallback lấy IPv4 công khai kèm thông báo mở cổng `47220 (TCP+UDP)`.
  - Ô **Vào Mã mời / IP** chấp nhận đồng thời Mã mời `BR2-...`, địa chỉ IPv6, IPv4 hoặc tên miền (ưu tiên IPv6 trước IPv4).
- **Bảo vệ riêng tư khi livestream / chụp màn hình:**
  - Trong Phòng chờ tách rõ 2 nút **`Sao chép Mã mời`** (Khác mạng) và **`Sao chép LAN`** (Cùng mạng); mặc định che gọn đoạn giữa địa chỉ / mã mời kèm nút con mắt Hiện/Ẩn để tránh lộ IP.

- **Hỗ trợ tay cầm (`Gamepad`) + Rung tay cầm (`OPTIONS → VIBRATION`):**
  - Tự động nhận tay cầm (Xbox, PlayStation, tay cầm USB/Bluetooth trên Windows 10/11), hỗ trợ cắm nóng giữa trận và dùng song song với bàn phím.
  - Vào `F1 → CONTROLS`, chuyển sang mục **`PAD`** (cạnh `P1 | P2`) để chọn thiết bị (`AUTO / PAD 1–4 / OFF`), bật/tắt cần analog trái (`L-STICK`) và gán lại từng nút PS1 (lưu tự động vào `br2_gamepad.ini`).
  - Bật `VIBRATION = ON` trong mục `OPTIONS` của game để kích hoạt rung 2 mô-tơ thật khi chọn bật và khi ra đòn/trúng đòn/K.O. trong trận.
- **Đồng hồ chuẩn thời gian thực (`60 FPS = 1 giây`) & giọng giới thiệu đầy đủ:**
  - Đồng hồ đếm ngược hiệp đấu (`20/40/60/90 giây`) và bấm giờ Arcade/Survival chạy đúng thời gian thực, giữ nguyên nhịp 60 FPS và tỷ lệ hồi máu Survival chuẩn.
  - Chờ đọc trọn vẹn tên cả 2 võ sĩ trước khi vào hiệp đấu (áp dụng cả chọn nhanh lẫn `CHARACTER SELECT = NORMAL`), và sửa lỗi lệch khung hình/mảng đen khi bấm mở/đóng nhanh `F1`.
- **Nâng cấp mạng `NET v9` — ổn định đấu Internet & xem giữa trận:**
  - Sửa lỗi phòng bị ngắt sau 10 giây khi đấu qua Internet làm khán giả bị đẩy ra ngoài; tối ưu nhẹ hơn ~30% dữ liệu đồng bộ khi khán giả vào xem giữa trận kèm hiển thị tiến độ `%` và thông báo rõ ràng hơn khi mất mạng.

- **Sửa lỗi đen màn hình trên GPU tích hợp đời cũ & tự chẩn đoán `br2_diag.log`:**
  - Nâng cấp đường vẽ cửa sổ Game & Cài đặt `F1` tương thích rộng hơn trên các dòng Intel HD 2500 / 3000 / 4000 và driver cũ không hỗ trợ DirectX 12 / Vulkan; tự chuyển sang Microsoft WARP kèm `SOFT 1:1` mượt 60 FPS và chỉ khởi tạo bộ dựng hình HD khi bật chế độ HD.
  - Tự động ghi nhật ký chẩn đoán gọn `br2_diag.log` (< 2 KB) cạnh `br2_app.exe` để dễ gửi hỗ trợ khi gặp sự cố hiển thị.

- **Quản lý phòng ổn định — tự dọn slot ảo & nút `Đuổi` (Kick):**
  - Duy trì kiểm tra trạng thái kết nối định kỳ cả trong Phòng chờ lẫn trong lúc đang đấu; tự động dọn sạch slot ảo sau 8 giây nếu người chơi rớt mạng/thoát đột ngột (giải phóng tên để vào lại bình thường), và phía khách tự ngắt gọn về Sảnh LAN nếu mất liên lạc Chủ phòng quá 10 giây.
  - Bổ sung nút **`Đuổi`** cho Chủ phòng ngay trên thẻ ghế P1/P2 và danh sách Khán giả (dùng được cả khi đang kẹt trạng thái trận), đưa người bị mời ra về Sảnh LAN kèm thông báo rõ ràng.

- **Tương thích Windows 10 / 11 (64-bit) chạy ngay không cần cài thêm:**
  - Sửa triệt để lỗi thiếu `VCRUNTIME140.dll` trên máy Windows sạch (không cần cài *Microsoft Visual C++ Redistributable*).
  - Tăng độ tương thích với máy yếu / GPU tích hợp đời cũ / máy chưa đủ driver: tự động chuyển sang chế độ tương thích phần mềm (Microsoft WARP) với mặc định `SOFT 1:1` nhẹ CPU đảm bảo 60 FPS, và tự kiểm tra hỗ trợ MSAA 4× thực tế của card màn hình.
  - Báo lỗi khởi động rõ ràng bằng Tiếng Việt kèm tự lưu `br2_error.log` khi có sự cố nghiêm trọng; tự nhận đúng thư mục `%WINDIR%\Fonts` cho font Tiếng Việt.
  - *(Yêu cầu hệ thống: hỗ trợ chính thức **Windows 10 / Windows 11 (64-bit)**, không hỗ trợ Windows 7 / Windows XP.)*

- **Kết nối LAN & Internet trực tiếp (IP / Domain / DDNS) chỉ cần mở ĐÚNG 1 cổng duy nhất (`47220 TCP+UDP`):**
  - Tab **VÀO IP / DOMAIN** hỗ trợ nhập trực tiếp IP hoặc tên miền DDNS (tự mặc định cổng `:47220` nếu bỏ trống, ưu tiên IPv4).
  - Gộp trọn **Phòng chờ + Đấu 1v1 + Khán giả (từ đầu lẫn vào xem giữa trận)** qua đúng **1 cổng duy nhất `47220 (TCP+UDP)`** trên router Chủ phòng — không cần mở thêm cổng phụ.
  - Tự động kiểm tra phiên bản (`v0.7.1-online` hiển thị ở góc phải dưới Launcher); máy chủ Online chính thức yêu cầu cập nhật lên **`v0.7.1-online`** để cả phòng sử dụng Đổi ghế ổn định (chạy `update.bat` để cập nhật tự động trong 1 chạm).
  - Quét phòng LAN ổn định trên máy có nhiều card mạng / Wi-Fi / card mạng ảo; hiển thị IP LAN thật của máy kèm nút **Sao chép** nhanh; tự nhớ tên người chơi, IP/Domain, tên phòng và cổng trong `br2_launcher.ini`.
- **Chế độ Đấu LAN 2P nội bộ + Khán giả trực tiếp:**
  - Xác nhận sẵn sàng cả 2 đấu thủ, đổi bên `P1 ↔ P2`, đổi ghế Đấu thủ ↔ Khán giả và cho phép Chủ phòng ngồi làm Khán giả tổ chức kèo cho 2 người khác đánh.
  - Sửa triệt để lỗi Khán giả vào xem giữa trận bị ngắt kết nối; hiển thị thông báo Tiếng Việt rõ ràng khi mạng gặp sự cố.
- **Mạng Rollback nâng cấp & Đối xứng P1 / P2 chuẩn PS1 gốc:**
  - Phản hồi phím chắc tay, tự động đồng thuận và tự hạ độ trễ khi đường truyền ổn định, khử trùng/làm mượt âm thanh khi rollback, hỗ trợ chế độ **Tự động** / **Chỉnh tay** (`?`) và thanh thông số mạng phím **`Delete`** (Ping, Jitter, Loss, Rollback, `KB/s`).
  - Sửa trọn bộ đối xứng P1 / P2 trong `ARCADE` (kể cả Red Time & 2P cùng chọn), `SURVIVAL`, `CUSTOM → ALL MEMBERS`, `Here Comes A Challenger` / `Continue`, đổi màu áo Mirror Match và đồng bộ rollback qua các màn `OPTIONS` / `CUSTOM` / `SELECT`.
  - *(Lưu ý: Máy chủ Online chính thức yêu cầu cập nhật lên **`v0.7.1-online`** để cả phòng dùng Đổi ghế ổn định; chạy `update.bat` để tự động lên `v0.7.1-online` trong 1 chạm; toàn bộ tệp Replay `.br2rep` cũ vẫn mở xem 100%.)*
- **Launcher gọn nhẹ & Trọn bộ chế độ Offline 1:1:**
  - Mở thẳng Launcher (không còn cửa sổ dòng lệnh đen), tự động bỏ qua intro/splash (vẫn giữ câu hô *"BLOODY ROAR TWO!"*, tùy chọn trong `F1` → `SKIP INTRO`), hỗ trợ nút **Maximize (`□`)**, kéo viền đổi kích thước và 5 mốc cửa sổ `4:3` (`800×600` đến `1600×1200`).
  - Đầy đủ `ARCADE` (gồm Stage 9 / Red Time), `VS`, `STORY`, `SURVIVAL`, `TIME ATTACK`, `WATCH` và `CUSTOM → PRACTICE` (hỗ trợ COM Practice).
- **Tối ưu cho máy cấu hình thấp & Cửa sổ `F1` 2 tab (`RENDER` + `CONTROLS`):** Chỉnh đồ họa áp dụng sống với 3 preset (`LOW-END (POTATO)`, `BALANCED (DEFAULT)`, `HIGH (HD 2X)`) lưu tại `br2_settings.ini`, gán lại 14 nút lưu tại `br2_keymap.ini`, phím `9` tua nhanh `500 FPS`, `Alt + Enter` toàn màn hình và hỗ trợ DPI `125%–200%`.
- **Không cần file Save (`.mcr`):** Mở sẵn toàn bộ 11 võ sĩ, âm lượng mặc định và bảng nút chiến đấu cho cả P1 & P2 (vẫn hỗ trợ `.mcr` tùy chọn đặt cạnh `.exe` hoặc trong `Save/`).

---

## 🚀 Hướng Dẫn Cài Đặt & Chơi

1. Vào mục **[Releases](../../releases)** và tải gói **`br2-reborn-v0.8.2-win64.zip`**.
2. Giải nén ra một thư mục bất kỳ (ví dụ `D:\BR2-Reborn\`).
3. Copy tệp đĩa game **`.bin`** (bản EU) đặt **ngay cạnh `br2_app.exe`** (hoặc bên trong thư mục `CD\`).
   ```text
   BR2-Reborn/
   ├── br2_app.exe
   └── <tệp đĩa game>.bin  (hoặc đặt trong CD/)
   ```
4. Chạy **`br2_app.exe`** để mở Launcher, chọn chế độ **Offline**, **Đấu LAN / Trực tiếp**, **03 ONLINE** hoặc **04 REPLAY** để xem lại trận đấu.
5. Khi có bản mới, chỉ cần bấm đúp **`update.bat`** ngay cạnh `br2_app.exe` để tự động cập nhật (giữ nguyên toàn bộ đĩa game, cấu hình và Replay).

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
| **Thanh thông số mạng** | `Delete` | Bật/tắt Ping, Jitter, Loss, Rollback, `KB/s` (LAN/Net) |
| **Tua nhanh (Fast-Forward)** | `9` | Bật/tắt tua nhanh (mặc định `500 FPS`, Offline) |
| **Toàn màn hình** | `Alt + Enter` | Chuyển đổi cửa sổ / Fullscreen |

---

## ⭐ Ủng Hộ & Báo Lỗi

- Nếu bạn thấy dự án thú vị, hãy để lại **1 Star ⭐** cho repo để tiếp thêm động lực cho các bản cập nhật tiếp theo!
- **Hoan nghênh mở Issue báo lỗi:** Nếu gặp crash, lệch hiển thị, lỗi mạng LAN/Internet/Rollback, lỗi âm thanh hay hiệu năng trên máy yếu, hãy mở **[Issue](../../issues)** kèm mô tả chi tiết (cấu hình máy, bước tái hiện, ảnh chụp màn hình nếu có).
- **Lưu ý:** Repo này chỉ phát hành binary và tiếp nhận **Issue / góp ý** (đóng nguồn, không nhận Pull Request).
