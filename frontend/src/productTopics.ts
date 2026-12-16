export const productTopics: Record<number, string> = {
  "202": "Chọn linh kiện cho nền tảng AM4",
  "203": "Bộ nhớ đồ họa và độ phân giải",
  "204": "Chuẩn bị cho lần nâng cấp tiếp theo",
  "205": "Bố trí bộ nhớ trên bo mạch",
  "206": "Chọn ổ cho hệ điều hành và tệp dự án",
  "207": "Lập kế hoạch lưu trữ",
  "208": "Tính công suất cho cả hệ thống",
  "209": "Sắp xếp không gian bên trong",
  "210": "Ảnh, video và ứng dụng",
  "211": "Bố trí màn hình cho nhu cầu hằng ngày",
  "212": "Làm việc với nhiều cửa sổ",
  "213": "Cấu hình cho từng trò chơi",
  "214": "Không gian làm việc và màu sắc",
  "215": "Chuyển động trên màn hình",
  "216": "Cân chỉnh khi nghe",
  "217": "Bố trí loa trong phòng",
  "218": "Điều khiển con trỏ",
  "219": "Bố cục bàn làm việc",
  "220": "Ước tính số lần sạc",
  "221": "Chọn khung hình",
  "222": "Ghi hình khi di chuyển",
  "223": "Lên kế hoạch cho cảnh quay",
  "224": "Thiết lập điều khiển",
  "225": "Tinh chỉnh độ nhạy",
  "226": "Quản lý thư viện trò chơi",
  "227": "Bố trí thiết bị trong nhà",
  "228": "Bố trí góc bếp",
  "229": "Màn hình và thời gian sử dụng",
  "230": "Theo dõi thói quen hằng ngày",
};

export function parseFeatures(
  description: string,
  photos: string[],
  id: number,
) {
  const features: { title: string; body: string; src: string }[] = [];
  if (!photos.length) return features;
  for (const block of description.trim().split(/\r?\n\s*(?=## \[F?\d+\] )/)) {
    const match = block.match(
      /^## \[(F?[1-9]\d*)\] +([^\r\n]+)\r?\n([\s\S]+)$/,
    );
    if (!match || !match[2].trim() || !match[3].trim()) return [];
    const tag = match[1];
    const index = Number(tag) - 1;
    const src = /^F[123]$/.test(tag)
      ? "/features/" + id + "-" + tag.slice(1) + ".svg"
      : photos[index] || photos[features.length % photos.length];
    features.push({
      title: match[2].trim(),
      body: match[3].trim(),
      src,
    });
  }
  return features;
}
