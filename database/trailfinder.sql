-- phpMyAdmin SQL Dump
-- version 5.2.3
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1:3307
-- Generation Time: Dec 18, 2026 at 07:18 PM
-- Server version: 11.4.9-MariaDB
-- PHP Version: 8.3.28

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `trailfinder_db`
--

-- --------------------------------------------------------

--
-- Table structure for table `contact_messages`
--

DROP TABLE IF EXISTS `contact_messages`;
CREATE TABLE IF NOT EXISTS `contact_messages` (
  `message_id` int(11) NOT NULL AUTO_INCREMENT,
  `full_name` varchar(100) NOT NULL,
  `email` varchar(100) NOT NULL,
  `subject` varchar(150) NOT NULL,
  `message` text NOT NULL,
  `created_at` datetime DEFAULT current_timestamp(),
  PRIMARY KEY (`message_id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `favorites`
--

DROP TABLE IF EXISTS `favorites`;
CREATE TABLE IF NOT EXISTS `favorites` (
  `fav_id` int(11) NOT NULL AUTO_INCREMENT,
  `user_id` int(11) NOT NULL,
  `trail_id` int(11) NOT NULL,
  `created_at` datetime DEFAULT current_timestamp(),
  PRIMARY KEY (`fav_id`),
  UNIQUE KEY `unique_favorite` (`user_id`,`trail_id`),
  KEY `user_id` (`user_id`),
  KEY `trail_id` (`trail_id`)
) ENGINE=InnoDB AUTO_INCREMENT=19 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `history`
--

DROP TABLE IF EXISTS `history`;
CREATE TABLE IF NOT EXISTS `history` (
  `history_id` int(11) NOT NULL AUTO_INCREMENT,
  `user_id` int(11) NOT NULL,
  `trail_id` int(11) NOT NULL,
  `viewed_at` datetime DEFAULT current_timestamp(),
  PRIMARY KEY (`history_id`),
  UNIQUE KEY `unique_history` (`user_id`,`trail_id`),
  KEY `user_id` (`user_id`),
  KEY `trail_id` (`trail_id`)
) ENGINE=InnoDB AUTO_INCREMENT=42 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `reports`
--

DROP TABLE IF EXISTS `reports`;
CREATE TABLE IF NOT EXISTS `reports` (
  `report_id` int(11) NOT NULL AUTO_INCREMENT,
  `user_id` int(11) NOT NULL,
  `trail_id` int(11) NOT NULL,
  `report_type` varchar(50) NOT NULL,
  `message` text NOT NULL,
  `status` enum('new','checked','closed') DEFAULT 'new',
  `created_at` datetime DEFAULT current_timestamp(),
  PRIMARY KEY (`report_id`),
  UNIQUE KEY `unique_user_trail_report` (`user_id`,`trail_id`,`report_type`),
  KEY `user_id` (`user_id`),
  KEY `trail_id` (`trail_id`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `reviews`
--

DROP TABLE IF EXISTS `reviews`;
CREATE TABLE IF NOT EXISTS `reviews` (
  `review_id` int(11) NOT NULL AUTO_INCREMENT,
  `user_id` int(11) NOT NULL,
  `trail_id` int(11) NOT NULL,
  `rating` int(11) NOT NULL,
  `comment` text DEFAULT NULL,
  `created_at` datetime DEFAULT current_timestamp(),
  `status` enum('pending','approved','rejected') DEFAULT 'pending',
  PRIMARY KEY (`review_id`),
  KEY `user_id` (`user_id`),
  KEY `trail_id` (`trail_id`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `review_images`
--

DROP TABLE IF EXISTS `review_images`;
CREATE TABLE IF NOT EXISTS `review_images` (
  `image_id` int(11) NOT NULL AUTO_INCREMENT,
  `review_id` int(11) NOT NULL,
  `image_path` varchar(255) NOT NULL,
  `uploaded_at` datetime DEFAULT current_timestamp(),
  PRIMARY KEY (`image_id`),
  KEY `review_id` (`review_id`),
  KEY `review_id_2` (`review_id`),
  KEY `review_id_3` (`review_id`)
) ENGINE=MyISAM AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `review_likes`
--

DROP TABLE IF EXISTS `review_likes`;
CREATE TABLE IF NOT EXISTS `review_likes` (
  `like_id` int(11) NOT NULL AUTO_INCREMENT,
  `review_id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `created_at` datetime DEFAULT current_timestamp(),
  PRIMARY KEY (`like_id`),
  UNIQUE KEY `unique_review_like` (`review_id`,`user_id`),
  KEY `user_id` (`user_id`),
  KEY `review_id` (`review_id`),
  KEY `user_id_2` (`user_id`),
  KEY `review_id_2` (`review_id`),
  KEY `user_id_3` (`user_id`)
) ENGINE=MyISAM AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `super_categories`
--

DROP TABLE IF EXISTS `super_categories`;
CREATE TABLE IF NOT EXISTS `super_categories` (
  `category_id` int(11) NOT NULL AUTO_INCREMENT,
  `title` varchar(100) NOT NULL,
  `status` enum('active','inactive') DEFAULT 'active',
  `created_at` timestamp NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`category_id`)
) ENGINE=MyISAM AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `super_categories`
--

INSERT INTO `super_categories` (`category_id`, `title`, `status`, `created_at`) VALUES
(1, 'מומלץ בחורף ❄️', 'active', '2026-05-04 06:04:18'),
(2, 'טיולי מים מרעננים 💧', 'active', '2026-05-04 06:04:18');

-- --------------------------------------------------------

--
-- Table structure for table `super_category_trails`
--

DROP TABLE IF EXISTS `super_category_trails`;
CREATE TABLE IF NOT EXISTS `super_category_trails` (
  `category_id` int(11) NOT NULL,
  `trail_id` int(11) NOT NULL,
  PRIMARY KEY (`category_id`,`trail_id`),
  KEY `trail_id` (`trail_id`),
  KEY `category_id` (`category_id`),
  KEY `trail_id_2` (`trail_id`),
  KEY `category_id_2` (`category_id`),
  KEY `trail_id_3` (`trail_id`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `super_category_trails`
--

INSERT INTO `super_category_trails` (`category_id`, `trail_id`) VALUES
(1, 3),
(1, 5),
(1, 12),
(2, 1),
(2, 2),
(2, 6);

-- --------------------------------------------------------

--
-- Table structure for table `tags`
--

DROP TABLE IF EXISTS `tags`;
CREATE TABLE IF NOT EXISTS `tags` (
  `tag_id` int(11) NOT NULL AUTO_INCREMENT,
  `tag_name` varchar(50) NOT NULL,
  PRIMARY KEY (`tag_id`),
  UNIQUE KEY `tag_name` (`tag_name`)
) ENGINE=InnoDB AUTO_INCREMENT=21 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `tags`
--

INSERT INTO `tags` (`tag_id`, `tag_name`) VALUES
(20, 'אטרקציה מיוחדת'),
(11, 'חיות בר'),
(5, 'ידידותי לכלבים'),
(3, 'כניסה חינם'),
(6, 'מוצל'),
(19, 'מושלם לשקיעה'),
(4, 'מותר להדליק אש'),
(2, 'מים'),
(17, 'מסלול במים'),
(9, 'מסלול קל'),
(1, 'מתאים למשפחות'),
(15, 'מתאים לפיקניק'),
(8, 'נגיש'),
(13, 'עתיקות והיסטוריה'),
(14, 'פריחה עונתית'),
(18, 'צפרות'),
(16, 'קמפינג / לינת שטח'),
(12, 'רכיבת אופניים'),
(7, 'שקט'),
(10, 'תצפית נוף');

-- --------------------------------------------------------

--
-- Table structure for table `trails`
--

DROP TABLE IF EXISTS `trails`;
CREATE TABLE IF NOT EXISTS `trails` (
  `trail_id` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(150) NOT NULL,
  `description` text DEFAULT NULL,
  `region` varchar(50) DEFAULT NULL,
  `difficulty` varchar(20) DEFAULT NULL,
  `location_coords` varchar(50) DEFAULT NULL,
  `image_url` varchar(255) DEFAULT NULL,
  `views` int(11) DEFAULT 0,
  `created_at` datetime DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `site_type` varchar(50) DEFAULT 'מסלול',
  `booking_required` enum('yes','no') DEFAULT 'no',
  `booking_link` varchar(255) DEFAULT NULL,
  `entry_fee` enum('free','paid') DEFAULT 'free',
  `opening_hours` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`trail_id`)
) ENGINE=InnoDB AUTO_INCREMENT=21 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `trails`
--

INSERT INTO `trails` (`trail_id`, `name`, `description`, `region`, `difficulty`, `location_coords`, `image_url`, `views`, `created_at`, `updated_at`, `site_type`, `booking_required`, `booking_link`, `entry_fee`, `opening_hours`) VALUES
(1, 'שמורת טבע עין גדי', 'נווה מדבר קסום באזור ים המלח, המשלב מים מתוקים זורמים בלב מדבר צחיח. המקום מציע חווית טבע ייחודית עם מגוון מסלולי הליכה ברמות קושי שונות.\r\n\r\nמה רואים בטיול:\r\n- מפלי מים מרעננים (מפל דוד ומפל שולמית) הזורמים לאורך כל השנה.\r\n- חיות בר בסביבתן הטבעית הכוללות יעלים, שפני סלע ומגוון ציפורים נדירות.\r\n- צמחייה טרופية ומדברית עשירה הייחודית לאזור ים המלח.\r\n- תצפיות פנורמיות מרהיבות המשקיפות על ים המלח והרי מואב.\r\n\r\nטיפים חשובים למטייל:\r\n- מומלץ להגיע עם פתיחת השערים בבוקר כדי להימנע מעומס ולראות את חיות הבר.\r\n- חובה להצטייד ב-3 ליטר מים לאדם ובקרם הגנה, האזור חם מאוד ברוב ימות השנה.\r\n- אין להכניס אוכל לשטח השמורה כדי לשמור על בריאות חיות הבר.\r\n- הכניסה למים מותרת בבריכות המסומנות בלבד בהתאם להוראות השילוט.', 'דרום', 'בינוני', '31.4604,35.3900', 'https://www.tiuli.com/image/f3c3f332148c86f8596f59e31fcd1d83.jpg', 50, '2026-04-30 19:34:22', '2026-09-07 19:56:44', 'פארק', 'yes', 'https://www.parks.org.il/', 'paid', '08:00 - 17:00'),
(2, 'נחל כזיב - מבצר מונפורט', 'הנחל הגדול והיפה ביותר בנחלי הגליל המערבי. המסלול משלב זרימת מים כל השנה, מעיינות נסתרים, חורש ים תיכוני סבוך ושרידים מרשימים של מבצר צלבני.\r\n\r\nמה רואים בטיול:\r\n- עין חרדלית: מעיין נובע עם בריכות שכשוך רדודות וצלולות המתאימות לילדים.\r\n- מבצר מונפורט: שרידי מצודה צלבנית אדירה הבנויה על שלוחה תלולה מעל הנחל.\r\n- עצי דולב ענקיים וצמחיית נחלים עבותה המספקת צל ברוב חלקי המסלול.\r\n- נקבות מים עתיקות ושרידי תחנות קמח היסטוריות לאורך אפיק הנחל.\r\n\r\nטיפים חשובים למטייל:\r\n- המסלול מוצל ברובו אך העלייה חזרה לחניון חשופה לשמש, לכן יש לשמור מים לסוף הטיול.\r\n- חובה להביא נעליים המתאימות להליכה בתוך המים.\r\n- הגישה למבצר מונפורט דורשת טיפוס תלול אך קצר, הנוף מהפסגה מצדיק את המאמץ.\r\n- המסלול אינו מעגלי, מומלץ לתכנן את הלוגיסטיקה עם שני רכבים או לחזור באותה דרך.', 'צפון', 'בינוני', '33.0456,35.2289', 'https://www.tiuli.com/image/4e73d6a4ef684ab1f2f7e68cfb418169.jpg?&width=1200&height=630', 42, '2026-04-30 19:34:22', '2026-07-30 18:24:28', 'מסלול', 'no', '', 'free', '24/7 (מומלץ ביום)'),
(3, 'הגן הלאומי מצדה', 'סמל הגבורה היהודית ומבצר עתיק שנבנה על ידי המלך הורדוס על פסגת צוק מבודד בלב מדבר יהודה. האתר מוכר כאתר מורשת עולמית של אונסק\"ו.\r\n\r\nמה רואים בטיול:\r\n- הארמון הצפוני: מבנה הנדסי מדהים הבנוי על שלוש מדרגות סלע על קצה התהום.\r\n- בית הכנסת העתיק ופסיפסים מקוריים שנשמרו אלפי שנים במצב מצוין.\r\n- מערכות אגירת המים המתוחכמות הכוללות בורות ענק ובית מרחץ רומי מפואר.\r\n- תצפית עוצרת נשימה על בקעת ים המלח, המדבר והרי ירדן.\r\n\r\nטיפים חשובים למטייל:\r\n- חווית חובה היא טיפוס בשביל הנחש לפני עלות השחר כדי לצפות בזריחה מעל הרי מואב.\r\n- העלייה אפשרית ברגל או באמצעות רכבל המנגיש את האתר לכולם.\r\n- בקיץ האתר עלול להיסגר להליכה רגלית בשעות החום המוקדמות מטעמי בטיחות.\r\n- מומלץ להשתמש במדריך קולי כדי להבין את הסיפור ההיסטורי המרתק של המקום.', 'דרום', 'קשה', '31.3156,35.3539', 'https://static.parks.org.il/wp-content/uploads/2017/09/800-1-2.jpg', 67, '2026-04-30 19:34:22', '2026-09-07 22:22:23', 'אתר היסטורי', 'yes', 'https://www.parks.org.il/reserve-park/masada/', 'paid', '05:30 - 17:00'),
(4, 'פארק הירקון - תל אביב', 'הריאה הירוקה הגדולה של גוש דן. פארק עצום המשתרע לאורך נחל הירקון ומציע מגוון פעילויות פנאי, ספורט ונופש בלב המטרופולין הסואן.\r\n\r\nמה רואים ומה עושים בפארק:\r\n- שבילי הליכה ורכיבה על אופניים סלולים ובטוחים לאורך גדות הנחל.\r\n- אגם מלאכותי גדול המציע השכרת סירות פדלים ומנוע לשייט רגוע.\r\n- גני נושא ייחודיים הכוללים את גן הסלעים, הגן הטרופי וגן הקקטוסים המרהיב.\r\n- פינות פיקניק מסודרות, מתקני שעשועים חדישים ופארק חבלים אתגרי לילדים.\r\n\r\nטיפים חשובים למטייל:\r\n- הפארק עמוס מאוד בשבתות וחגים, למי שמחפש שקט מומלץ להגיע באמצע השבוע.\r\n- הבערת אש ומנגלים מותרת רק באזורים המורשים והמסומנים לכך.\r\n- הכניסה לפארק עצמו היא בחינם, אך חלק מהחניונים סביבו דורשים תשלום.\r\n- ניתן לשכור אופניים בנקודות שונות בכניסה לפארק דרך אפליקציות ייעודיות.', 'מרכז', 'קל', '32.1009,34.8080', 'https://www.locate.co.il/Thumb/800/600/keepRatio/75/uploads/locations/1832498/855005_1491678481.jpg', 32, '2026-04-30 19:34:22', '2026-09-09 10:09:50', 'פארק', 'no', NULL, 'free', '24/7'),
(5, 'מכתש רמון - הר גמל', 'תופעת טבע גיאולוגית ייחודית בעולם. מכתש רמون הוא המכתש האירוזי הגדול ביותר ומציע נופי בראשית עוצמתיים ושקט מדברי מוחלט.\r\n\r\nמה רואים בטיול:\r\n- הר גמל: נקודת תצפית המזכירה בצורתה דבשת גמל וממנה נשקף נוף פנורמי של המכתש.\r\n- המנסרה: אתר גיאולוגי ייחודי הכולל אבני בזלת בצורת מנסרות משושות.\r\n- מרכז המבקרים המציג את סיפורו של אילן רמון לצד הסברים על היווצרות המכתש.\r\n- פארק חושך בינלאומי המאפשר צפייה מושלמת בכוכבים ללא זיהום אור.\r\n\r\nטיפים חשובים למטייל:\r\n- התצפית מהר גמל פתוחה לקהל ללא תשלום בכל שעות היממה.\r\n- גם בקיץ נושבות רוחות חזקות על שפת המכתש, מומלץ להביא לבוש חם לשעות הערב.\r\n- אין לרדת מהשבילים המסומנים באזור המצוק בשל סכנת התדרדרות.\r\n- מומלץ להגיע בזמן השקיעה כשהמכתש נצבע בצבעי אדום וכתום מרהיבים.', 'דרום', 'קל', '30.6152,34.8844', 'https://ynet-pic1.yit.co.il/cdn-cgi/image/f=auto,w=740,q=75/picserver5/crop_images/2021/04/21/BkylwHQKTLd/BkylwHQKTLd_0_0_1840_1228_0_x-large.jpg', 20, '2026-04-30 19:34:22', '2026-07-29 22:56:39', 'מסלול', 'no', NULL, 'free', '24/7'),
(6, 'שמורת טבע הבניאס', 'נהר גועש בצפון הארץ המציע את המפל העוצמתי ביותר בישראל. השמורה משלבת טבע פראי עם אתרים ארכיאולוגיים מרתקים מהתקופה הרומית.\r\n\r\nמה רואים בטיול:\r\n- מפל הבניאס: המפל עם זרימת המים החזקה ביותר בארץ הנופל לקניון בזלת עמוק.\r\n- השביל התלוי: שביל עץ מרהיב שנבנה מעל המים השוצפים ומאפשר הליכה בלב הקניון.\r\n- מקדש פאן: שרידים ארכיאולוגיים של מקדשים עתיקים שנחצבו בסלע ליד המעיין.\r\n- חורש עבות של עצי דולב וצמחיית נחלים עשירה המלווה את כל מסלול ההליכה.\r\n\r\nטיפים חשובים למטייל:\r\n- הכרטיס מאפשר כניסה לשני מתחמים נפרדים (המעיינות והמפל), יש נסיעה קצרה ביניהם.\r\n- השביל התלוי אינו מונגש לעגלות תינוק בשל מדרגות ומעברים צרים.\r\n- הכניסה למים אסורה בכל שטחי השמורה כדי לשמור על ערכי הטבע המוגנים.\r\n- מומלץ להזמין מקום מראש באתר רשות הטבע והגנים במיוחד בסופי שבוע.', 'צפון', 'קל', '33.2483,35.6944', 'https://static.parks.org.il/wp-content/uploads/2023/11/%D7%94%D7%91%D7%A0%D7%99%D7%90%D7%A1-%D7%A6%D7%99%D7%9C%D7%95%D7%9D-%D7%9C%D7%99%D7%90%D7%95%D7%A8-%D7%A9%D7%9C%D7%A3.jpeg', 35, '2026-04-30 19:34:22', '2026-07-30 18:24:33', 'פארק', 'yes', 'https://www.parks.org.il/', 'paid', '08:00 - 17:00'),
(7, 'יער בן שמן', 'היער הנטוע הגדול ביותר במרכז הארץ. פנינת טבע המהווה מוקד משיכה למשפחות, רוכבי אופניים ומטיילים המחפשים מרחבים ירוקים קרובים לבית.\r\n\r\nמה רואים ומה עושים ביער:\r\n- עשרות קילומטרים של שבילי רכיבה על אופניים (סינגלים) המדורגים לפי רמות קושי.\r\n- חניוני פיקניק מוסדרים עם שולחנות, הצללה ומתקני מנגל הפזורים בכל רחבי היער.\r\n- מצפה מודיעין: מגדל תצפית בצורת לפיד המציע נוף מרהיב על אזור המרכז והשפלה.\r\n- פריחה עונתית מרהיבה של רקפות וכלניות במהלך חודשי החורף והאביב.\r\n\r\nטיפים חשובים למטייל:\r\n- היער פתוח לקהל הרחב ללא תשלום בכל שעות היממה.\r\n- יש להקפיד על הדלקת אש רק במקומות המיועדים לכך ולכבותה לחלוטין לפני העזיבה.\r\n- בסופי שבוע היער עמוס במיוחד, מומלץ להגיע לחניונים המרוחקים יותר כדי למצוא שקט.\r\n- אנא הקפידו לאסוף את האשפה אחריכם כדי לשמור על ניקיון היער ובעלי החיים.', 'מרכז', 'קל', '31.9547,34.9458', 'https://www.tiuli.com/image/94f4b367baaf81f9e02e4c1e85aeb64d.jpg?&width=1920&height=0', 28, '2026-04-30 19:34:22', '2026-09-07 17:17:19', 'פארק', 'no', NULL, 'free', '24/7'),
(8, 'גן לאומי קיסריה', 'עיר נמל עתיקה ומפוארת שנבנתה על ידי המלך הורדוס. האתר משלב עתיקות רומיות וצלבניות מרשימות לצד טיילת חוף מודרנית ומסעדות יוקרה.\r\n\r\nמה רואים בטיול:\r\n- התיאטרון הרומי: מבנה ענק ומרשים ששומר ומשמש עד היום להופעות וקונצרטים.\r\n- ההיפודיום: זירת מרוצי סוסים ומרכבות הממוקמת ממש על קו המים.\r\n- נמל קיסריה העתיק ושרידי העיר הצלבנית המבוצרת הכוללת שערים וחומות.\r\n- מרכז המבקרים המציג סרטים ומייצגים אינטראקטיביים על ההיסטוריה של העיר.\r\n\r\nטיפים חשובים למטייל:\r\n- מומלץ להגיע בשעות אחר הצהריים כדי ליהנות מהשקיעה המרהיבה מעל הים.\r\n- רוב חלקי האתר חשופים לשמש, לכן חובה להצטייד בכובע ובמים מרובים.\r\n- האתר מונגש ברובו לכיסאות גלגלים ולעגלות תינוק עם שבילים סלולים ונוחים.\r\n- ניתן לשלב את הסיור עם ארוחה באחת ממסעדות הנמל המציעות נוף ישיר לים.', 'מרכז', 'קל', '32.5000,34.8900', 'https://www.tiuli.com/image/b4f3d3f5c4245a9a5b935f35b8137250.jpg?&width=1080&height=0', 44, '2026-04-30 19:34:22', '2026-09-09 08:15:19', 'אתר היסטורי', 'yes', 'https://www.parks.org.il/', 'paid', '08:00 - 18:00'),
(9, 'נחל עמוד', 'מסלול הליכה פראי ומאתגר בלב הגליל העליון. הנחל זורם לאורך כל השנה ומציע מעבר בין בריכות מים צלולות לחורש טבעי עבות.\r\n\r\nמה רואים בטיול:\r\n- עמוד הסלע: עמוד סלע גיר ענק ומרשים שנתן לנחל את שמו וממוקם בקרבת אפיק הנחל.\r\n- בוסתנים עתיקים הכוללים עצי פרי, תחנות קמח עתיקות ומערכות השקיה היסטוריות.\r\n- בריכות שכשוך טבעיות וצלולות המאפשרות רחצה מרעננת בלב הטבע.\r\n- תצפיות נוף לעבר הרי הגליל והכנרת בחלקים הגבוהים של המסלול.\r\n\r\nטיפים חשובים למטייל:\r\n- המסלול נחשב למאתגר וכולל עליות וירידות תלולות, לכן אינו מתאים לעגלות תינוק.\r\n- חובה להביא נעלי הליכה טובות ומים בכמות מספקת (לפחות 3 ליטר לאדם).\r\n- יש לשים לב לסימון השבילים ולא לסטות מהם בשל תוואי השטח המורכב.\r\n- בשל סכנת שיטפונות, יש להתעדכן בתחזית המזג אוויר לפני היציאה למסלול בחורף.', 'צפון', 'קשה', '32.8833,35.5000', 'https://dynamic-media-cdn.tripadvisor.com/media/photo-o/18/99/9d/d0/one-of-the-magical-pools.jpg?w=1100&h=600&s=1', 17, '2026-04-30 19:34:22', '2026-07-29 22:57:03', 'מסלול', 'no', NULL, 'paid', '08:00 - 16:00'),
(10, 'חוף פלמחים', 'אחד החופים הטבעיים והיפים בישראל. הגן הלאומי משלב רצועת חול לבנה, מצוקי כורכר פראיים ושרידי יישוב עתיק.\r\n\r\nמה רואים בטיול:\r\n- מצוק הכורכר המרהיב המשקיף על הים ומציע נקודות תצפית מושלמות לשקיעה.\r\n- רצועת חוף פראית עם לגונות קטנות ובריכות טבעיות בין הסלעים.\r\n- תל יבנה ים: אתר ארכיאולוגי הממוקם על המצוק ומציע הצצה להיסטוריה של האזור.\r\n- פריחה עונתית ייחודית של פרחי חוף וצמחיית חולות לאורך שבילי הטיול.\r\n\r\nטיפים חשובים למטייל:\r\n- החנייה באתר היא בתשלום (חינם למנויי מטמון), אך השהייה בחוף עצמו חופשית.\r\n- יש להקפיד על כללי הבטיחות ולא להתקרב לשפת המצוק בשל סכנת התמוטטות.\r\n- הרחצה מותרת אך ורק בחוף המוכרז ובזמן שיש בו שירותי הצלה פעילים.\r\n- המקום מושלם לפיקניק משפחתי רגוע מול הים, אנא שמרו על ניקיון החוף.', 'מרכז', 'קל', '31.9292,34.7001', 'https://www.parks.org.il/wp-content/themes/joomi/inc/imgp.php?src=https://static.parks.org.il/wp-content/uploads/2018/01/palmachim-compressed.jpg&width=1176&co=8&q=60', 31, '2026-04-30 19:34:22', '2026-07-30 18:12:50', 'חוף', 'no', NULL, 'paid', '24/7 (חניה בתשלום)'),
(11, 'שביל סובב כנרת - קטע צפוני', 'שביל רגלי המקיף את ימת הכנרת ומאפשר למטיילים גישה חופשית לחופים ושכיות חמדה נסתרות לאורך קו המים.\r\n\r\nמה רואים בטיול:\r\n- קטעי חוף שקטים ומבודדים שאינם נגישים לרכבים.\r\n- צמחיית נחלים עשירה, עצי תאנה וקנה המלווים את קו החוף.\r\n- תצפיות ייחודיות על הכנרת מזוויות שונות המשקיפות לעבר רמת הגולן והרי הגליל.\r\n- אתרים היסטוריים ודתיים הפזורים לאורך השביל בחלקו הצפוני.\r\n\r\nטיפים חשובים למטייל:\r\n- השביל מחולק למקטעים, ניתן לבחור מקטע קצר לטיול משפחתי או לעשות מספר מקטעים.\r\n- יש להצטייד בסנדלים או נעליים להליכה במים בחלק מהקטעים.\r\n- השביל מסומן בסימון שבילים ייחודי (לבן-כחול-סגול), יש לעקוב אחריו בקפידה.\r\n- בחלק מהחופים לאורך השביל אין שירותי הצלה, לכן הרחצה היא באחריות המטייל בלבד.', 'צפון', 'בינוני', '32.8750,35.5866', 'https://www.tiuli.com/image/bf24046de2ba1432a47fffafead78b53.jpeg?&width=830&height=470', 14, '2026-04-30 19:34:22', '2026-08-04 11:43:30', 'מסלול', 'no', NULL, 'free', '24/7'),
(12, 'פארק תמנע', 'פארק גיאולוגי ייחודי בלב המדבר הכולל תצורות סלע מרתקות, אתרים ארכיאולוגיים ואגם מלאכותי המציע פעילויות לכל המשפחה.\r\n\r\nמה רואים בטיול:\r\n- עמודי שלמה: עמודי סלע ענקיים שנוצרו על ידי הטבע ומהווים את האתר המפורסם בפארק.\r\n- הפטרייה: סלע ענק שצורתו נוצרה כתוצאה משחיקת הרוח והמים לאורך מיליוני שנים.\r\n- מקדש חתחור ושרידי מכרות הנחושת הקדומים ביותר בעולם.\r\n- האגם המלאכותי המציע שייט בסירות פדלים ומילוי בקבוקים בחול צבעוני.\r\n\r\nטיפים חשובים למטייל:\r\n- הכניסה לפארק היא ברכב פרטי, האתרים השונים מרוחקים זה מזה.\r\n- מומלץ מאוד לבקר במרכז המבקרים ולצפות במיצג המולטימדיה על ההיסטוריה של המקום.\r\n- בימי הקיץ חם מאוד, מומלץ לבצע את הטיול בשעות הבוקר המוקדמות או בערב (הפארק מואר בלילה).\r\n- ניתן לשכור אופניים במקום ולרכוב במסלולים ייעודיים בין אתרי הפארק.', 'דרום', 'קל', '29.7833,34.9833', 'https://cpnclub.co.il/uploads/101678-730x560-resize.jpg?1708414310', 37, '2026-04-30 19:34:22', '2026-07-29 22:52:19', 'פארק', 'no', 'https://www.parktimna.co.il/', 'paid', '08:00 - 16:00'),
(13, 'תל ירושלים - הסטף', 'אתר סטף בהרי ירושלים מציע חוויה של חקלאות הררית עתיקה, מעיינות נובעים ותעלות מים בלב נוף ירוק ומרהיב.\r\n\r\nמה רואים בטיול:\r\n- עין סטף ועין בכורה: שני מעיינות שניתן להיכנס לתוך הניקבות שלהם ולהליכה במים.\r\n- טרסות חקלאיות משוחזרות המציגות את שיטות הגידול המסורתיות של האזור.\r\n- תצפיות נוף עוצרות נשימה לעבר נחל שורק והרי ירושלים הסובבים.\r\n- שבילי הליכה נעימים העוברים בין עצי זית, תאנה וגפנים.\r\n\r\nטיפים חשובים למטייל:\r\n- הכניסה לאתר והליכה במסלולים היא ללא תשלום.\r\n- כדאי להביא פנס אם מתכננים להיכנס לעומק ניקבות המים.\r\n- המסלול כולל מדרגות רבות ולכן אינו נגיש לעגלות תינוק בחלקו הגדול.\r\n- במקום פועל בית קפה קטן ומרכז מידע בכניסה לחניון העליון.', 'מרכז', 'בינוני', '31.7686,35.1325', 'https://upload.wikimedia.org/wikipedia/commons/d/d7/SatafNov062022_04.jpg', 24, '2026-04-30 19:34:22', '2026-09-04 20:12:46', 'מסלול', 'no', NULL, 'free', '24/7 (מומלץ ביום)'),
(14, 'מערת קשת', 'תופעת טבע מדהימה בגליל המערבי המציעה קשת סלע ענקית התלויה מעל תהום, עם נוף פנורמי מרהיב לים התיכון.\r\n\r\nמה רואים בטיול:\r\n- קשת הסלע: שריד של מערה עתיקה שתקרתה קרסה והותירה קשת טבעית מרשימה.\r\n- תצפית נוף פתוחה המשקיפה על כל אזור הגליל המערבי, חיפה והים התיכון.\r\n- שביל הליכה נגיש וקצר המאפשר הגעה נוחה לנקודת התצפית גם לבעלי מוגבלויות.\r\n- פריחה עונתית עשירה לאורך המצוק בחודשי החורף והאביב.\r\n\r\nטיפים חשובים למטייל:\r\n- המקום פתוח לקהל הרחב ללא תשלום בכל שעות היממה.\r\n- המקום מושלם לצילומי נוף ושקיעה, מומלץ להגיע כשעה לפני השקיעה.\r\n- יש להקפיד על הליכה בשבילים המסודרים ולא לעבור את הגדרות בשפת המצוק.\r\n- במקום יש שולחנות פיקניק מסודרים ליד החניון, מתאים מאוד לעצירה קלה.', 'צפון', 'קל', '33.0783,35.1950', 'https://kinderland.co.il/tm-content/uploads/2015/04/keshet_cave-700x525.jpg', 34, '2026-04-30 19:34:22', '2026-07-29 22:53:34', 'מסלול', 'no', NULL, 'free', '24/7'),
(15, 'אגמון החולה', 'פארק טבע ואתר צפרות מהחשובים בעולם. הפארק מהווה תחנת עצירה קריטית עבור מיליוני ציפורים נודדות המגיעות לאזור מדי עונה.\r\n\r\nמה רואים בטיול:\r\n- להקות ענק של עגורים, שקנאים וציפורים נדירות (בהתאם לעונת השנה).\r\n- אגם ציורי עם נקודות מסתור מקורות המאפשרות צפייה בציפורים מבלי להפריע להן.\r\n- חיות בר מקומיות הכוללות נוטריות, צבים וחתולי ביצה המסתובבים בשטח.\r\n- מרחבים ירוקים ותעלות מים הזורמות בלב עמק החולה.\r\n\r\nטיפים חשובים למטייל:\r\n- הכניסה ברגל היא בחינם, אך מומלץ מאוד לשכור אופניים או רכב גולף כדי להקיף את האגם.\r\n- חוויה מומלצת היא \"עגלת המסתור\" - סיור בטרקטור שנכנס לתוך להקות העגורים.\r\n- יש להצטייד במשקפת כדי ליהנות מחוויית הצפייה בציפורים בצורה הטובה ביותר.\r\n- הבוקר המוקדם או שעות אחר הצהריים הן השעות הפעילות ביותר של בעלי החיים.', 'צפון', 'קל', '33.1072,35.6094', 'https://www.agalili.com/wp-content/uploads/2018/08/galili01.jpg', 53, '2026-04-30 19:34:22', '2026-09-06 13:47:31', 'פארק', 'yes', 'https://www.kkl.org.il/', 'paid', '08:00 - 16:00'),
(16, 'גן לאומי אפק (אנטיפטריס)', 'פארק יפהפה במרכז הארץ המשלב היסטוריה עתיקה עם טבע רגוע. האתר כולל מבצר עות\'מאני מרשים ומקורות מים קסומים.\r\n\r\nמה רואים בטיול:\r\n- מבצר אנטיפטריס: מבצר מרשים מהתקופה העות\'מאנית השולט על האזור.\r\n- אגם הנופרים: אגם קסום המלא בפרחי נופר צהובים ובצמחיית נחלים עשירה.\r\n- בריכות שכשוך רדודות ומסודרות המתאימות במיוחד לילדים קטנים.\r\n- מדשאות רחבות ידיים המוצלות על ידי עצי אקליפטוס ענקיים.\r\n\r\nטיפים חשובים למטייל:\r\n- האתר דורש תיאום מראש באתר רשות הטבע והגנים כדי להבטיח כניסה.\r\n- המקום אידיאלי לפיקניק משפחתי ארוך בזכות המדשאות והמתקנים המוסדרים.\r\n- רוב האתר נגיש לחלוטין לעגלות תינוק ולכיסאות גלגלים.\r\n- ניתן לשלב את הביקור עם טיול בשביל המחבר בין תל אפק למקורות הירקון.', 'מרכז', 'קל', '32.1054,34.9298', 'https://www.parks.org.il/wp-content/themes/joomi/inc/imgp.php?src=https://static.parks.org.il/wp-content/uploads/2017/09/16-e1512552025368.jpg&width=1176&co=8&q=60', 27, '2026-04-30 19:34:22', '2026-07-29 22:54:43', 'פארק', 'yes', 'https://www.parks.org.il/', 'paid', '08:00 - 17:00'),
(17, 'חוף אכזיב', 'גן לאומי חוף אכזיב מציע שילוב נדיר של חוף ים פראי, לגונות טבעיות ובריכות מים צלולות בין סלעי הכורכר.\r\n\r\nמה רואים בטיול:\r\n- לגונות כחולות ובריכות ים טבעיות המוגנות מהגלים ומאפשרות רחצה רגועה.\r\n- שרידי כפר דייגים עתיק וצמחיית חוף ייחודית המותאמת לרסס המלח.\r\n- חוף ים מוסדר עם שירותי הצלה, מדשאות ואזורי קמפינג ללינת שטח.\r\n- תצפיות מרהיבות לעבר האיים שמול החוף וראש הנקרה שבצפון.\r\n\r\nטיפים חשובים למטייל:\r\n- אם אתם מתכננים לינה בקמפינג, חובה להזמין מקום מראש דרך אתר רשות הטבע.\r\n- יש להביא נעליים להליכה במים בשל הסלעים והקיפודים שעלולים להיות במים.\r\n- החוף מצויד במקלחות, שירותים ונקודות למילוי מים לנוחות המבקרים.\r\n- אנא שמרו על ניקיון החוף והים, מדובר בשמורת טבע ימית מוגנת.', 'צפון', 'קל', '33.0494,35.1017', 'https://www.tiuli.com/image/fd3d3b5e971fe3a2d1b59276d4ba17ec.jpg?&width=1920&height=0', 39, '2026-04-30 19:34:22', '2026-09-08 19:44:30', 'חוף', 'yes', 'https://www.parks.org.il/', 'paid', '08:00 - 17:00 (לינה בתיאום)'),
(18, 'גן לאומי בית שאן', 'אחת הערים העתיקות והמרשימות בעולם שנשתמרו בצורה יוצאת דופן. ביקור באתר הוא מסע בזמן לתקופה הרומית והביזנטית.\r\n\r\nמה רואים בטיול:\r\n- התיאטרון הרומי הענק ושדרת העמודים המפוארת (הקארדו) שנותרה בשלמותה.\r\n- בית המרחץ המפואר הכולל רצפות פסיפס מרהיבות ומערכות חימום עתיקות.\r\n- האמפיתיאטרון ששימש למרוצי סוסים וקרבות גלדיאטורים.\r\n- מיצג הלילה \"לילות שאן\" - מופע אורקולי מרהיב המפיח חיים בעתיקות.\r\n\r\nטיפים חשובים למטייל:\r\n- בקיץ חם מאוד באזור בית שאן, לכן מומלץ לבקר בשעות הבוקר המוקדמות או בערב.\r\n- האתר גדול מאוד, יש להקדיש לפחות 3-4 שעות לסיור מלא בכל חלקיו.\r\n- מומלץ להצטרף לסיור מודרך כדי להבין את המשמעות של כל מבנה בעיר.\r\n- האתר נגיש בחלקו הגדול, אך ישנם קטעים עם אבנים עתיקות שעלולים להקשות על עגלות.', 'צפון', 'קל', '32.5028,35.5023', 'https://www.israel-in-photos.com/wp-content/uploads/2015/01/%D7%91%D7%99%D7%AA-%D7%A9%D7%90%D7%9F-Bet-Shean-5.jpg', 19, '2026-04-30 19:34:22', '2026-07-29 22:56:50', 'אתר היסטורי', 'yes', 'https://www.parks.org.il/', 'paid', '08:00 - 17:00 (בקיץ מומלץ בערב)'),
(19, 'יער שוויץ - תצפית כנרת', 'יער נטוע על המדרונות התלולים מעל העיר טבריה, המציע שבילי הליכה נעימים ותצפיות עוצרות נשימה על הכנרת והגולן.\r\n\r\nמה רואים בטיול:\r\n- מצפורים מעוצבים המשקיפים ישירות על ימת הכנרת מזוויות צילום מושלמות.\r\n- שבילי הליכה קלים העוברים בתוך יער ירוק ומוצל ברוב ימות השנה.\r\n- פינות ישיבה מבודדות בלב הטבע המתאימות למנוחה ולפיקניק שקט.\r\n- פריחה עונתית מרהיבה וצמחיית יער מגוונת שניטעה על ידי קק\"ל.\r\n\r\nטיפים חשובים למטייל:\r\n- היער והתצפיות פתוחים לקהל הרחב ללא תשלום בכל ימות השבוע.\r\n- הדרך ליער עוברת בכביש מפותל ותלול, יש לנהוג בזהירות רבה.\r\n- המקום מושלם לעצירת קפה בדרך לצפון או לטיול קצר ומרענן עם המשפחה.\r\n- היער נקי ומסודר מאוד, אנא הקפידו להשאיר אותו כך בסיום הביקור.', 'צפון', 'קל', '32.7750,35.5340', 'https://www.touristit.co.il/wp-content/uploads/2021/02/152228953_10225519237191476_2327682010300465410_n.jpg', 18, '2026-04-30 19:34:22', '2026-09-09 10:07:27', 'פארק', 'no', '', 'free', '24/7'),
(20, 'פארק אריאל שרון (חירייה)', 'פארק אקולוגי מודרני שהוקם על מה שהיה בעבר אתר הפסולת של המדינה. הפרויקט מהווה דוגמה עולמית לשיקום סביבתי.\r\n\r\nמה רואים בטיול:\r\n- תצפית המרפסת: נקודה המשקיפה ב-360 מעלות על כל גוש דן, הרי השומרון והים.\r\n- שבילי אופניים והליכה רחבים העוברים בלב שטחים ירוקים ואגמים אקולוגיים.\r\n- מרכז המבקרים המציג את תהליך השיקום המדהים של ההר בשיטות טכנולוגיות חדישות.\r\n- שטחים פתוחים רחבים המתאימים להטסת עפיפונים ולפעילויות חוץ לכל המשפחה.\r\n\r\nטיפים חשובים למטייל:\r\n- הכניסה להר עצמו היא ללא תשלום, אך יש להתעדכן בשעות הפתיחה שכן השערים נסגרים אחה\"צ.\r\n- מומלץ להגיע בימים בהם הראות טובה כדי ליהנות מהתצפית המרשימה ביותר בישראל.\r\n- המקום חשוף לחלוטין לשמש ואין בו הרבה צל, הצטיידו בכובעים ובמים.\r\n- הכניסה לכלבים מותרת רק כשהם קשורים ברצועה בכל שטחי הפארק.', 'מרכז', 'קל', '32.0294,34.8251', 'https://img.mako.co.il/2020/12/08/Hiria_08122020_11_autoOrient_w.jpg', 32, '2026-04-30 19:34:22', '2026-07-29 22:53:50', 'פארק', 'no', 'https://www.parksharon.co.il/', 'free', '08:00 - 16:00');

-- --------------------------------------------------------

--
-- Table structure for table `trail_tags`
--

DROP TABLE IF EXISTS `trail_tags`;
CREATE TABLE IF NOT EXISTS `trail_tags` (
  `trail_id` int(11) NOT NULL,
  `tag_id` int(11) NOT NULL,
  PRIMARY KEY (`trail_id`,`tag_id`),
  KEY `tag_id` (`tag_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `trail_tags`
--

INSERT INTO `trail_tags` (`trail_id`, `tag_id`) VALUES
(1, 1),
(4, 1),
(16, 1),
(17, 1),
(20, 1),
(1, 2),
(2, 2),
(6, 2),
(8, 2),
(9, 2),
(10, 2),
(11, 2),
(13, 2),
(15, 2),
(16, 2),
(17, 2),
(4, 4),
(7, 4),
(19, 4),
(5, 5),
(7, 5),
(14, 5),
(19, 5),
(2, 6),
(6, 6),
(7, 6),
(9, 6),
(19, 6),
(2, 7),
(5, 7),
(9, 7),
(11, 7),
(19, 7),
(4, 8),
(8, 8),
(14, 8),
(15, 8),
(16, 8),
(18, 8),
(20, 8),
(1, 10),
(3, 10),
(5, 10),
(13, 10),
(14, 10),
(19, 10),
(20, 10),
(1, 11),
(15, 11),
(4, 12),
(7, 12),
(12, 12),
(15, 12),
(20, 12),
(2, 13),
(3, 13),
(6, 13),
(8, 13),
(10, 13),
(12, 13),
(13, 13),
(16, 13),
(18, 13),
(7, 14),
(11, 14),
(13, 14),
(4, 15),
(7, 15),
(10, 15),
(16, 15),
(17, 15),
(19, 15),
(20, 15),
(12, 16),
(17, 16),
(1, 17),
(2, 17),
(9, 17),
(11, 17),
(13, 17),
(15, 18),
(3, 19),
(5, 19),
(8, 19),
(10, 19),
(14, 19),
(17, 19),
(3, 20),
(5, 20),
(6, 20),
(12, 20),
(14, 20),
(18, 20);

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

DROP TABLE IF EXISTS `users`;
CREATE TABLE IF NOT EXISTS `users` (
  `user_id` int(11) NOT NULL AUTO_INCREMENT,
  `oauth_uid` varchar(100) DEFAULT NULL,
  `auth_provider` varchar(50) DEFAULT 'local',
  `full_name` varchar(100) NOT NULL,
  `email` varchar(100) NOT NULL,
  `password` varchar(255) DEFAULT NULL,
  `role` enum('admin','user') DEFAULT 'user',
  `reset_token_hash` varchar(64) DEFAULT NULL,
  `reset_token_expires_at` datetime DEFAULT NULL,
  `created_at` datetime DEFAULT current_timestamp(),
  PRIMARY KEY (`user_id`),
  UNIQUE KEY `email` (`email`)
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `favorites`
--
ALTER TABLE `favorites`
  ADD CONSTRAINT `favorites_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`) ON DELETE CASCADE,
  ADD CONSTRAINT `favorites_ibfk_2` FOREIGN KEY (`trail_id`) REFERENCES `trails` (`trail_id`) ON DELETE CASCADE;

--
-- Constraints for table `history`
--
ALTER TABLE `history`
  ADD CONSTRAINT `history_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`) ON DELETE CASCADE,
  ADD CONSTRAINT `history_ibfk_2` FOREIGN KEY (`trail_id`) REFERENCES `trails` (`trail_id`) ON DELETE CASCADE;

--
-- Constraints for table `reports`
--
ALTER TABLE `reports`
  ADD CONSTRAINT `reports_trail_fk` FOREIGN KEY (`trail_id`) REFERENCES `trails` (`trail_id`) ON DELETE CASCADE,
  ADD CONSTRAINT `reports_user_fk` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`) ON DELETE CASCADE;

--
-- Constraints for table `reviews`
--
ALTER TABLE `reviews`
  ADD CONSTRAINT `reviews_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`) ON DELETE CASCADE,
  ADD CONSTRAINT `reviews_ibfk_2` FOREIGN KEY (`trail_id`) REFERENCES `trails` (`trail_id`) ON DELETE CASCADE;

--
-- Constraints for table `trail_tags`
--
ALTER TABLE `trail_tags`
  ADD CONSTRAINT `fk_trail_tags_tag` FOREIGN KEY (`tag_id`) REFERENCES `tags` (`tag_id`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_trail_tags_trail` FOREIGN KEY (`trail_id`) REFERENCES `trails` (`trail_id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
