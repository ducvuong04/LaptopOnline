-- phpMyAdmin SQL Dump
-- version 5.0.4
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1:3307
-- Generation Time: Jul 10, 2025 at 10:44 AM
-- Server version: 10.4.17-MariaDB
-- PHP Version: 7.2.34

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `db_laptop_online`
--

-- --------------------------------------------------------

--
-- Table structure for table `category`
--

CREATE TABLE `category` (
  `id` int(11) NOT NULL,
  `parent_id` tinyint(4) DEFAULT NULL,
  `name` varchar(255) COLLATE utf8_unicode_ci DEFAULT NULL,
  `sort_order` tinyint(4) DEFAULT NULL,
  `status` tinyint(4) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

--
-- Dumping data for table `category`
--

INSERT INTO `category` (`id`, `parent_id`, `name`, `sort_order`, `status`, `created_at`) VALUES
(7, 0, 'Chuột', 3, 1, '2025-06-07 12:49:00'),
(23, 0, 'Sạc', 4, 1, '0000-00-00 00:00:00'),
(24, 23, 'Sạc iphone ', 1, 1, '0000-00-00 00:00:00'),
(25, 0, 'Bàn phím', 3, 1, '0000-00-00 00:00:00'),
(26, 0, 'Tai nghe', 2, 1, '0000-00-00 00:00:00'),
(27, 23, 'Sạc Samsung', 2, 1, '0000-00-00 00:00:00'),
(28, 0, 'Webcam', 4, 1, '0000-00-00 00:00:00'),
(29, 0, 'Camera', 3, 1, '0000-00-00 00:00:00');

-- --------------------------------------------------------

--
-- Table structure for table `news`
--

CREATE TABLE `news` (
  `id` int(11) NOT NULL,
  `title` varchar(255) CHARACTER SET utf8 COLLATE utf8_unicode_ci NOT NULL,
  `intro` varchar(255) CHARACTER SET utf8 COLLATE utf8_unicode_ci NOT NULL,
  `content` text CHARACTER SET utf8 COLLATE utf8_unicode_ci NOT NULL,
  `image_link` varchar(255) COLLATE utf8_bin DEFAULT NULL,
  `status` tinyint(5) DEFAULT NULL,
  `created` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=MyISAM DEFAULT CHARSET=utf8 COLLATE=utf8_bin;

--
-- Dumping data for table `news`
--

INSERT INTO `news` (`id`, `title`, `intro`, `content`, `image_link`, `status`, `created`) VALUES
(18, 'Giá sốc cơn lốc quà tặng chào mừng MediaMart khai trương siêu thị thứ 76 tại Hải Dương', 'Giá sốc cơn lốc quà tặng chào mừng MediaMart khai trương siêu thị thứ 76 tại Hải Dương', 'Sáng thứ 7, ngày 27/1/2018, MediaMart sẽ chào đón thêm thành viên mới MEDIAMART PHẠM NGŨ LÃO tại Ngã tư nhà máy sứ Hải Dương, đường Phạm Ngũ Lão, thành phố Hải Dương (cạnh nhà máy sứ Hải Dương), nâng tổng số trung tâm trên toàn hệ thống lên 76 siêu thị. Nhân dịp này, MediaMart mang đến chuỗi chương trình khuyến mại “Khai trương giá sốc cơn lốc quà tặng” áp dụng từ ngày 27/1-2/2/2018.\r\n\r\n \r\n\r\nMediaMart Phạm Ngũ Lão là siêu thị điện máy thứ 5 tại Hải Dương. Được ra mắt trong những ngày cuối năm Đinh Dậu, chào xuân Mậu Tuất, MediaMart Phạm Ngũ Lão hứa hẹn đem đến cơ hội tận hưởng ngàn sản phẩm với mức giá cực rẻ dành cho người tiêu dùng trong 10 ngày đầu khai trương.\r\n\r\nTheo đó, tâm điểm của đợt khai trương lần này là chương trình : “Giá sốc cơn lốc quà tặng” , tài trợ trả góp 0% lãi xuất trong vòng 6 tháng. Mua Tivi tặng tủ lạnh, loa soundbar, điện thoại Samsung Galaxy, lò vi sóng 20L, vali Lock &amp; Lock, nồi chiên không dầu,…Tổng trị giá lên đến 14.990.000đ. Ngoài ra, khách hàng còn được hoàn tiền 10% khi thanh toán qua thẻ Vietcombank với các giao dịch từ 5 triệu đồng trở lên. Bên cạnh đó, các sản phẩm gia dụng, máy tính, phụ kiện đều có mức giá ưu đãi từ 20-30%. \r\n\r\nGiảm giá sâu hơn cả phải kể đến dòng Tivi LED HD 32inch giá khai trương chỉ 3.490.000đ, Smart Tivi 4K UHD 40inch giá cực sốc 6.291.000đ, Tivi 4K Ultra HD 55inch rẻ hơn Tivi thường giá cực sốc 11.990.000đ, Smart Tivi 43inch LG 43UJ632T giá sau trừ khuyến mại 11.500.000đ, Smart Tivi 43inch Sony model 43X7500E giảm 17% giá khai trương 14.500.000đ, Tivi 50 inch Samsung 4K Ultra HD 50MU6100 giảm 32% giá chỉ còn 16.200.000đ tặng vali Travel Zone, lò vi sóng 20L…\r\n', 'gia-soc-con-loc-qua-tang-chao-mung-mediamart-khai-truong-sieu-thi-thu-76-tai-hai-duong-66F9Mz.png', 1, '2020-12-02 12:43:30'),
(19, 'Xiaomi Mi 8: flagship đầu bảng giá chưa đến 10 triệu đồng', 'Xiaomi gây bất ngờ lớn khi trình làng Mi 8 với cấu hình và những tính năng đầu bảng trong tầm giá bán chỉ chưa đến 10 triệu đồng.', '<p><a href=\"https://fptshop.com.vn/tin-tuc/tin-moi/xiaomi-mi-8-ra-mat-giong-iphone-x-diem-antutu-cao-nhat-camera-105-diem-dxomark-70371\" target=\"_blank\">Xiaomi Mi 8 chắc chắn là cái tên hot nhất ngày hôm nay</a>.&nbsp;<a href=\"https://fptshop.com.vn/dien-thoai/xiaomi\" target=\"_blank\">Xiaomi</a>&nbsp;đã mang đến một sản phẩm tuyệt vời ở mọi khía cạnh, những tính năng và công nghệ hàng đầu trong tầm giá rất khó tin. Xiaomi Mi 8 sở hữu cấu hình mạnh nhất, camera được DxOMark đánh giá vượt qua&nbsp;<a href=\"https://fptshop.com.vn/dien-thoai/iphone-x\" target=\"_blank\">iPhone X</a>, nhận diện khuôn mặt bằng hồng ngoại chính xác và thiết kế màn hình AMOLED không viền đẹp mắt.</p>\r\n\r\n<p>&nbsp;</p>\r\n\r\n<h3><strong>Thiết kế Xiaomi Mi 8</strong></h3>\r\n\r\n<p>Xiaomi Mi 8 có thiết kế theo xu hướng màn hình “tai thỏ” mới nhưng Xiaomi vẫn giữ được kiểu dáng đặc trưng của dòng Mi đó là thân máy thanh mảnh cùng mặt lưng kính cong bo tròn tinh tế. Phần khung của Mi 8 làm từ nhôm series 7000, chất liệu nhẹ và rất cứng cáp. Vật liệu chủ đạo trong lớp vỏ Mi 8 là kính, thiết kế cong đều giống như các thế hệ Mi 5 và Mi 6 trước đây. Nếu là fan của Xiaomi, bạn sẽ nhận ra sự thân thuộc trong ngôn ngữ thiết kế Xiaomi Mi 8.</p>\r\n\r\n<p>Cụm camera của Mi 8 được thiết kế đặt dọc và hơi lồi lên giống như Mi Mix 2S, cảm biến vân tay nằm ở phần mặt lưng để nhường chỗ cho màn hình FullView mặt trước. Sẽ có 4 tùy chọn màu cho Mi 8 là Xanh lam, Vàng, Trắng và Đen.</p>\r\n\r\n<p>&nbsp;</p>\r\n\r\n<h3><strong>Màn hình Xiaomi Mi 8</strong></h3>\r\n\r\n<p>Màn hình là một điểm rất đáng nói trên Mi 8 khi cuối cùng Xiaomi cũng đã theo xu hướng “tai thỏ” thay vì màn hình Full như Mi Mix 2S. Xiaomi Mi 8 sử dụng màn hình AMOLED của Samsung có kích thước lớn 6,21 inch độ phân giải Full HD+ 2248 x 1080 pixesl (18,7:9). Nhờ viền màn hình mỏng mà Mi 8 có kích thước tổng thể chỉ tương đương một chiếc máy 5,5 inch thông thường. Ngoài ra, Xiaomi cũng đã biết cách tận dụng lợi thế từ màn hình AMOLED khi thêm vào tính năng màn hình luôn bật Always On tương tự như các máy Samsung Galaxy.</p>\r\n\r\n<p>&nbsp;</p>\r\n', 'xiaomi-mi-8-offical-1.jpg', 1, '2020-12-02 12:43:30'),
(20, 'Laptop chạy chip Snapdragon 850 đầu tiên sắp ra mắt', 'Một laptop siêu di động, thời lượng pin dài, kết nối 4G mọi lúc mọi nơi có thể là điều bạn đang mong muốn?', '<p>Sau khi chip Snapdragon 845 ra đời, các tin đồn về chip Snapdragon 855 liên tiếp xuất hiện, nó sẽ ra mắt vào cuối năm 2018. Snapdragon 855 được tin sẽ áp dụng quy trình 7 nm, tích hợp băng tần mạng 5G Qualcomm X50. Mặc dù vậy, Qualcomm cũng đang chuẩn bị một phiên bản chip khác, nằm giữa Snapdragon 845 và 855, đó là Snapdragon 850.</p>\r\n\r\n<p>&nbsp;</p>\r\n\r\n<p>Theo “người rò rỉ” Roland Quandt, Qualcomm sẽ sớm ra mắt Snapdragon 850, và có thể hiểu đây là phiên bản nâng cấp của Snapdragon 845. Nhưng lần này, Snapdragon 850 sẽ được sử dụng trên&nbsp;<a href=\"https://fptshop.com.vn/may-tinh-xach-tay\" target=\"_blank\">laptop</a>&nbsp;chạy Windows 10, thay vì cho smartphone.</p>\r\n\r\n<p>Laptop Windows 10 chạy chip ARM đầu tiên ra mắt vào năm ngoái, đó là HP Envy x2 và Lenovo Miix 630, cả 2 dùng chip Snapdragon 835 với mục tiêu kết nối internet, mạng 4G mọi lúc mọi nơi. Tuy nhiên do hiệu năng hạn chế cũng như không thể chạy được nhiều ứng dụng x86 vì vậy mà nó không hấp dẫn người dùng.</p>\r\n\r\n<p>&nbsp;</p>\r\n\r\n<p>Vài ngày trước đây, một laptop của Lenovo dùng chip Snapdragon 845 cũng đã xuất hiện trên Geekbench, nó đạt 1.353 điểm đơn lõi và 4.288 điểm đa lõi. So với Snapdragon 835 thì hiệu năng lõi đơn đã tăng 50%, đa lõi tăng 25%.</p>\r\n\r\n<p>Snapdragon 850 sẽ có lõi xung nhịp đạt tới 3 GHz, các laptop Windows 10 ARM dùng chip này sẽ gồm Lenovo ELZE1 (châu Âu), Hewlett-Packard Chimera 2 và Asus Thanos, cả 3 sẽ tung ra trong mùa hè này. Trong khi Dell cũng sẽ ra mắt laptop chip Snapdragon 850 nhưng muộn hơn.</p>\r\n', 'fa2.jpg', 1, '2020-12-02 12:43:30'),
(21, 'Thanh toán hóa đơn qua Payoo tại FPT Shop, nhận ngay SmartTV 49 Samsung', 'Trong tháng 6 này, FPT Shop phối hợp với Payoo tặng 8 SmartTV Samsung trị giá 13.890.000 đồng/chiếc cho tất cả khách hàng đến thanh toán các loại hóa đơn,vé và dịch vụ khác qua Payoo (bao gồm hóa đơn điện, nước, điện thoại, truyền hình, trả góp v.v...).', '<p>Theo đó, từ nay đến ngày 30/6, chọn thanh toán các loại hóa đơn qua Payoo, bao gồm: hóa đơn điện, nước, thanh toán thẻ cào, trả góp,..tại cửa hàng FPT Shop bất kỳ trên toàn quốc, bạn có ngay cơ hội trúng 1 trong 8 SmartTV Samsung trị giá 13.890.000 đồng/chiếc thông qua hình thức quay số trên hệ thống.</p>\r\n\r\n<p>Với&nbsp;<a href=\"https://fptshop.com.vn/cua-hang\">hệ thống 500 cửa hàng</a>&nbsp;trên khắp cả nước, hoạt động từ 8h00 – 22h00 tất cả các ngày trong tuần, FPT Shop là địa điểm giúp bạn thanh toán các loại hóa đơn hàng tháng cách dễ dàng và thuận tiện hơn. Hấp dẫn hơn nữa, trong tháng 5 này, đến FPT Shop thanh toán hóa đơn bạn còn có thêm cơ hội nhận quà tặng giá trị. Mỗi hóa đơn sẽ tương ứng với 1 lần tham gia, như vậy, càng nhiều hóa đơn được thanh toán, bạn càng có nhiều cơ hội trở thành chủ nhân của 8 SmartTV Samsung từ FPT Shop.&nbsp;Đây là ưu đãi cực hấp dẫn và thiết thực với mong muốn tất cả khách hàng được hưởng thêm nhiều lợi ích gia tăng khi chọn trải nghiệm dịch vụ tại đây.</p>\r\n\r\n<p>&nbsp;</p>\r\n\r\n<p>Chương trình tháng 6 sẽ có 4 đợt quay số may mắn, cụ thể:</p>\r\n\r\n<p>•&nbsp;Đợt 1: ngày 7/6 dành cho các khách hàng đã thanh toán hóa đơn qua Payoo tại FPT Shop từ ngày 1 - 6/6.</p>\r\n\r\n<p>• Đợt 2: ngày 14/6 dành cho các khách hàng đã thanh toán hóa đơn qua Payoo tại FPT Shop từ ngày 1 - 13/6.</p>\r\n\r\n<p>• Đợt 3: ngày 21/6 dành cho các khách hàng đã thanh toán hóa đơn qua Payoo tại FPT Shop từ ngày 1 - 20/5.</p>\r\n\r\n<p>• Đợt 4: ngày 2/7 dành cho các khách hàng đã thanh toán hóa đơn qua Payoo tại FPT Shop từ ngày 1 - 30/6.</p>\r\n\r\n<p>FPT Shop sẽ liên hệ và tiến hành trao giải cho những khách hàng may mắn nhất sau 20 ngày kể từ ngày công bố kết quả.</p>\r\n\r\n<p>&nbsp;</p>\r\n\r\n<p>Hệ thống bán lẻ FPT Shop là chuỗi chuyên bán lẻ các sản phẩm kỹ thuật số bao gồm điện thoại di động, máy tính bảng, laptop, phụ kiện và dịch vụ công nghệ… Ngay từ những ngày đầu thành lập, FPT Shop đã phối hợp Payoo cùng thực hiện những chương trình thanh toán hóa đơn tại tất cả các cửa hàng trên hệ thống, vừa giúp khách hàng chi trả các hóa đơn tiện lợi và nhanh chóng, vừa có thêm nhiều ưu đãi hấp dẫn.&nbsp;</p>\r\n', 'FPTShop_Payoo (2).jpg', 1, '2020-12-02 12:43:30'),
(22, 'Điều gì khiến OnePlus duy trì sức hút suốt những năm qua?', 'Điều gì khiến OnePlus vẫn duy trì sức hút mạnh mẽ trên thị trường dù ngày càng có nhiều đối thủ cạnh tranh xuất sắc?', '<p>Mới đây,&nbsp;<a href=\"https://fptshop.com.vn/tin-tuc/tin-moi/oneplus-6-chinh-thuc-ra-mat-man-hinh-19-9-snapdragon-845-6gb-8gb-ram-gia-tu-14-trieu-dong-69933\" target=\"_blank\">OnePlus đã trình làng chiếc điện thoại OnePlus 6</a>, đây là sản phẩm thứ 8 trong loạt điện thoại mà nhà sản xuất nổi danh này tung ra thị trường suốt 4 năm tồn tại trên thị trường di động.</p>\r\n\r\n<p>Đã bao giờ bạn thắc mắc là giữa một “rừng” các thương hiệu đối thủ sở hữu nhiều dòng thiết bị xuất sắc, điều gì khiến smartphone OnePlus vẫn trụ vững, phát triển và có lượng người dùng đông đảo khắp thế giới?</p>\r\n\r\n<h3><strong>Tập trung vào chất lượng hơn số lượng</strong></h3>\r\n\r\n<p>Khác với đa số các thương hiệu smartphone&nbsp;<a href=\"https://fptshop.com.vn/tin-tuc/danh-gia/tim-hieu-ve-he-dieu-hanh-android-35517\" target=\"_blank\">Android</a>&nbsp;trên thị trường, OnePlus chỉ tung ra một hoặc hai sản phẩm mới mỗi năm và dốc hết sức lực để hoàn thiện thiết bị một cách tối ưu nhất. Việc tung ra số ít model điện thoại không chỉ giúp OnePlus có nhiều thời gian phát triển máy mà còn tạo điều kiện tốt hơn cho việc hỗ trợ người dùng trong quá trình sử dụng về sau, giúp dòng OnePlus thu hút rất nhiều khách hàng trung thành.</p>\r\n\r\n<h3><strong>Sở hữu bộ giao diện người dùng xuất sắc</strong></h3>\r\n\r\n<p>Ngoài việc được hỗ trợ cập nhật phần mềm thường xuyên, OnePlus còn là dòng máy sở hữu bộ giao diện Android được đánh giá cao hàng đầu hiện nay. Bộ giao diện này có hai phiên bản, trong đó OxygenOS được phát triển độc quyền để cài đặt trên những chiếc smartphone OnePlus bán ra thị trường quốc tế, và HydrogenOS được thiết kế để cài đặt trên những chiếc điện thoại OnePlus phát hành tại thị trường nội địa.</p>\r\n\r\n<p>Phiên bản OxygenOS từ lâu đã được giới công nghệ đánh giá cao nhờ sự nhẹ nhàng, mượt mà và tính thân thiện đối với người sử dụng. Phiên bản mới nhất là OxygenOS 5.1.0 ra mắt cùng với Android Oreo 8.1 hiện đã được cập nhật cho OnePlus 5 và OnePlus 5T.</p>\r\n\r\n<h3><strong>Có ít tính năng, nhưng tất cả đều thiết thực và hữu dụng</strong></h3>\r\n\r\n<p>Hầu hết những chiếc smartphone mà OnePlus tung ra thị trường đều sở hữu cấu hình cực mạnh, xứng đáng với biệt danh “flagship killer” nhờ chạy chip Snapdragon phiên bản mới và bộ nhớ RAM mạnh mẽ vượt trội các đối thủ cùng phân khúc.</p>\r\n\r\n<p>Tuy nhiên,&nbsp;<a href=\"https://fptshop.com.vn/tim-kiem/oneplus/tin-tuc\" target=\"_blank\">OnePlus</a>&nbsp;lại khá bảo thủ trong việc đưa vào smartphone của họ những tính năng mới chưa được thử nghiệm thành công. Thương hiệu này không đi đầu trong việc đưa vào cảm biến vân tay, camera kép hay tính năng nhận diện khuôn mặt lên smartphone. Họ chỉ thực sự đưa một chức năng nào đó lên sản phẩm của mình sau khi đã kiểm nghiệm được tính hữu dụng của chức năng này.</p>\r\n', 'Dieu-gi-khien-oneplus-duy-tri-suc-hut-suot-nhung-nam-qua-1.jpg', 1, '2020-12-02 12:43:30');

-- --------------------------------------------------------

--
-- Table structure for table `ordere`
--

CREATE TABLE `ordere` (
  `id` int(11) NOT NULL,
  `product_id` int(11) DEFAULT NULL,
  `qty` int(11) DEFAULT NULL,
  `name` varchar(255) COLLATE utf8_unicode_ci DEFAULT NULL,
  `price` int(11) DEFAULT NULL,
  `image` varchar(255) COLLATE utf8_unicode_ci DEFAULT NULL,
  `amount` int(11) DEFAULT NULL,
  `transaction_id` int(11) NOT NULL,
  `created_at` timestamp NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `product`
--

CREATE TABLE `product` (
  `id` int(11) NOT NULL,
  `name` varchar(255) DEFAULT NULL,
  `price` int(11) DEFAULT NULL,
  `sale` tinyint(4) DEFAULT NULL,
  `category_id` int(11) DEFAULT NULL,
  `content` text DEFAULT NULL,
  `qty` int(11) DEFAULT NULL,
  `hot` tinyint(4) DEFAULT NULL,
  `kg` int(11) DEFAULT NULL,
  `supplier` varchar(255) DEFAULT NULL,
  `buyed` int(5) DEFAULT NULL,
  `thunbar` varchar(255) DEFAULT NULL,
  `status` tinyint(4) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

--
-- Dumping data for table `product`
--

INSERT INTO `product` (`id`, `name`, `price`, `sale`, `category_id`, `content`, `qty`, `hot`, `kg`, `supplier`, `buyed`, `thunbar`, `status`, `created_at`) VALUES
(7, 'Chuột quang không dây Logitech M170', 279000, 15, 7, 'Kiểu kết nối: Quang&nbsp;\r\n- Chuẩn giao tiếp: 1000Dpi&nbsp;\r\n- Phím chức năng: Dùng cho laptop&nbsp;\r\n- Màu: Đen\r\n', 198, 0, NULL, 'LOGITECH', 1, 'thumb_chuot-quang-khong-day-logitech-m170-8SYTq6.png', 1, '2025-06-07 12:48:49'),
(8, 'Chuột quang không dây Genius NX 7000 (Đen)', 209000, 40, 7, '<p><strong>Công nghệ wireless 2.4Ghz cho khoảng cách lên đến 10m 3 nút:  </strong></p>\r\n\r\n<p><strong>Trái, Phải, Nút giữa với chức năng scroll</strong></p>\r\n\r\n<p><strong>Giao tiếp: đầu thu USB siêu nhỏ Sử dụng 1 pin AA</strong></p>\r\n', 88, 1, 0, 'GENIUS', 0, 'thumb_29162_19732_chuot-quang-khong-day-genius-nx-7000.jpg', 1, '2025-06-07 12:49:41'),
(9, 'Chuột quang không dây Logitech M185 blue', 299000, 50, 7, '<p><strong>Thiết kế thời trang</strong><br />\r\nThiết kế uốn lượn ôm sát vào lòng bàn tay, giúp bạn điều khiển dễ dàng, thoải mái. Bàn làm việc của bạn sẽ thật sự nổi bật với thiết kế vỏ ngoài màu đen viền đỏ đầy cá tính của chuột Logitech M185.</p>\r\n\r\n<p><strong>Sử dụng pin AA</strong><br />\r\nPin AA là loại pin phổ biến mang đến cho chuột Logitech M185 thời gian sử dụng lâu hơn lên đến 12 tháng. Thiết kế bật / tắt và chế độ nghỉ thông minh giúp tiết kiệm năng lượng tối đa.</p>\r\n\r\n<p><strong>Công nghệ kết nối không dây 2.4Ghz</strong><br />\r\nKhông còn vướng bận với cáp nối, thoải mái với mọi thao tác chuột nhờ vào kết nối không dây tiện lợi. Công nghệ kết nối không dây 2.4Ghz giúp đáp ứng nhanh mọi công việc, không gây ngắt quãng hoặc mất tín hiệu đột ngột.</p>\r\n\r\n<p> </p>\r\n\r\n<p> </p>\r\n', 355, 1, 0, 'LOGITECH', 0, 'chuot-T2b8GD.jpg', 1, '2025-06-07 12:50:42'),
(15, ' Cáp Type C - Type C 2m Xmobile DR-T11', 320000, 10, 24, '<ul>\r\n	<li>\r\n	<p><strong>Công nghệ/Tiện ích:</strong></p>\r\n\r\n	<p>Hỗ trợ sạc nhanh</p>\r\n	</li>\r\n	<li>\r\n	<p><strong>Chức năng:</strong></p>\r\n\r\n	<p>Sạc</p>\r\n	</li>\r\n	<li>\r\n	<p><strong>Đầu vào:</strong></p>\r\n\r\n	<p>USB Type-C</p>\r\n	</li>\r\n	<li>\r\n	<p><strong>Đầu ra:</strong></p>\r\n\r\n	<p>Type C: 5V - 3A, 9V - 2A, 12V - 3A, 15V - 3A, 20V - 3A (Max 60 W)</p>\r\n	</li>\r\n	<li>\r\n	<p><strong>Độ dài dây:</strong></p>\r\n\r\n	<p>2 m</p>\r\n	</li>\r\n	<li>\r\n	<p><strong>Công suất tối đa:</strong></p>\r\n\r\n	<p>60 W</p>\r\n	</li>\r\n	<li>\r\n	<p><strong>Sản xuất tại:</strong></p>\r\n\r\n	<p>Trung Quốc</p>\r\n	</li>\r\n</ul>\r\n', 45, 0, 0, 'Apple', NULL, 'cap-type-c-type-c-2m-xmobile-dr-t11-1-750x500.jpg', 1, '2025-07-10 06:22:49'),
(16, 'Cáp Type C - Lightning MFI 1m Ugreen US532 90493', 35000, 12, 24, '<ul>\r\n	<li>\r\n	<p><strong>C&ocirc;ng nghệ/Tiện &iacute;ch:</strong></p>\r\n\r\n	<p>Hỗ trợ sạc nhanh</p>\r\n	</li>\r\n	<li>\r\n	<p><strong>Chức năng:</strong></p>\r\n\r\n	<p>SạcTruyền dữ liệu</p>\r\n	</li>\r\n	<li>\r\n	<p><strong>Đầu v&agrave;o:</strong></p>\r\n\r\n	<p>USB Type-C</p>\r\n	</li>\r\n	<li>\r\n	<p><strong>Đầu ra:</strong></p>\r\n\r\n	<p>Lightning: 60 W</p>\r\n	</li>\r\n	<li>\r\n	<p><strong>Độ d&agrave;i d&acirc;y:</strong></p>\r\n\r\n	<p>1 m</p>\r\n	</li>\r\n	<li>\r\n	<p><strong>C&ocirc;ng suất tối đa:</strong></p>\r\n\r\n	<p>60 W</p>\r\n	</li>\r\n	<li>\r\n	<p><strong>Sản xuất tại:</strong></p>\r\n\r\n	<p>Trung Quốc</p>\r\n	</li>\r\n</ul>\r\n', 123, 0, NULL, 'Apple', NULL, 'cap-type-c-lightning-mfi-1m-ugreen-us532-90493-1-638678051073087522-750x500.jpg', 1, '2025-07-10 06:26:20'),
(17, 'Cáp Type C 1m Xmobile DR-T10', 150000, 10, 24, '<ul>\r\n	<li>\r\n	<p><strong>Chức năng:</strong></p>\r\n\r\n	<p>SạcTruyền dữ liệu</p>\r\n	</li>\r\n	<li>\r\n	<p><strong>Đầu v&agrave;o:</strong></p>\r\n\r\n	<p>USB Type-A</p>\r\n	</li>\r\n	<li>\r\n	<p><strong>Đầu ra:</strong></p>\r\n\r\n	<p>Type C: 5V - 3A</p>\r\n	</li>\r\n	<li>\r\n	<p><strong>Độ d&agrave;i d&acirc;y:</strong></p>\r\n\r\n	<p>1 m</p>\r\n	</li>\r\n	<li>\r\n	<p><strong>C&ocirc;ng suất tối đa:</strong></p>\r\n\r\n	<p>15 W</p>\r\n	</li>\r\n	<li>\r\n	<p><strong>Sản xuất tại:</strong></p>\r\n\r\n	<p>Trung Quốc</p>\r\n	</li>\r\n</ul>\r\n', 234, 0, NULL, 'X mobile', NULL, 'cap-type-c-1m-xmobile-dr-t10-1-750x500.jpg', 1, '2025-07-10 06:57:48'),
(18, 'Cáp Type C - Type C 1m Anker Zolo A8060', 235000, 5, 24, '<ul>\r\n	<li>\r\n	<p><strong>C&ocirc;ng nghệ/Tiện &iacute;ch:</strong></p>\r\n\r\n	<p>Hỗ trợ sạc nhanh</p>\r\n	</li>\r\n	<li>\r\n	<p><strong>Chức năng:</strong></p>\r\n\r\n	<p>Sạc</p>\r\n	</li>\r\n	<li>\r\n	<p><strong>Đầu v&agrave;o:</strong></p>\r\n\r\n	<p>USB Type-C</p>\r\n	</li>\r\n	<li>\r\n	<p><strong>Đầu ra:</strong></p>\r\n\r\n	<p>Type C: 240W (Max)</p>\r\n	</li>\r\n	<li>\r\n	<p><strong>Độ d&agrave;i d&acirc;y:</strong></p>\r\n\r\n	<p>1 m</p>\r\n	</li>\r\n	<li>\r\n	<p><strong>C&ocirc;ng suất tối đa:</strong></p>\r\n\r\n	<p>240 W</p>\r\n	</li>\r\n	<li>\r\n	<p><strong>Sản xuất tại:</strong></p>\r\n\r\n	<p>Trung Quốc</p>\r\n	</li>\r\n</ul>\r\n', 230, 0, NULL, 'Anker', 1, 'cap-type-c-type-c-240w-1m-anker-zolo-a8060-1-638796487420611880-750x500.jpg', 1, '2025-07-10 07:00:39'),
(19, 'Cáp Micro USB 1m eValu LTM-01', 150000, 7, 27, '<ul>\r\n	<li>\r\n	<p><strong>Chức năng:</strong></p>\r\n\r\n	<p>SạcTruyền dữ liệu</p>\r\n	</li>\r\n	<li>\r\n	<p><strong>Đầu v&agrave;o:</strong></p>\r\n\r\n	<p>USB Type-A</p>\r\n	</li>\r\n	<li>\r\n	<p><strong>Đầu ra:</strong></p>\r\n\r\n	<p>Micro USB: 5V - 2.1A (Max 10.5W)</p>\r\n	</li>\r\n	<li>\r\n	<p><strong>Độ d&agrave;i d&acirc;y:</strong></p>\r\n\r\n	<p>1 m</p>\r\n	</li>\r\n	<li>\r\n	<p><strong>C&ocirc;ng suất tối đa:</strong></p>\r\n\r\n	<p>10.5 W</p>\r\n	</li>\r\n	<li>\r\n	<p><strong>Sản xuất tại:</strong></p>\r\n\r\n	<p>Trung Quốc</p>\r\n	</li>\r\n</ul>\r\n', 165, 0, NULL, 'eValu', 0, 'cap-micro-1m-evalu-ltm-01-do-den-xam-1-750x500.jpg', 1, '2025-07-10 07:10:00'),
(21, 'Chuột Không dây DareU LM106G', 340000, 11, 7, '<ul>\r\n	<li>\r\n	<p>macOS (MacBook, iMac)Windows</p>\r\n	</li>\r\n	<li>\r\n	<p><a href=\"https://www.thegioididong.com/hoi-dap/tim-hieu-dpi-chuot-may-tinh-la-gi-980986\" target=\"_blank\">Độ ph&acirc;n giải tối đa:</a></p>\r\n\r\n	<p>1200 DPI</p>\r\n	</li>\r\n	<li>\r\n	<p><strong>C&aacute;ch kết nối:</strong></p>\r\n\r\n	<p>Đầu thu USB Receiver</p>\r\n	</li>\r\n	<li>\r\n	<p><strong>Độ d&agrave;i d&acirc;y/Khoảng c&aacute;ch kết nối:</strong></p>\r\n\r\n	<p>10 m</p>\r\n	</li>\r\n	<li>\r\n	<p><strong>Ứng dụng điều khiển:</strong></p>\r\n\r\n	<p>H&atilde;ng kh&ocirc;ng c&ocirc;ng bố</p>\r\n	</li>\r\n	<li>\r\n	<p><strong>Loại pin:</strong></p>\r\n\r\n	<p>1 vi&ecirc;n pin AA</p>\r\n	</li>\r\n	<li>\r\n	<p><strong>Thời gian:</strong></p>\r\n\r\n	<p>D&ugrave;ng H&atilde;ng kh&ocirc;ng c&ocirc;ng bố</p>\r\n	</li>\r\n	<li>\r\n	<p><strong>Khối lượng:</strong></p>\r\n\r\n	<p>65 g</p>\r\n	</li>\r\n	<li>\r\n	<p><strong>Thương hiệu của:</strong></p>\r\n\r\n	<p>Trung Quốc</p>\r\n	</li>\r\n	<li>\r\n	<p><strong>Sản xuất tại:</strong></p>\r\n\r\n	<p>Trung Quốc</p>\r\n	</li>\r\n</ul>\r\n', 435, 0, NULL, 'DareU', NULL, 'chuot-khong-day-dareu-lm106g-1-750x500.jpg', 1, '2025-07-10 07:13:17'),
(22, 'Bàn Phím Bluetooth Dareu LK160D', 320000, 15, 25, '<ul>\r\n	<li>\r\n	<p><strong>Tương th&iacute;ch:</strong></p>\r\n\r\n	<p>WindowsMobilemacOS</p>\r\n	</li>\r\n	<li>\r\n	<p><strong>C&aacute;ch kết nối:</strong></p>\r\n\r\n	<p>USB Receiver (đầu thu USB)BluetoothD&acirc;y</p>\r\n	</li>\r\n	<li>\r\n	<p><strong>Độ d&agrave;i d&acirc;y / Khoảng c&aacute;ch kết nối:</strong></p>\r\n\r\n	<p>10 m</p>\r\n	</li>\r\n	<li>\r\n	<p><strong>Loại switch:</strong></p>\r\n\r\n	<p>Scissior</p>\r\n	</li>\r\n	<li>\r\n	<p><strong>Kiểu b&agrave;n ph&iacute;m:</strong></p>\r\n\r\n	<p>Tenkeyless (R&uacute;t gọn)</p>\r\n	</li>\r\n	<li>\r\n	<p><strong>Số ph&iacute;m:</strong></p>\r\n\r\n	<p>86 Ph&iacute;m</p>\r\n	</li>\r\n	<li>\r\n	<p><strong>Chất liệu keycaps:</strong></p>\r\n\r\n	<p>ABS</p>\r\n	</li>\r\n	<li>\r\n	<p><strong>Cổng sạc:</strong></p>\r\n\r\n	<p>USB Type-C</p>\r\n	</li>\r\n	<li>\r\n	<p><strong>Thời gian sạc đầy:</strong></p>\r\n\r\n	<p>2 giờ</p>\r\n	</li>\r\n	<li>\r\n	<p><strong>Thời gian sử dụng:</strong></p>\r\n\r\n	<p>175 giờ</p>\r\n	</li>\r\n	<li>\r\n	<p><strong>Phần mềm hỗ trợ:</strong></p>\r\n\r\n	<p>DareU</p>\r\n	</li>\r\n	<li>\r\n	<p><strong>K&iacute;ch thước:</strong></p>\r\n\r\n	<p>D&agrave;i 31.3 cm - Rộng 11.8 cm - Cao 2.6 cm - Nặng 398 &plusmn; 50g</p>\r\n	</li>\r\n	<li>\r\n	<p><strong>Sản xuất tại:</strong></p>\r\n\r\n	<p>Trung Quốc</p>\r\n	</li>\r\n</ul>\r\n', 654, 0, NULL, 'DareU', NULL, 'ban-phim-bluetooth-dareu-lk160d-1-638870509325357250-750x500.jpg', 1, '2025-07-10 07:15:14'),
(23, 'Bàn Phím Cơ Bluetooth Dareu EK87 Pro', 1110000, 15, 25, '<ul>\r\n	<li>\r\n	<p><strong>Tương th&iacute;ch:</strong></p>\r\n\r\n	<p>WindowsMobilemacOS</p>\r\n	</li>\r\n	<li>\r\n	<p><strong>C&aacute;ch kết nối:</strong></p>\r\n\r\n	<p>USB Receiver (đầu thu USB)BluetoothD&acirc;y</p>\r\n	</li>\r\n	<li>\r\n	<p><strong>Độ d&agrave;i d&acirc;y / Khoảng c&aacute;ch kết nối:</strong></p>\r\n\r\n	<p>1.8 m</p>\r\n	</li>\r\n	<li>\r\n	<p><strong>Loại switch:</strong></p>\r\n\r\n	<p>DareU Cloud switch</p>\r\n	</li>\r\n	<li>\r\n	<p><strong>Kiểu b&agrave;n ph&iacute;m:</strong></p>\r\n\r\n	<p>Tenkeyless (R&uacute;t gọn)</p>\r\n	</li>\r\n	<li>\r\n	<p><strong>Số ph&iacute;m:</strong></p>\r\n\r\n	<p>87 Ph&iacute;m</p>\r\n	</li>\r\n	<li>\r\n	<p><strong>Chất liệu keycaps :</strong></p>\r\n\r\n	<p>PBT</p>\r\n	</li>\r\n	<li>\r\n	<p><strong>C&aacute;c ph&iacute;m đặc biệt :</strong></p>\r\n\r\n	<p>Con lăn &acirc;m lượng</p>\r\n	</li>\r\n	<li>\r\n	<p><strong>Đ&egrave;n LED:</strong></p>\r\n\r\n	<p>RGB</p>\r\n	</li>\r\n	<li>\r\n	<p><strong>Cổng sạc:</strong></p>\r\n\r\n	<p>USB Type-C</p>\r\n	</li>\r\n	<li>\r\n	<p><strong>Thời gian sạc đầy:</strong></p>\r\n\r\n	<p>6 giờ</p>\r\n	</li>\r\n	<li>\r\n	<p><strong>Thời gian sử dụng:</strong></p>\r\n\r\n	<p>20 giờ (Bật đ&egrave;n nền) - 160 giờ (Kh&ocirc;ng bật đ&egrave;n nền)</p>\r\n	</li>\r\n	<li>\r\n	<p><strong>Phần mềm hỗ trợ :</strong></p>\r\n\r\n	<p>DareU</p>\r\n	</li>\r\n	<li>\r\n	<p><strong>K&iacute;ch thước:</strong></p>\r\n\r\n	<p>D&agrave;i 36.4 cm - Rộng 13.6 cm - Cao 4.1 cm - Nặng 740 &plusmn; 10 g</p>\r\n	</li>\r\n	<li>\r\n	<p><strong>Sản xuất tại:</strong></p>\r\n\r\n	<p>Trung Quốc</p>\r\n	</li>\r\n</ul>\r\n', 324, 0, NULL, 'DareU', NULL, 'ban-phim-co-bluetooth-dareu-ek87-pro-den-1-638846439500267320-750x500.jpg', 1, '2025-07-10 07:16:57'),
(24, 'Bàn Phím Bluetooth Logitech MX Keys Mini', 850000, 12, 25, '<ul>\r\n	<li>\r\n	<p><strong>Tương th&iacute;ch:</strong></p>\r\n\r\n	<p>Windows 10 trở l&ecirc;nmacOS 10.15 trở l&ecirc;niPadOS 14 trở l&ecirc;niOS 14 trở l&ecirc;nAndroid 8.0 trở l&ecirc;nChrome OSLinux</p>\r\n	</li>\r\n	<li>\r\n	<p><strong>C&aacute;ch kết nối:</strong></p>\r\n\r\n	<p>BluetoothLogi Bolt</p>\r\n	</li>\r\n	<li>\r\n	<p><strong>Độ d&agrave;i d&acirc;y / Khoảng c&aacute;ch kết nối:</strong></p>\r\n\r\n	<p>10 m</p>\r\n	</li>\r\n	<li>\r\n	<p><strong>Kiểu b&agrave;n ph&iacute;m:</strong></p>\r\n\r\n	<p>Mini size</p>\r\n	</li>\r\n	<li>\r\n	<p><strong>Số ph&iacute;m:</strong></p>\r\n\r\n	<p>79 Ph&iacute;m</p>\r\n	</li>\r\n	<li>\r\n	<p><strong>Chất liệu keycaps:</strong></p>\r\n\r\n	<p>H&atilde;ng kh&ocirc;ng c&ocirc;ng bố</p>\r\n	</li>\r\n	<li>\r\n	<p><strong>Đ&egrave;n LED:</strong></p>\r\n\r\n	<p>C&oacute;</p>\r\n	</li>\r\n	<li>\r\n	<p><strong>Cổng sạc:</strong></p>\r\n\r\n	<p>USB Type-C</p>\r\n	</li>\r\n	<li>\r\n	<p><strong>Thời gian sạc đầy:</strong></p>\r\n\r\n	<p>H&atilde;ng kh&ocirc;ng c&ocirc;ng bố</p>\r\n	</li>\r\n	<li>\r\n	<p><strong>Thời gian sử dụng:</strong></p>\r\n\r\n	<p>5 th&aacute;ng (Kh&ocirc;ng bật đ&egrave;n nền)</p>\r\n	</li>\r\n	<li>\r\n	<p><strong>Phần mềm hỗ trợ:</strong></p>\r\n\r\n	<p>Logi Options +</p>\r\n	</li>\r\n	<li>\r\n	<p><strong>K&iacute;ch thước:</strong></p>\r\n\r\n	<p>D&agrave;i 29.599 cm - Rộng 13.195 cm - Cao 2.097 cm - Nặng 506.4 g</p>\r\n	</li>\r\n	<li>\r\n	<p><strong>Sản xuất tại:</strong></p>\r\n\r\n	<p>Trung Quốc</p>\r\n	</li>\r\n	<li>\r\n	<p><strong>Thương hiệu của:</strong></p>\r\n\r\n	<p>Thụy Sỹ</p>\r\n	</li>\r\n</ul>\r\n', 213, 0, NULL, 'Logitech', NULL, 'ban-phim-bluetooth-logitech-mx-keys-mini-hong-1-638848223787773342-750x500.jpg', 1, '2025-07-10 07:18:25'),
(26, 'Bàn Phím Bluetooth Logitech Wave Keys Ergonomic', 1150000, 15, 25, '<ul>\r\n	<li>\r\n	<p><strong>Tương th&iacute;ch:</strong></p>\r\n\r\n	<p>Windows 10 trở l&ecirc;nmacOS 11 trở l&ecirc;niPadOS 14 trở l&ecirc;nAndroid 9.0 trở l&ecirc;niOSChrome OSLinux</p>\r\n	</li>\r\n	<li>\r\n	<p><strong>C&aacute;ch kết nối:</strong></p>\r\n\r\n	<p>BluetoothLogi Bolt</p>\r\n	</li>\r\n	<li>\r\n	<p><strong>Độ d&agrave;i d&acirc;y / Khoảng c&aacute;ch kết nối:</strong></p>\r\n\r\n	<p>10 m</p>\r\n	</li>\r\n	<li>\r\n	<p><strong>Kiểu b&agrave;n ph&iacute;m:</strong></p>\r\n\r\n	<p>Full size</p>\r\n	</li>\r\n	<li>\r\n	<p><strong>Số ph&iacute;m:</strong></p>\r\n\r\n	<p>101 Ph&iacute;m</p>\r\n	</li>\r\n	<li>\r\n	<p><strong>Chất liệu keycaps:</strong></p>\r\n\r\n	<p>H&atilde;ng kh&ocirc;ng c&ocirc;ng bố</p>\r\n	</li>\r\n	<li>\r\n	<p><strong>Pin:</strong></p>\r\n\r\n	<p>2 pin AAA</p>\r\n	</li>\r\n	<li>\r\n	<p><strong>Phần mềm hỗ trợ:</strong></p>\r\n\r\n	<p>Logi Options +</p>\r\n	</li>\r\n	<li>\r\n	<p><strong>K&iacute;ch thước:</strong></p>\r\n\r\n	<p>D&agrave;i 37.5 cm - Rộng 21.8 cm - Cao 3.9 cm - Nặng 750 g</p>\r\n	</li>\r\n	<li>\r\n	<p><strong>Sản xuất tại:</strong></p>\r\n\r\n	<p>Trung Quốc</p>\r\n	</li>\r\n	<li>\r\n	<p><strong>Thương hiệu của:</strong></p>\r\n\r\n	<p>Thụy Sỹ</p>\r\n	</li>\r\n</ul>\r\n', 324, 0, NULL, 'Logitech', NULL, 'ban-phim-bluetooth-logitech-wave-keys-ergonomic-trang-1-638847410523562014-750x500.jpg', 1, '2025-07-10 07:21:24'),
(27, 'Tai nghe Bluetooth Chụp tai Sony WH1000XM6', 1199000, 15, 26, '<ul>\r\n	<li>Thời gian tai nghe:\r\n	<p>D&ugrave;ng 40 giờ (khi tắt ANC) - Sạc 3.5 giờ</p>\r\n	</li>\r\n	<li>Cổng sạc:\r\n	<p>Type-C</p>\r\n	</li>\r\n	<li>C&ocirc;ng nghệ &acirc;m thanh:\r\n	<p>Hi-Res Audio</p>\r\n	&nbsp;\r\n\r\n	<p>Equalizer</p>\r\n	&nbsp;\r\n\r\n	<p>DSEE</p>\r\n	&nbsp;\r\n\r\n	<p>Active Noise Cancellation</p>\r\n	&nbsp;\r\n\r\n	<p>360 Reality Audio</p>\r\n	</li>\r\n	<li>Tương th&iacute;ch:\r\n	<p>PS5</p>\r\n	&nbsp;\r\n\r\n	<p>macOS</p>\r\n	&nbsp;\r\n\r\n	<p>ChromeOS</p>\r\n	&nbsp;\r\n\r\n	<p>Android, iOS, Windows</p>\r\n	</li>\r\n	<li>Ứng dụng kết nối:\r\n	<p>Sound connect</p>\r\n	</li>\r\n	<li>Tiện &iacute;ch:\r\n	<p>Tương th&iacute;ch trợ l&yacute; ảo</p>\r\n	&nbsp;\r\n\r\n	<p>Sạc nhanh</p>\r\n	&nbsp;\r\n\r\n	<p>Micro chống ồn, lọc gi&oacute;</p>\r\n	&nbsp;\r\n\r\n	<p>C&oacute; mic thoại</p>\r\n	</li>\r\n	<li>Hỗ trợ kết nối:\r\n	<p>Bluetooth 5.3</p>\r\n	</li>\r\n	<li>Điều khiển bằng:\r\n	<p>Ph&iacute;m nhấn</p>\r\n\r\n	<p>Cảm ứng</p>\r\n	</li>\r\n</ul>\r\n', 125, 0, NULL, 'Sony', NULL, '55c0f326bb3b21dc7086ed32618db33e.png', 1, '2025-07-10 07:23:58'),
(28, 'Tai nghe Bluetooth truyền âm thanh qua không khí Havit Hakii Light', 340000, 13, 26, '<ul>\r\n	<li>\r\n	<p><strong>Thời lượng pin tai nghe:</strong></p>\r\n\r\n	<p>D&ugrave;ng 12 giờ - Sạc 1.5 giờ</p>\r\n	</li>\r\n	<li>\r\n	<p><strong>Cổng sạc:</strong></p>\r\n\r\n	<p>Type-C</p>\r\n	</li>\r\n	<li>\r\n	<p><strong>C&ocirc;ng nghệ &acirc;m thanh:</strong></p>\r\n\r\n	<p>Anti Sound Leakage360 Surround SoundDriver 16 mm</p>\r\n	</li>\r\n	<li>\r\n	<p><strong>Tương th&iacute;ch:</strong></p>\r\n\r\n	<p>macOSAndroid, iOS, Windows</p>\r\n	</li>\r\n	<li>\r\n	<p><strong>Tiện &iacute;ch:</strong></p>\r\n\r\n	<p>T&iacute;ch hợp bộ nhớ trong 32 GBC&oacute; đ&egrave;n ph&aacute;t s&aacute;ng để hoạt động thể dục v&agrave;o buổi tốiChống nước IPX5C&oacute; mic thoạiSạc nhanhTương th&iacute;ch trợ l&yacute; ảo</p>\r\n	</li>\r\n	<li>\r\n	<p><strong>Kết nối c&ugrave;ng l&uacute;c:</strong></p>\r\n\r\n	<p>1 thiết bị</p>\r\n	</li>\r\n	<li>\r\n	<p><strong>C&ocirc;ng nghệ kết nối:</strong></p>\r\n\r\n	<p>Bluetooth 5.3</p>\r\n	</li>\r\n	<li>\r\n	<p><strong>Điều khiển:</strong></p>\r\n\r\n	<p>Ph&iacute;m nhấn</p>\r\n	</li>\r\n	<li>\r\n	<p><strong>Ph&iacute;m điều khiển:</strong></p>\r\n\r\n	<p>Từ chối cuộc gọiTăng/giảm &acirc;m lượngPh&aacute;t/dừng chơi nhạcChuyển b&agrave;i h&aacute;tBật trợ l&iacute; ảoChuyển chế độNhận/Ngắt cuộc gọiBật/tắt nguồn</p>\r\n	</li>\r\n	<li>\r\n	<p><strong>K&iacute;ch thước:</strong></p>\r\n\r\n	<p>D&agrave;i 10 cm - Rộng 2 cm - Cao 13 cm</p>\r\n	</li>\r\n	<li>\r\n	<p><strong>Khối lượng:</strong></p>\r\n\r\n	<p>24 g</p>\r\n	</li>\r\n	<li>\r\n	<p><strong>Thương hiệu của:</strong></p>\r\n\r\n	<p>Trung Quốc</p>\r\n	</li>\r\n	<li>\r\n	<p><strong>Sản xuất tại:</strong></p>\r\n\r\n	<p>Trung Quốc</p>\r\n	</li>\r\n</ul>\r\n', 324, 0, NULL, 'HAVIT', NULL, 'tai-nghe-bluetooth-truyen-am-thanh-qua-xuong-havit-hakii-light-note-638700520271232399.jpg', 1, '2025-07-10 07:26:46'),
(29, 'Tai nghe Bluetooth True Wireless JBL Wave Beam 2', 324000, 8, 26, '<ul>\r\n	<li>\r\n	<p><strong>Thời lượng pin tai nghe:</strong></p>\r\n\r\n	<p>D&ugrave;ng 10 giờ - Sạc 2 giờ</p>\r\n	</li>\r\n	<li>\r\n	<p><strong>Thời lượng pin hộp sạc:</strong></p>\r\n\r\n	<p>D&ugrave;ng 40 giờ - Sạc 2 giờ</p>\r\n	</li>\r\n	<li>\r\n	<p><strong>Cổng sạc:</strong></p>\r\n\r\n	<p>Type-C</p>\r\n	</li>\r\n	<li>\r\n	<p><strong>C&ocirc;ng nghệ &acirc;m thanh:</strong></p>\r\n\r\n	<p>Driver 8 mmSmart AmbientJBL Pure Bass Sound<a href=\"https://www.thegioididong.com/hoi-dap/cac-cong-nghe-am-thanh-tren-tai-nghe-apple-1241387#anc\" target=\"_blank\">Active Noise Cancellation</a></p>\r\n	</li>\r\n	<li>\r\n	<p><strong>Tương th&iacute;ch:</strong></p>\r\n\r\n	<p>macOSAndroid, iOS, Windows</p>\r\n	</li>\r\n	<li>\r\n	<p><strong>Ứng dụng kết nối:</strong></p>\r\n\r\n	<p>JBL Headphones</p>\r\n	</li>\r\n	<li>\r\n	<p><strong>Tiện &iacute;ch:</strong></p>\r\n\r\n	<p>Voice Aware4 Micro chống ồnChống nước &amp; bụi IP54Sạc nhanh</p>\r\n	</li>\r\n	<li>\r\n	<p><strong>Kết nối c&ugrave;ng l&uacute;c:</strong></p>\r\n\r\n	<p>2 thiết bị</p>\r\n	</li>\r\n	<li>\r\n	<p><strong>C&ocirc;ng nghệ kết nối:</strong></p>\r\n\r\n	<p>Bluetooth 5.3</p>\r\n	</li>\r\n	<li>\r\n	<p><strong>Điều khiển:</strong></p>\r\n\r\n	<p>Cảm ứng chạm</p>\r\n	</li>\r\n	<li>\r\n	<p><strong>Ph&iacute;m điều khiển:</strong></p>\r\n\r\n	<p>Ph&aacute;t/dừng chơi nhạcChuyển b&agrave;i h&aacute;tBật trợ l&iacute; ảoNhận/Ngắt cuộc gọi</p>\r\n	</li>\r\n	<li>\r\n	<p><strong>K&iacute;ch thước:</strong></p>\r\n\r\n	<p>D&agrave;i 3.3 cm - Rộng 2.4 cm - Cao 2.1 cm</p>\r\n	</li>\r\n	<li>\r\n	<p><strong>Khối lượng:</strong></p>\r\n\r\n	<p>4.3 g</p>\r\n	</li>\r\n	<li>\r\n	<p><strong>Thương hiệu của:</strong></p>\r\n\r\n	<p>Mỹ</p>\r\n	</li>\r\n	<li>\r\n	<p><strong>Sản xuất tại:</strong></p>\r\n\r\n	<p>Trung Quốc</p>\r\n	</li>\r\n</ul>\r\n', 455, 0, NULL, 'JBL', NULL, 'tai-nghe-tws-jbl-wave-beam-2-den-2-638682176202702253-750x500.jpg', 1, '2025-07-10 07:29:21'),
(30, 'Tai nghe Bluetooth Open-Ear True Wireless AVA+ FreeGo OWS04', 433000, 12, 26, '<ul>\r\n	<li>\r\n	<p><strong>Thời lượng pin tai nghe:</strong></p>\r\n\r\n	<p>D&ugrave;ng 6 giờ - Sạc 1.5 giờ</p>\r\n	</li>\r\n	<li>\r\n	<p><strong>Thời lượng pin hộp sạc:</strong></p>\r\n\r\n	<p>D&ugrave;ng 28 giờ - Sạc 1.5 giờ</p>\r\n	</li>\r\n	<li>\r\n	<p><strong>Cổng sạc:</strong></p>\r\n\r\n	<p>Type-C</p>\r\n	</li>\r\n	<li>\r\n	<p><strong>Tương th&iacute;ch:</strong></p>\r\n\r\n	<p>macOSAndroid, iOS, Windows</p>\r\n	</li>\r\n	<li>\r\n	<p><strong>Tiện &iacute;ch:</strong></p>\r\n\r\n	<p>Chống nước IPX4Game ModeC&oacute; mic thoạiTương th&iacute;ch trợ l&yacute; ảo</p>\r\n	</li>\r\n	<li>\r\n	<p><strong>Kết nối c&ugrave;ng l&uacute;c:</strong></p>\r\n\r\n	<p>1 thiết bị</p>\r\n	</li>\r\n	<li>\r\n	<p><strong>C&ocirc;ng nghệ kết nối:</strong></p>\r\n\r\n	<p>Bluetooth 5.4</p>\r\n	</li>\r\n	<li>\r\n	<p><strong>Điều khiển:</strong></p>\r\n\r\n	<p>Cảm ứng</p>\r\n	</li>\r\n	<li>\r\n	<p><strong>Ph&iacute;m điều khiển:</strong></p>\r\n\r\n	<p>Từ chối cuộc gọiTăng/giảm &acirc;m lượngPh&aacute;t/dừng chơi nhạcChuyển b&agrave;i h&aacute;tBật trợ l&iacute; ảoBật/tắt game modeNhận/Ngắt cuộc gọi</p>\r\n	</li>\r\n	<li>\r\n	<p><strong>K&iacute;ch thước:</strong></p>\r\n\r\n	<p>D&agrave;i 4.4 cm - Rộng 3.9 cm - Cao 1.5 cm</p>\r\n	</li>\r\n	<li>\r\n	<p><strong>Khối lượng:</strong></p>\r\n\r\n	<p>7 g</p>\r\n	</li>\r\n	<li>\r\n	<p><strong>Thương hiệu của:</strong></p>\r\n\r\n	<p>Thế Giới Di Động</p>\r\n	</li>\r\n	<li>\r\n	<p><strong>Sản xuất tại:</strong></p>\r\n\r\n	<p>Trung Quốc</p>\r\n	</li>\r\n</ul>\r\n', 326, 0, NULL, 'AVA+', NULL, 'tai-nghe-bluetooth-open-ear-true-wireless-ava-freego-ows04-be-3-638629461535849722-750x500.jpg', 1, '2025-07-10 07:31:07'),
(31, 'Tai nghe Bluetooth True Wireless Baseus Bowie E20', 320000, 17, 26, '<ul>\r\n	<li>\r\n	<p><strong>Thời lượng pin tai nghe:</strong></p>\r\n\r\n	<p>D&ugrave;ng 5 giờ - Sạc 1.5 giờ</p>\r\n	</li>\r\n	<li>\r\n	<p><strong>Thời lượng pin hộp sạc:</strong></p>\r\n\r\n	<p>D&ugrave;ng 33 giờ - Sạc 1.5 giờ</p>\r\n	</li>\r\n	<li>\r\n	<p><strong>Cổng sạc:</strong></p>\r\n\r\n	<p>Type-C</p>\r\n	</li>\r\n	<li>\r\n	<p><strong>C&ocirc;ng nghệ &acirc;m thanh:</strong></p>\r\n\r\n	<p>C&ocirc;ng nghệ ENCKhử tiếng ồn DNN</p>\r\n	</li>\r\n	<li>\r\n	<p><strong>Tương th&iacute;ch:</strong></p>\r\n\r\n	<p>macOSAndroid, iOS, Windows</p>\r\n	</li>\r\n	<li>\r\n	<p><strong>Tiện &iacute;ch:</strong></p>\r\n\r\n	<p>Chống nước IPX5C&oacute; mic thoạiSạc nhanhKhử ồn cuộc gọi</p>\r\n	</li>\r\n	<li>\r\n	<p><strong>Kết nối c&ugrave;ng l&uacute;c:</strong></p>\r\n\r\n	<p>1 thiết bị</p>\r\n	</li>\r\n	<li>\r\n	<p><strong>C&ocirc;ng nghệ kết nối:</strong></p>\r\n\r\n	<p>Bluetooth 5.3</p>\r\n	</li>\r\n	<li>\r\n	<p><strong>Điều khiển:</strong></p>\r\n\r\n	<p>Cảm ứng chạm</p>\r\n	</li>\r\n	<li>\r\n	<p><strong>Ph&iacute;m điều khiển:</strong></p>\r\n\r\n	<p>Từ chối cuộc gọiPh&aacute;t/dừng chơi nhạcChuyển b&agrave;i h&aacute;tBật trợ l&iacute; ảoNhận/Ngắt cuộc gọi</p>\r\n	</li>\r\n	<li>\r\n	<p><strong>K&iacute;ch thước:</strong></p>\r\n\r\n	<p>D&agrave;i 3 cm - Rộng 2.2 cm - Cao 2.295 cm</p>\r\n	</li>\r\n	<li>\r\n	<p><strong>Khối lượng:</strong></p>\r\n\r\n	<p>4.1 g</p>\r\n	</li>\r\n	<li>\r\n	<p><strong>Thương hiệu của:</strong></p>\r\n\r\n	<p>Trung Quốc</p>\r\n	</li>\r\n	<li>\r\n	<p><strong>Sản xuất tại:</strong></p>\r\n\r\n	<p>Trung Quốc</p>\r\n	</li>\r\n</ul>\r\n', 320, 0, NULL, 'Baseus', 1, 'tai-nghe-bluetooth-true-wireless-baseus-bowie-e20-trang-4-750x500.jpg', 1, '2025-07-10 07:32:13'),
(32, 'Webcam 1080p A4Tech PK-910H Đen', 1200000, 5, 28, '<p>Đặc điểm nổi bật</p>\r\n\r\n<ul>\r\n	<li>Thiết kế Compact tiện lợi, dễ sử dụng.</li>\r\n	<li>Độ ph&acirc;n giải&nbsp;<strong>Ful HD 1080p.</strong></li>\r\n	<li>G&oacute;c ống k&iacute;nh&nbsp;<strong>70 độ</strong>, xoay ngang&nbsp;<strong>360 độ.</strong></li>\r\n	<li>Micro đơn kỹ thuật số&nbsp;<strong>khử ồn.</strong></li>\r\n	<li>Kết nối qua&nbsp;<strong>USB.</strong></li>\r\n	<li>Tương th&iacute;ch nhiều hệ điều h&agrave;nh.</li>\r\n</ul>\r\n', 65, 0, NULL, 'A4tech', NULL, 'pk910h_5-700x467.jpg', 1, '2025-07-10 07:42:26'),
(33, 'Webcam 480P A4Tech PK-635G', 14599999, 15, 28, '<ul>\r\n	<li>Kiểu d&aacute;ng đơn giản, dễ đặt ở nhiều vị tr&iacute;.&nbsp;</li>\r\n	<li>Ống k&iacute;nh phủ lớp chống ch&oacute;i,&nbsp;độ ph&acirc;n giải&nbsp;<strong>480p&nbsp;</strong>cho h&igrave;nh ảnh kh&ocirc;ng bị phản chiếu, sắc n&eacute;t.&nbsp;</li>\r\n	<li>Webcam xoay&nbsp;<strong>360 độ</strong>, g&oacute;c nh&igrave;n&nbsp;<strong>52 độ&nbsp;</strong>cho tầm quay rộng.&nbsp;</li>\r\n	<li>Truyền video chất lượng, mượt đẹp với tốc độ khung h&igrave;nh&nbsp;<strong>30 fps</strong>, t&iacute;nh năng Intelligent Multisampling.</li>\r\n	<li>Đ&agrave;m thoại 2 chiều thuận lợi với mic t&iacute;ch hợp.&nbsp;</li>\r\n	<li>L&agrave;m việc được với hệ điều h&agrave;nh&nbsp;<strong>Windows 10/8.1/8/7</strong>.</li>\r\n</ul>\r\n', 100, 0, NULL, 'A4tech', NULL, 'webcam-480p-a4tech-pk-635g-bac-2-750x500.jpg', 1, '2025-07-10 07:43:41'),
(34, 'Webcam 480P A4Tech PK-710G', 11999999, 15, 28, '<ul>\r\n	<li>Thiết kế Compact tiện lợi, dễ lắp đặt.</li>\r\n	<li>Độ ph&acirc;n giải&nbsp;<strong>480p, 30 FPS.</strong></li>\r\n	<li>G&oacute;c ống k&iacute;nh rộng&nbsp;<strong>60&nbsp;độ.</strong></li>\r\n	<li>Micro t&iacute;ch hợp sẵn trong webcam, lọc tạp &acirc;m.</li>\r\n	<li>Kết nối qua&nbsp;<strong>USB.</strong></li>\r\n	<li>Hỗ trợ&nbsp;<strong>Windows, macOS.</strong></li>\r\n</ul>\r\n', 98, 0, NULL, 'A4tech', NULL, 'webcam-480p-a4tech-pk-710g-den-2-750x500.jpg', 1, '2025-07-10 07:44:47'),
(35, 'Camera IP 360 Độ 2MP TP-Link Tapo C200C', 540000, 5, 29, '<ul>\r\n	<li>\r\n	<p><strong>Độ ph&acirc;n giải:</strong></p>\r\n\r\n	<p>2 MP (1080p)</p>\r\n	</li>\r\n	<li>\r\n	<p><strong>G&oacute;c nh&igrave;n:</strong></p>\r\n\r\n	<p>360 độ</p>\r\n	</li>\r\n	<li>\r\n	<p><strong>G&oacute;c xoay:</strong></p>\r\n\r\n	<p>Xoay dọc 42 độNh&igrave;n ngang 76.7 độNh&igrave;n ch&eacute;o 89.7 độ</p>\r\n	</li>\r\n	<li>\r\n	<p><strong>Tầm nh&igrave;n xa hồng ngoại:</strong></p>\r\n\r\n	<p>12 m trong tối</p>\r\n	</li>\r\n	<li>\r\n	<p><strong>Tiện &iacute;ch:</strong></p>\r\n\r\n	<p>Ph&aacute;t hiện chuyển độngPh&aacute;t hiện con ngườiPh&aacute;t hiện tiếng kh&oacute;cĐ&agrave;m thoại 2 chiềuT&iacute;ch hợp Google Assistant v&agrave; Amazon Alexa</p>\r\n	</li>\r\n	<li>\r\n	<p><strong>Đ&agrave;m thoại 2 chiều:</strong></p>\r\n\r\n	<p>C&oacute;</p>\r\n	</li>\r\n</ul>\r\n', 134, 0, NULL, 'Tapo', NULL, 'camera-ip-360-do-2mp-tp-link-tapo-c200c-3-1-750x500.jpg', 1, '2025-07-10 07:46:21'),
(36, 'Camera IP Ngoài Trời 360 Độ 4MP IMOU Cruiser Dual 2 Pro IPC-S7XFP-8U0WED', 1855000, 15, 29, '<ul>\r\n	<li>\r\n	<p><strong>Độ ph&acirc;n giải:</strong></p>\r\n\r\n	<p>Mắt quay qu&eacute;t: 4 MP (1440p)Mắt cố định: 4 MP (1440p)</p>\r\n	</li>\r\n	<li>\r\n	<p><strong>G&oacute;c nh&igrave;n:</strong></p>\r\n\r\n	<p>360 độ</p>\r\n	</li>\r\n	<li>\r\n	<p><strong>G&oacute;c xoay:</strong></p>\r\n\r\n	<p>Xoay dọc 90 độXoay ngang 355 độG&oacute;c nh&igrave;n 85 độ (H), 45 độ (V), 100 độ (D)</p>\r\n	</li>\r\n	<li>\r\n	<p><strong>Tầm nh&igrave;n xa hồng ngoại:</strong></p>\r\n\r\n	<p>30 m trong tối</p>\r\n	</li>\r\n	<li>\r\n	<p><strong>Tiện &iacute;ch:</strong></p>\r\n\r\n	<p>Chống nước, bụi IP65Ph&aacute;t hiện chuyển độngT&iacute;ch hợp c&ograve;i th&ocirc;ng b&aacute;oĐ&agrave;m thoại 2 chiềuHỗ trợ chuẩn ONVIFPh&aacute;t hiện vượt ranh giớiPh&aacute;t hiện x&acirc;m nhập (người/xe)AIgo Play ph&aacute;t hiện người, phương tiện, h&agrave;ng r&agrave;o ảoC&ocirc;ng nghệ AuroraC&ocirc;ng nghệ h&igrave;nh ảnh &aacute;nh s&aacute;ng yếu (Full Color)T&iacute;ch hợp đ&egrave;n cảnh b&aacute;o (xanh v&agrave; đỏ)</p>\r\n	</li>\r\n	<li>\r\n	<p><strong>Đ&agrave;m thoại 2 chiều:</strong></p>\r\n\r\n	<p>C&oacute;</p>\r\n	</li>\r\n</ul>\r\n', 214, 0, NULL, 'IMOU', NULL, 'camera-ip-ngoai-troi-360-do-4mp-imou-cruiser-dual-2-pro-ipc-s7xfp-8u0wed-1-638853247310673975-750x500.jpg', 1, '2025-07-10 07:47:33'),
(37, 'Camera IP 360 Độ 8MP Ezviz C6C', 1400000, 12, 29, '<ul>\r\n	<li>\r\n	<p><strong>Độ ph&acirc;n giải:</strong></p>\r\n\r\n	<p>8 MP (2160p)</p>\r\n	</li>\r\n	<li>\r\n	<p><strong>G&oacute;c nh&igrave;n:</strong></p>\r\n\r\n	<p>360 độ</p>\r\n	</li>\r\n	<li>\r\n	<p><strong>G&oacute;c xoay:</strong></p>\r\n\r\n	<p>G&oacute;c xoay 340 độNh&igrave;n ngang 106 độNh&igrave;n dọc 90 độNh&igrave;n ch&eacute;o 48 độ</p>\r\n	</li>\r\n	<li>\r\n	<p><strong>Tầm nh&igrave;n xa hồng ngoại:</strong></p>\r\n\r\n	<p>10 m trong tối (đen trắng), 6 m ban đ&ecirc;m (c&oacute; m&agrave;u)</p>\r\n	</li>\r\n	<li>\r\n	<p><strong>Tiện &iacute;ch:</strong></p>\r\n\r\n	<p>Ph&aacute;t hiện con ngườiPh&aacute;t hiện vật nu&ocirc;iChế độ ri&ecirc;ng tưĐ&agrave;m thoại 2 chiềuCuộc gọi 1 chạmC&agrave;i đặt tối đa 4 khung h&igrave;nh theo d&otilde;iT&iacute;ch hợp Google Assistant v&agrave; Amazon AlexaPh&aacute;t hiện tiếng ồn lớnTheo d&otilde;i tự động thu ph&oacute;ng 2 m&agrave;n h&igrave;nhH&igrave;nh ảnh 4KM&agrave;u ban đ&ecirc;m th&ocirc;ng minhWiFi 6</p>\r\n	</li>\r\n	<li>\r\n	<p><strong>Đ&agrave;m thoại 2 chiều:</strong></p>\r\n\r\n	<p>C&oacute;</p>\r\n	</li>\r\n</ul>\r\n', 111, 0, NULL, 'EZVIZ', NULL, 'camera-ip-360-do-8mp-ezviz-c6c-1-638792244305114061-750x500.jpg', 1, '2025-07-10 07:49:07'),
(38, 'Camera IP Ngoài Trời 360 Độ 3MP TIANDY TC-H333N', 1430000, 6, 29, '<ul>\r\n	<li>\r\n	<p><strong>Độ ph&acirc;n giải:</strong></p>\r\n\r\n	<p>3 MP (1296p)</p>\r\n	</li>\r\n	<li>\r\n	<p><strong>G&oacute;c nh&igrave;n:</strong></p>\r\n\r\n	<p>360 độ</p>\r\n	</li>\r\n	<li>\r\n	<p><strong>G&oacute;c xoay:</strong></p>\r\n\r\n	<p>Xoay dọc 90 độNh&igrave;n ngang 360 độNh&igrave;n dọc 43.1 độNh&igrave;n ch&eacute;o 94.2 độXoay ngang 294 độ</p>\r\n	</li>\r\n	<li>\r\n	<p><strong>Tầm nh&igrave;n xa hồng ngoại:</strong></p>\r\n\r\n	<p>50 m trong tối (đen trắng), 15 m ban đ&ecirc;m (c&oacute; m&agrave;u)</p>\r\n	</li>\r\n	<li>\r\n	<p><strong>Tiện &iacute;ch:</strong></p>\r\n\r\n	<p>Chống nước, bụi IP66Ph&aacute;t hiện chuyển độngB&aacute;o động &acirc;m thanh bất thườngĐ&egrave;n LED trợ s&aacute;ngGửi th&ocirc;ng b&aacute;o đến điện thoại khi c&oacute; độngChọn v&ugrave;ng quan s&aacute;tTheo d&otilde;i chuyển độngChế độ quan s&aacute;t ban đ&ecirc;m c&oacute; m&agrave;uSmart IRChế độ ri&ecirc;ng tưHỗ trợ chống s&eacute;t trực tiếp 6000V v&agrave; chống s&eacute;t lan truyền 2000VHỗ trợ chức năng giảm nhiễu số 3D-DNRHỗ trợ chức năng b&ugrave; s&aacute;ng BLC, HLCHỗ trợ chức năng chống ngược s&aacute;ng Digital WDRĐ&agrave;m thoại 2 chiều</p>\r\n	</li>\r\n	<li>\r\n	<p><strong>Đ&agrave;m thoại 2 chiều:</strong></p>\r\n\r\n	<p>C&oacute;</p>\r\n	</li>\r\n</ul>\r\n', 115, 0, NULL, 'TIANDY', NULL, 'camera-ip-ngoai-troi-360-do-3mp-tiandy-tc-h333n-1-750x500.jpg', 1, '2025-07-10 07:50:55');

-- --------------------------------------------------------

--
-- Table structure for table `roles`
--

CREATE TABLE `roles` (
  `id` int(11) NOT NULL,
  `name` varchar(50) COLLATE utf8_unicode_ci NOT NULL,
  `description` varchar(255) COLLATE utf8_unicode_ci DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

--
-- Dumping data for table `roles`
--

INSERT INTO `roles` (`id`, `name`, `description`, `created_at`) VALUES
(1, 'Admin', ' Quản trị toàn bộ trang web', '2020-12-02 12:45:11'),
(2, 'Quản trị viên ', 'Thêm Sửa xóa , sản phẩm ,tin tức ', '2020-12-02 12:45:11'),
(3, 'Thành viên', 'người dùng khách hàng sử dụng sản phẩm', '2020-12-02 12:45:11');

-- --------------------------------------------------------

--
-- Table structure for table `transaction`
--

CREATE TABLE `transaction` (
  `id` int(11) NOT NULL,
  `name` varchar(255) COLLATE utf8_unicode_ci DEFAULT NULL,
  `address` varchar(255) COLLATE utf8_unicode_ci DEFAULT NULL,
  `phone` varchar(50) COLLATE utf8_unicode_ci DEFAULT NULL,
  `amount` float DEFAULT NULL,
  `email` varchar(50) COLLATE utf8_unicode_ci NOT NULL,
  `message` text COLLATE utf8_unicode_ci DEFAULT NULL,
  `active` tinyint(5) DEFAULT 0,
  `created_at` timestamp NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `user`
--

CREATE TABLE `user` (
  `id` int(10) NOT NULL,
  `role_id` varchar(5) COLLATE utf8_unicode_ci DEFAULT NULL,
  `name` varchar(50) COLLATE utf8_unicode_ci DEFAULT NULL,
  `email` varchar(50) COLLATE utf8_unicode_ci DEFAULT NULL,
  `phone` int(20) DEFAULT NULL,
  `address` varchar(255) COLLATE utf8_unicode_ci DEFAULT NULL,
  `password` varchar(255) COLLATE utf8_unicode_ci DEFAULT NULL,
  `created_at` datetime DEFAULT current_timestamp(),
  `updated_ad` timestamp NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

--
-- Dumping data for table `user`
--

INSERT INTO `user` (`id`, `role_id`, `name`, `email`, `phone`, `address`, `password`, `created_at`, `updated_ad`) VALUES
(10, ' 1', 'CB', 'baokk204@gmail.com', 328004326, 'ở nhà', '851e2232d7698d892d4b2e50a1324f52', '2025-07-10 11:57:57', '2025-07-10 04:57:57');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `category`
--
ALTER TABLE `category`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `news`
--
ALTER TABLE `news`
  ADD PRIMARY KEY (`id`);
ALTER TABLE `news` ADD FULLTEXT KEY `title` (`title`);

--
-- Indexes for table `ordere`
--
ALTER TABLE `ordere`
  ADD PRIMARY KEY (`id`),
  ADD KEY `product_id` (`product_id`);

--
-- Indexes for table `product`
--
ALTER TABLE `product`
  ADD PRIMARY KEY (`id`),
  ADD KEY `category_id` (`category_id`);

--
-- Indexes for table `roles`
--
ALTER TABLE `roles`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `transaction`
--
ALTER TABLE `transaction`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `user`
--
ALTER TABLE `user`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `category`
--
ALTER TABLE `category`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=30;

--
-- AUTO_INCREMENT for table `news`
--
ALTER TABLE `news`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=23;

--
-- AUTO_INCREMENT for table `ordere`
--
ALTER TABLE `ordere`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `product`
--
ALTER TABLE `product`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=39;

--
-- AUTO_INCREMENT for table `roles`
--
ALTER TABLE `roles`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `transaction`
--
ALTER TABLE `transaction`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `user`
--
ALTER TABLE `user`
  MODIFY `id` int(10) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `product`
--
ALTER TABLE `product`
  ADD CONSTRAINT `product_ibfk_1` FOREIGN KEY (`category_id`) REFERENCES `category` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
