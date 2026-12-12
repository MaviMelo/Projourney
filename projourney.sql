/*M!999999\- enable the sandbox mode */ 
-- MariaDB dump 10.20-11.8.10-MariaDB, for debian-linux-gnu (x86_64)
--
-- Host: localhost    Database: projourney
-- ------------------------------------------------------
-- Server version	11.8.10-MariaDB-ubu2404

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*M!100616 SET @OLD_NOTE_VERBOSITY=@@NOTE_VERBOSITY, NOTE_VERBOSITY=0 */;

--
-- Table structure for table `cache`
--

DROP TABLE IF EXISTS `cache`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `cache` (
  `key` varchar(255) NOT NULL,
  `value` mediumtext NOT NULL,
  `expiration` bigint(20) NOT NULL,
  PRIMARY KEY (`key`),
  KEY `cache_expiration_index` (`expiration`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cache`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `cache` WRITE;
/*!40000 ALTER TABLE `cache` DISABLE KEYS */;
INSERT INTO `cache` VALUES
('projourney-server-cache-ef26dab2a6699032790efb9ebf060d1e','i:2;',1797017171),
('projourney-server-cache-ef26dab2a6699032790efb9ebf060d1e:timer','i:1797017171;',1797017171);
/*!40000 ALTER TABLE `cache` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `cache_locks`
--

DROP TABLE IF EXISTS `cache_locks`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `cache_locks` (
  `key` varchar(255) NOT NULL,
  `owner` varchar(255) NOT NULL,
  `expiration` bigint(20) NOT NULL,
  PRIMARY KEY (`key`),
  KEY `cache_locks_expiration_index` (`expiration`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cache_locks`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `cache_locks` WRITE;
/*!40000 ALTER TABLE `cache_locks` DISABLE KEYS */;
/*!40000 ALTER TABLE `cache_locks` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `comments`
--

DROP TABLE IF EXISTS `comments`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `comments` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `user_id` bigint(20) unsigned NOT NULL,
  `course_id` bigint(20) unsigned NOT NULL,
  `content` text NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `comments_user_id_foreign` (`user_id`),
  KEY `comments_course_id_foreign` (`course_id`),
  CONSTRAINT `comments_course_id_foreign` FOREIGN KEY (`course_id`) REFERENCES `courses` (`id`) ON DELETE CASCADE,
  CONSTRAINT `comments_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=13 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `comments`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `comments` WRITE;
/*!40000 ALTER TABLE `comments` DISABLE KEYS */;
INSERT INTO `comments` VALUES
(1,9,4,'Esse Curso é muito bom. O passo a passo dos exercícios são muito explicativos.','2026-12-11 19:52:03','2026-12-11 19:52:03'),
(2,9,4,'Ao final do curso tem um último desafio: fazer deploy de um projeto aplicando os práticas aprendidas no curso. Muito bom.','2026-12-11 19:58:31','2026-12-11 19:58:31'),
(3,9,12,'Apesar da plataforma nativamente em língua inglêsa, há opcão de tradução parcial das páginas do site para português e outras línguas.','2026-12-11 20:32:06','2026-12-11 20:32:06'),
(4,9,19,'Estou gostando do curso.','2026-12-11 20:48:55','2026-12-11 20:48:55'),
(5,10,12,'Comecei a pouco tempo e estou achando interessante.','2026-12-11 21:00:32','2026-12-11 21:00:32'),
(6,10,4,'O curso é exelente.','2026-12-11 21:01:28','2026-12-11 21:01:28'),
(7,10,19,'Alguêm já concluíu o curso?','2026-12-11 21:03:04','2026-12-11 21:03:04'),
(8,11,12,'Os testes para obter as certificações deste curso são muito difíceis? 🧑🏾‍🎓','2026-12-11 21:13:31','2026-12-11 21:14:08'),
(9,11,4,'Estou começando os primeiros exercícios. 👍','2026-12-11 21:17:37','2026-12-11 21:21:46'),
(10,11,12,'Os testes de certificação são pagos? 💲💵','2026-12-11 21:19:06','2026-12-11 21:20:10');
/*!40000 ALTER TABLE `comments` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `courses`
--

DROP TABLE IF EXISTS `courses`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `courses` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(150) NOT NULL,
  `level` enum('básico','intermediário','avançado') NOT NULL,
  `link_course` varchar(250) NOT NULL,
  `description` text DEFAULT NULL,
  `provider` varchar(120) DEFAULT NULL,
  `language` varchar(80) DEFAULT NULL,
  `user_id` bigint(20) unsigned DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `courses_name_unique` (`name`),
  UNIQUE KEY `courses_user_id_name_unique` (`user_id`,`name`),
  KEY `courses_link_course_index` (`link_course`),
  CONSTRAINT `courses_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=21 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `courses`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `courses` WRITE;
/*!40000 ALTER TABLE `courses` DISABLE KEYS */;
INSERT INTO `courses` VALUES
(1,'PHP','básico','https://www.cursoemvideo.com/curso/php-basico/','Introdução à sintaxe e aos fundamentos do PHP para desenvolvimento web. O curso é disponibilizado gratuitamente; a emissão de certificado pode exigir inscrição e está sujeita às condições da plataforma. Informações verificadas em 08/12/2026; condições podem mudar.','Curso em Vídeo','Português',NULL,'2026-12-09 17:10:18','2026-12-09 17:10:18',NULL),
(2,'C#','intermediário','https://learn.microsoft.com/pt-br/training/paths/get-started-c-sharp-part-1/','Roteiro introdutório de C# com sintaxe, variáveis, fluxo de controle e exercícios. O treinamento no Microsoft Learn é gratuito. Não inclui exame nem certificação Microsoft, oferecidos separadamente. Informações verificadas em 08/12/2026; condições podem mudar.','Microsoft Learn','Português',NULL,'2026-12-09 17:10:18','2026-12-09 17:10:18',NULL),
(3,'A Tour of Go','básico','https://go.dev/tour/','Introdução interativa à linguagem Go, com sintaxe, tipos, funções, métodos, interfaces e concorrência. O conteúdo é gratuito. A página oficial não informa emissão de certificado. Informações verificadas em 08/12/2026; condições podem mudar.','Go','Inglês',NULL,'2026-12-09 17:10:18','2026-12-09 17:10:18',NULL),
(4,'Administração Avançada de Sistemas Operacionais (Profº. Adriano H. de Melo)','avançado','https://github.com/adrianohmf/ADM-Avan-ada-de-SO#administra%C3%A7%C3%A3o-avan%C3%A7ada-de-sistemas-operacionais','Material de estudo sobre administração avançada de sistemas operacionais. Disponibilizado em repositório público, sem certificado vinculado ao conteúdo. Informações verificadas em 08/12/2026; condições podem mudar.','Material acadêmico no GitHub','Português',NULL,'2026-12-09 17:10:18','2026-12-09 17:10:18',NULL),
(5,'CS50x — Introduction to Computer Science','básico','https://cs50.harvard.edu/x/','Introdução à ciência da computação e à programação, com abstração, algoritmos, estruturas de dados, C, Python, SQL e desenvolvimento web. O conteúdo OpenCourseWare é gratuito. O certificado verificado do edX é separado e pago; o certificado do CS50 segue requisitos próprios. Informações verificadas em 08/12/2026; condições podem mudar.','Harvard University','Inglês',NULL,'2026-12-09 17:10:18','2026-12-09 17:10:18',NULL),
(6,'CS50 SQL — Introduction to Databases','intermediário','https://cs50.harvard.edu/sql/','Modelagem, consulta e administração de bancos de dados relacionais com SQL, incluindo SQLite, MySQL e PostgreSQL. O conteúdo é gratuito. As opções de certificado seguem os requisitos publicados pelo CS50 e pelas plataformas parceiras. Informações verificadas em 08/12/2026; condições podem mudar.','Harvard University','Inglês',NULL,'2026-12-09 17:10:18','2026-12-09 17:10:18',NULL),
(7,'CS50 Web — Web Programming with Python and JavaScript','intermediário','https://cs50.harvard.edu/web/','Desenvolvimento de aplicações web com Python, JavaScript, Django, SQL, APIs e interfaces de usuário. Recomenda-se concluir CS50x ou ter experiência prévia com programação. O conteúdo é gratuito; certificados seguem os requisitos do CS50 e das plataformas parceiras. Informações verificadas em 08/12/2026; condições podem mudar.','Harvard University','Inglês',NULL,'2026-12-09 17:10:18','2026-12-09 17:10:18',NULL),
(8,'Full Stack Open','intermediário','https://fullstackopen.com/en/','Desenvolvimento web moderno com JavaScript, React, Node.js, APIs, testes e bancos de dados, com exercícios práticos. O conteúdo é gratuito. Certificado e créditos acadêmicos dependem da conclusão dos exercícios e das regras da universidade. Informações verificadas em 08/12/2026; condições podem mudar.','University of Helsinki','Inglês',NULL,'2026-12-09 17:10:18','2026-12-09 17:10:18',NULL),
(9,'The Odin Project — Foundations','básico','https://www.theodinproject.com/paths/foundations/courses/foundations','Currículo introdutório de desenvolvimento web com HTML, CSS, JavaScript, Git e projetos práticos. O conteúdo é gratuito e aberto. O projeto não oferece certificado formal. Informações verificadas em 08/12/2026; condições podem mudar.','The Odin Project','Inglês',NULL,'2026-12-09 17:10:18','2026-12-09 17:10:18',NULL),
(10,'freeCodeCamp — Back End Development and APIs','intermediário','https://www.freecodecamp.org/learn/back-end-development-and-apis/','Desenvolvimento de aplicações e APIs com Node.js, Express, npm, MongoDB e Mongoose. O conteúdo e a certificação são gratuitos, condicionados aos projetos exigidos e às regras de honestidade acadêmica da plataforma. Informações verificadas em 08/12/2026; condições podem mudar.','freeCodeCamp','Inglês',NULL,'2026-12-09 17:10:18','2026-12-09 17:10:18',NULL),
(11,'freeCodeCamp — Relational Database','intermediário','https://www.freecodecamp.org/learn/relational-database/','Prática com Bash, PostgreSQL, SQL e Git por meio de exercícios e projetos. O conteúdo e a certificação são gratuitos, condicionados aos projetos exigidos e às regras de honestidade acadêmica da plataforma. Informações verificadas em 08/12/2026; condições podem mudar.','freeCodeCamp','Inglês',NULL,'2026-12-09 17:10:18','2026-12-09 17:10:18',NULL),
(12,'Cisco Networking Basics','básico','https://www.netacad.com/courses/networking-basics','Fundamentos de redes, dispositivos, protocolos, endereçamento e comunicação entre sistemas. A página oficial identifica o curso on-line como gratuito. Eventuais distintivos ou comprovações de conclusão não equivalem a uma certificação profissional Cisco. Informações verificadas em 08/12/2026; condições podem mudar.','Cisco Networking Academy','Inglês',NULL,'2026-12-09 17:10:18','2026-12-09 17:10:18',NULL),
(13,'Microsoft Azure Fundamentals — Cloud Concepts','básico','https://learn.microsoft.com/pt-br/training/paths/microsoft-azure-fundamentals-describe-cloud-concepts/','Conceitos de computação em nuvem, modelos de serviço e implantação e introdução aos serviços do Azure. O treinamento é gratuito. O exame AZ-900 e a certificação Microsoft são separados e não estão incluídos gratuitamente. Informações verificadas em 08/12/2026; condições podem mudar.','Microsoft Learn','Português',NULL,'2026-12-09 17:10:18','2026-12-09 17:10:18',NULL),
(14,'Android Basics with Compose','básico','https://developer.android.com/courses/android-basics-compose/course','Curso autoguiado de Kotlin e desenvolvimento Android com Jetpack Compose, incluindo interfaces, REST, Room, SQL e WorkManager. A página consultada não confirmou explicitamente gratuidade integral nem emissão de certificado; consulte as condições atuais antes de divulgar esses benefícios. Informações verificadas em 08/12/2026; condições podem mudar.','Google','Inglês',NULL,'2026-12-09 17:10:18','2026-12-09 17:10:18',NULL),
(15,'MDN — Learn Web Development','básico','https://developer.mozilla.org/en-US/docs/Learn_web_development','Trilha de aprendizagem de desenvolvimento web com HTML, CSS, JavaScript, acessibilidade e ferramentas. O material educacional é aberto e gratuito. Não há certificado formal associado ao conteúdo. Informações verificadas em 08/12/2026; condições podem mudar.','MDN Web Docs','Inglês',NULL,'2026-12-09 17:10:18','2026-12-09 17:10:18',NULL),
(16,'CS50P — Introduction to Programming with Python','básico','https://cs50.harvard.edu/python/','Introdução à programação com Python, incluindo funções, variáveis, condicionais, laços, exceções, bibliotecas, testes e expressões regulares. O conteúdo é gratuito. As opções de certificado seguem os requisitos publicados pelo CS50 e pelas plataformas parceiras. Informações verificadas em 08/12/2026; condições podem mudar.','Harvard University','Inglês',NULL,'2026-12-09 17:10:18','2026-12-09 17:10:18',NULL),
(17,'CS50AI — Introduction to Artificial Intelligence with Python','avançado','https://cs50.harvard.edu/ai/','Conceitos e algoritmos de inteligência artificial com projetos em Python. Pré-requisito: CS50x ou pelo menos um ano de experiência com Python. O conteúdo é gratuito; certificados seguem os requisitos do CS50 e das plataformas parceiras. Informações verificadas em 08/12/2026; condições podem mudar.','Harvard University','Inglês',NULL,'2026-12-09 17:10:18','2026-12-09 17:10:18',NULL),
(18,'CS50 Cybersecurity — Introduction to Cybersecurity','intermediário','https://cs50.harvard.edu/cybersecurity/','Introdução à segurança da informação para públicos técnicos e não técnicos, abordando proteção de contas, dados, sistemas e privacidade. O conteúdo é gratuito; certificados seguem os requisitos do CS50 e das plataformas parceiras. Informações verificadas em 08/12/2026; condições podem mudar.','Harvard University','Inglês',NULL,'2026-12-09 17:10:18','2026-12-09 17:10:18',NULL),
(19,'Docker Get Started','básico','https://docs.docker.com/get-started/','Material prático oficial sobre imagens, contêineres, Dockerfile, volumes, redes e publicação de aplicações. O conteúdo é gratuito. Trata-se de documentação e tutorial prático, sem certificado associado. Informações verificadas em 08/12/2026; condições podem mudar.','Docker','Inglês',NULL,'2026-12-09 17:10:18','2026-12-09 17:10:18',NULL),
(20,'Kubernetes Basics','intermediário','https://kubernetes.io/docs/tutorials/kubernetes-basics/','Tutorial oficial sobre clusters, implantações, pods, serviços, escalonamento e atualização de aplicações no Kubernetes. O conteúdo é gratuito e não inclui exames ou certificações CNCF. Informações verificadas em 08/12/2026; condições podem mudar.','Kubernetes','Inglês; Português; Outros*.',NULL,'2026-12-09 17:10:18','2026-12-09 17:10:18',NULL);
/*!40000 ALTER TABLE `courses` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `failed_jobs`
--

DROP TABLE IF EXISTS `failed_jobs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `failed_jobs` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `uuid` varchar(255) NOT NULL,
  `connection` varchar(255) NOT NULL,
  `queue` varchar(255) NOT NULL,
  `payload` longtext NOT NULL,
  `exception` longtext NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`),
  KEY `failed_jobs_connection_queue_failed_at_index` (`connection`,`queue`,`failed_at`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `failed_jobs`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `failed_jobs` WRITE;
/*!40000 ALTER TABLE `failed_jobs` DISABLE KEYS */;
/*!40000 ALTER TABLE `failed_jobs` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `job_batches`
--

DROP TABLE IF EXISTS `job_batches`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `job_batches` (
  `id` varchar(255) NOT NULL,
  `name` varchar(255) NOT NULL,
  `total_jobs` int(11) NOT NULL,
  `pending_jobs` int(11) NOT NULL,
  `failed_jobs` int(11) NOT NULL,
  `failed_job_ids` longtext NOT NULL,
  `options` mediumtext DEFAULT NULL,
  `cancelled_at` int(11) DEFAULT NULL,
  `created_at` int(11) NOT NULL,
  `finished_at` int(11) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `job_batches`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `job_batches` WRITE;
/*!40000 ALTER TABLE `job_batches` DISABLE KEYS */;
/*!40000 ALTER TABLE `job_batches` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `jobs`
--

DROP TABLE IF EXISTS `jobs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `jobs` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `queue` varchar(255) NOT NULL,
  `payload` longtext NOT NULL,
  `attempts` smallint(5) unsigned NOT NULL,
  `reserved_at` int(10) unsigned DEFAULT NULL,
  `available_at` int(10) unsigned NOT NULL,
  `created_at` int(10) unsigned NOT NULL,
  PRIMARY KEY (`id`),
  KEY `jobs_queue_index` (`queue`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `jobs`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `jobs` WRITE;
/*!40000 ALTER TABLE `jobs` DISABLE KEYS */;
/*!40000 ALTER TABLE `jobs` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `migrations`
--

DROP TABLE IF EXISTS `migrations`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `migrations` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `migration` varchar(255) NOT NULL,
  `batch` int(11) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=14 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `migrations`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `migrations` WRITE;
/*!40000 ALTER TABLE `migrations` DISABLE KEYS */;
INSERT INTO `migrations` VALUES
(1,'0001_01_01_000000_create_users_table',1),
(2,'0001_01_01_000001_create_cache_table',1),
(3,'0001_01_01_000002_create_jobs_table',1),
(4,'2024_01_01_000000_create_passkeys_table',1),
(5,'2025_08_14_170933_add_two_factor_columns_to_users_table',1),
(6,'2026_05_28_011606_create_personal_access_tokens_table',1),
(7,'2026_05_28_013548_add_two_factor_columns_to_users_table',1),
(8,'2026_06_06_142710_create_trails_table',1),
(9,'2026_06_06_143439_create_courses_table',1),
(10,'2026_06_06_154955_create_trail_courses_table',1),
(11,'2026_06_06_202646_create_user_trails_table',1),
(12,'2026_09_08_040454_ratings',1),
(13,'2026_09_21_230125_create_comments_table',1);
/*!40000 ALTER TABLE `migrations` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `passkeys`
--

DROP TABLE IF EXISTS `passkeys`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `passkeys` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `user_id` bigint(20) unsigned NOT NULL,
  `name` varchar(255) NOT NULL,
  `credential_id` varchar(255) NOT NULL,
  `credential` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL CHECK (json_valid(`credential`)),
  `last_used_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `passkeys_credential_id_unique` (`credential_id`),
  KEY `passkeys_user_id_index` (`user_id`),
  CONSTRAINT `passkeys_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `passkeys`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `passkeys` WRITE;
/*!40000 ALTER TABLE `passkeys` DISABLE KEYS */;
/*!40000 ALTER TABLE `passkeys` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `password_reset_tokens`
--

DROP TABLE IF EXISTS `password_reset_tokens`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `password_reset_tokens` (
  `email` varchar(255) NOT NULL,
  `token` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`email`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `password_reset_tokens`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `password_reset_tokens` WRITE;
/*!40000 ALTER TABLE `password_reset_tokens` DISABLE KEYS */;
/*!40000 ALTER TABLE `password_reset_tokens` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `personal_access_tokens`
--

DROP TABLE IF EXISTS `personal_access_tokens`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `personal_access_tokens` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `tokenable_type` varchar(255) NOT NULL,
  `tokenable_id` bigint(20) unsigned NOT NULL,
  `name` text NOT NULL,
  `token` varchar(64) NOT NULL,
  `abilities` text DEFAULT NULL,
  `last_used_at` timestamp NULL DEFAULT NULL,
  `expires_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `personal_access_tokens_token_unique` (`token`),
  KEY `personal_access_tokens_tokenable_type_tokenable_id_index` (`tokenable_type`,`tokenable_id`),
  KEY `personal_access_tokens_expires_at_index` (`expires_at`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `personal_access_tokens`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `personal_access_tokens` WRITE;
/*!40000 ALTER TABLE `personal_access_tokens` DISABLE KEYS */;
/*!40000 ALTER TABLE `personal_access_tokens` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `ratings`
--

DROP TABLE IF EXISTS `ratings`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `ratings` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `user_id` bigint(20) unsigned NOT NULL,
  `course_id` bigint(20) unsigned NOT NULL,
  `rating` tinyint(3) unsigned NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `ratings_user_id_course_id_unique` (`user_id`,`course_id`),
  KEY `ratings_course_id_foreign` (`course_id`),
  CONSTRAINT `ratings_course_id_foreign` FOREIGN KEY (`course_id`) REFERENCES `courses` (`id`) ON DELETE CASCADE,
  CONSTRAINT `ratings_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=23 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `ratings`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `ratings` WRITE;
/*!40000 ALTER TABLE `ratings` DISABLE KEYS */;
INSERT INTO `ratings` VALUES
(7,9,4,5,'2026-12-11 19:48:38','2026-12-11 19:48:38'),
(8,9,12,3,'2026-12-11 20:23:35','2026-12-11 20:49:45'),
(9,9,19,3,'2026-12-11 20:33:41','2026-12-11 20:33:41'),
(10,9,20,2,'2026-12-11 20:35:06','2026-12-11 20:35:16'),
(11,10,12,2,'2026-12-11 20:59:36','2026-12-11 20:59:36'),
(12,10,4,5,'2026-12-11 21:06:18','2026-12-11 21:06:18'),
(13,10,19,1,'2026-12-11 21:06:22','2026-12-11 21:06:22'),
(14,10,20,1,'2026-12-11 21:06:24','2026-12-11 21:06:24'),
(15,11,12,2,'2026-12-11 21:14:40','2026-12-11 21:14:51'),
(16,11,4,5,'2026-12-11 21:15:06','2026-12-11 21:15:06'),
(17,11,19,4,'2026-12-11 21:24:04','2026-12-11 21:24:04'),
(18,11,20,3,'2026-12-11 21:24:10','2026-12-11 21:24:10'),
(19,12,12,4,'2026-12-12 01:34:05','2026-12-12 01:34:05'),
(20,12,4,5,'2026-12-12 01:34:12','2026-12-12 01:34:12'),
(21,12,19,3,'2026-12-12 01:34:17','2026-12-12 01:34:17'),
(22,12,20,4,'2026-12-12 01:34:20','2026-12-12 01:34:27');
/*!40000 ALTER TABLE `ratings` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `sessions`
--

DROP TABLE IF EXISTS `sessions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `sessions` (
  `id` varchar(255) NOT NULL,
  `user_id` bigint(20) unsigned DEFAULT NULL,
  `ip_address` varchar(45) DEFAULT NULL,
  `user_agent` text DEFAULT NULL,
  `payload` longtext NOT NULL,
  `last_activity` int(11) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `sessions_user_id_index` (`user_id`),
  KEY `sessions_last_activity_index` (`last_activity`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sessions`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `sessions` WRITE;
/*!40000 ALTER TABLE `sessions` DISABLE KEYS */;
INSERT INTO `sessions` VALUES
('bRvheoiXVTBASJr3AEq28sIidvvMjW6zkvEGEvm1',9,'172.18.0.1','Mozilla/5.0 (X11; Linux x86_64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/159.0.0.0 Safari/537.36','eyJfdG9rZW4iOiJ4QUZXdExNWEh1b25zWEI5UlVhcHd2OVo3a0Q3dVFvZk4xbGE1d2VFIiwiX2ZsYXNoIjp7Im9sZCI6W10sIm5ldyI6W119LCJfcHJldmlvdXMiOnsidXJsIjoiaHR0cDpcL1wvbG9jYWxob3N0XC9hcGlcL2NvbW1lbnRzP2NvdXJzZV9pZD0xMiIsInJvdXRlIjoiYXBpLmNvbW1lbnRzLmluZGV4In0sImxvZ2luX3dlYl81OWJhMzZhZGRjMmIyZjk0MDE1ODBmMDE0YzdmNThlYTRlMzA5ODlkIjo5LCJwYXNzd29yZF9oYXNoX3dlYiI6IjI0NGMzMWQ4OWVmMTg5NWY4OWFhYzk5NGI1ZmYwOGY4MzAwNDcyOWY5NzAzOGZhYjM3Yjk2ZTllMTJhZGI3NTYifQ==',1797038277),
('MBC5HDqqev5L29WcGGLgSSn4jzKJBNJWIP7JL8WL',12,'172.18.0.1','Mozilla/5.0 (X11; Linux x86_64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/159.0.0.0 Safari/537.36','eyJfdG9rZW4iOiJqTlh5S0R5MG9TNVJUSGh2QVZaa2RseEw5eDhZN2VCQ00zNkw4dDBWIiwiX3ByZXZpb3VzIjp7InVybCI6Imh0dHA6XC9cL2xvY2FsaG9zdFwvYXBpXC9jb21tZW50cz9jb3Vyc2VfaWQ9NCIsInJvdXRlIjoiYXBpLmNvbW1lbnRzLmluZGV4In0sIl9mbGFzaCI6eyJvbGQiOltdLCJuZXciOltdfSwibG9naW5fd2ViXzU5YmEzNmFkZGMyYjJmOTQwMTU4MGYwMTRjN2Y1OGVhNGUzMDk4OWQiOjEyLCJwYXNzd29yZF9oYXNoX3dlYiI6ImQ5MGMzN2M4ZjhhMDIzNWUwMTE0Njk1OGMxMzVjZmEwNzY4M2QzY2E0ZjAyZjJhM2EzYTcxOWYxZDcwYjYxMDAifQ==',1797039290);
/*!40000 ALTER TABLE `sessions` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `trail_courses`
--

DROP TABLE IF EXISTS `trail_courses`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `trail_courses` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `trail_id` bigint(20) unsigned NOT NULL,
  `course_id` bigint(20) unsigned NOT NULL,
  `position` int(10) unsigned NOT NULL DEFAULT 0,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `trail_courses_trail_id_course_id_unique` (`trail_id`,`course_id`),
  KEY `trail_courses_course_id_foreign` (`course_id`),
  CONSTRAINT `trail_courses_course_id_foreign` FOREIGN KEY (`course_id`) REFERENCES `courses` (`id`) ON DELETE CASCADE,
  CONSTRAINT `trail_courses_trail_id_foreign` FOREIGN KEY (`trail_id`) REFERENCES `trails` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=52 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `trail_courses`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `trail_courses` WRITE;
/*!40000 ALTER TABLE `trail_courses` DISABLE KEYS */;
INSERT INTO `trail_courses` VALUES
(1,1,14,1,'2026-12-09 17:10:18','2026-12-09 17:10:18'),
(2,2,5,1,'2026-12-09 17:10:18','2026-12-09 17:10:18'),
(3,2,16,2,'2026-12-09 17:10:18','2026-12-09 17:10:18'),
(4,2,1,3,'2026-12-09 17:10:18','2026-12-09 17:10:18'),
(5,2,2,4,'2026-12-09 17:10:18','2026-12-09 17:10:18'),
(6,2,3,5,'2026-12-09 17:10:18','2026-12-09 17:10:18'),
(7,2,6,6,'2026-12-09 17:10:18','2026-12-09 17:10:18'),
(8,2,10,7,'2026-12-09 17:10:18','2026-12-09 17:10:18'),
(9,2,7,8,'2026-12-09 17:10:18','2026-12-09 17:10:18'),
(10,3,5,1,'2026-12-09 17:10:18','2026-12-09 17:10:18'),
(11,3,15,2,'2026-12-09 17:10:18','2026-12-09 17:10:18'),
(12,3,9,3,'2026-12-09 17:10:18','2026-12-09 17:10:18'),
(13,3,6,4,'2026-12-09 17:10:18','2026-12-09 17:10:18'),
(14,3,1,5,'2026-12-09 17:10:18','2026-12-09 17:10:18'),
(15,3,7,6,'2026-12-09 17:10:18','2026-12-09 17:10:18'),
(16,3,8,7,'2026-12-09 17:10:18','2026-12-09 17:10:18'),
(17,4,15,1,'2026-12-09 17:10:18','2026-12-09 17:10:18'),
(18,4,9,2,'2026-12-09 17:10:18','2026-12-09 17:10:18'),
(19,4,10,3,'2026-12-09 17:10:18','2026-12-09 17:10:18'),
(20,4,8,4,'2026-12-09 17:10:18','2026-12-09 17:10:18'),
(21,5,12,1,'2026-12-09 17:10:18','2026-12-09 17:10:18'),
(22,6,6,1,'2026-12-09 17:10:18','2026-12-09 17:10:18'),
(23,6,11,2,'2026-12-09 17:10:18','2026-12-09 17:10:18'),
(24,7,13,1,'2026-12-09 17:10:18','2026-12-09 17:10:18'),
(25,7,19,2,'2026-12-09 17:10:18','2026-12-09 17:10:18'),
(26,7,20,3,'2026-12-09 17:10:18','2026-12-09 17:10:18'),
(27,8,12,1,'2026-12-09 17:10:18','2026-12-09 17:10:18'),
(28,8,4,2,'2026-12-09 17:10:18','2026-12-09 17:10:18'),
(29,8,19,3,'2026-12-09 17:10:18','2026-12-09 17:10:18'),
(30,8,20,4,'2026-12-09 17:10:18','2026-12-09 17:10:18'),
(31,9,15,1,'2026-12-09 17:10:18','2026-12-09 17:10:18'),
(32,9,9,2,'2026-12-09 17:10:18','2026-12-09 17:10:18'),
(33,10,16,1,'2026-12-09 17:10:18','2026-12-09 17:10:18'),
(34,10,5,2,'2026-12-09 17:10:18','2026-12-09 17:10:18'),
(35,10,17,3,'2026-12-09 17:10:18','2026-12-09 17:10:18'),
(36,11,12,1,'2026-12-09 17:10:18','2026-12-09 17:10:18'),
(37,11,18,2,'2026-12-09 17:10:18','2026-12-09 17:10:18'),
(38,12,19,1,'2026-12-09 17:10:18','2026-12-09 17:10:18'),
(39,12,20,2,'2026-12-09 17:10:18','2026-12-09 17:10:18'),
(49,26,4,0,'2026-12-11 19:48:31','2026-12-11 19:48:31'),
(50,26,12,0,'2026-12-11 20:23:29','2026-12-11 20:23:29'),
(51,26,19,0,'2026-12-11 20:33:00','2026-12-11 20:33:00');
/*!40000 ALTER TABLE `trail_courses` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `trails`
--

DROP TABLE IF EXISTS `trails`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `trails` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(150) NOT NULL,
  `description` text DEFAULT NULL,
  `user_id` bigint(20) unsigned DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `trails_user_id_name_unique` (`user_id`,`name`),
  CONSTRAINT `trails_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=29 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `trails`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `trails` WRITE;
/*!40000 ALTER TABLE `trails` DISABLE KEYS */;
INSERT INTO `trails` VALUES
(1,'Desenvolvimento Mobile','Fundamentos de Kotlin e desenvolvimento de aplicativos Android com Jetpack Compose.',NULL,'2026-12-09 17:10:18','2026-12-09 17:10:18'),
(2,'Desenvolvimento Backend','Base de programação, bancos de dados e construção de aplicações e APIs no servidor.',NULL,'2026-12-09 17:10:18','2026-12-09 17:10:18'),
(3,'Desenvolvimento Full Stack (Web)','Formação integrada em frontend, backend, banco de dados e projetos web.',NULL,'2026-12-09 17:10:18','2026-12-09 17:10:18'),
(4,'Desenvolvimento Web (Node.js)','Desenvolvimento web com JavaScript, Node.js, APIs REST e React.',NULL,'2026-12-09 17:10:18','2026-12-09 17:10:18'),
(5,'Interconexão e Serviços de Redes (ISR)','Fundamentos de redes, endereçamento, protocolos e comunicação entre dispositivos.',NULL,'2026-12-09 17:10:18','2026-12-09 17:10:18'),
(6,'Gerenciamento de Banco de Dados (SQL)','Modelagem, consulta e administração de bancos de dados relacionais com SQL.',NULL,'2026-12-09 17:10:18','2026-12-09 17:10:18'),
(7,'Computação em Nuvem (Cloud Computing)','Conceitos de computação em nuvem, contêineres e orquestração de aplicações.',NULL,'2026-12-09 17:10:18','2026-12-09 17:10:18'),
(8,'Administração de Sistemas (SysAdmin)','Redes, administração de sistemas operacionais e operação de aplicações em contêineres.',NULL,'2026-12-09 17:10:18','2026-12-09 17:10:18'),
(9,'Desenvolvimento Frontend (Web)','Fundamentos de HTML, CSS, JavaScript, acessibilidade e construção de interfaces web.',NULL,'2026-12-09 17:10:18','2026-12-09 17:10:18'),
(10,'Inteligência Artificial com Python','Fundamentos de Python e ciência da computação antes do estudo de algoritmos de inteligência artificial.',NULL,'2026-12-09 17:10:18','2026-12-09 17:10:18'),
(11,'Segurança da Informação','Fundamentos de redes e proteção de contas, dados, sistemas e privacidade.',NULL,'2026-12-09 17:10:18','2026-12-09 17:10:18'),
(12,'DevOps e Infraestrutura','Conteinerização e orquestração para empacotamento, implantação e operação de aplicações.',NULL,'2026-12-09 17:10:18','2026-12-09 17:10:18'),
(13,'Minha Trilha Personalizada',NULL,1,'2026-12-09 17:10:19','2026-12-09 17:10:19'),
(14,'Minha Trilha Personalizada',NULL,2,'2026-12-09 17:10:19','2026-12-09 17:10:19'),
(25,'Minha Trilha Personalizada',NULL,11,'2026-12-11 19:35:32','2026-12-11 19:35:32'),
(26,'Nova Trilha Pessoal.',NULL,9,'2026-12-11 19:47:47','2026-12-11 19:47:47'),
(28,'Minha Trilha Personalizada',NULL,12,'2026-12-12 01:31:54','2026-12-12 01:31:54');
/*!40000 ALTER TABLE `trails` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `user_trails`
--

DROP TABLE IF EXISTS `user_trails`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `user_trails` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `user_id` bigint(20) unsigned NOT NULL,
  `trail_id` bigint(20) unsigned NOT NULL,
  `progress` enum('Inscrito','Cursando','Suspenso','Concluído') NOT NULL DEFAULT 'Inscrito',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `user_trails_trail_id_foreign` (`trail_id`),
  KEY `user_trails_user_id_trail_id_index` (`user_id`,`trail_id`),
  CONSTRAINT `user_trails_trail_id_foreign` FOREIGN KEY (`trail_id`) REFERENCES `trails` (`id`) ON DELETE CASCADE,
  CONSTRAINT `user_trails_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=24 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `user_trails`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `user_trails` WRITE;
/*!40000 ALTER TABLE `user_trails` DISABLE KEYS */;
INSERT INTO `user_trails` VALUES
(1,1,13,'Inscrito','2026-12-09 17:10:19','2026-12-09 17:10:19'),
(2,2,14,'Inscrito','2026-12-09 17:10:19','2026-12-09 17:10:19'),
(16,11,25,'Inscrito','2026-12-11 19:35:32','2026-12-11 19:35:32'),
(17,9,26,'Inscrito','2026-12-11 19:47:47','2026-12-11 19:47:47'),
(18,9,8,'Inscrito','2026-12-11 20:34:56','2026-12-11 20:34:56'),
(19,10,8,'Inscrito','2026-12-11 20:59:18','2026-12-11 20:59:18'),
(20,11,8,'Inscrito','2026-12-11 21:10:33','2026-12-11 21:10:33'),
(22,12,28,'Inscrito','2026-12-12 01:31:54','2026-12-12 01:31:54'),
(23,12,8,'Inscrito','2026-12-12 01:33:11','2026-12-12 01:33:11');
/*!40000 ALTER TABLE `user_trails` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `users`
--

DROP TABLE IF EXISTS `users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `users` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `google_id` varchar(255) DEFAULT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(255) DEFAULT NULL,
  `two_factor_confirmed_at` text DEFAULT NULL,
  `two_factor_recovery_codes` text DEFAULT NULL,
  `two_factor_secret` text DEFAULT NULL,
  `role` enum('user','admin','root') NOT NULL DEFAULT 'user',
  `birth_date` date DEFAULT NULL,
  `phone` varchar(30) DEFAULT NULL,
  `avatar` varchar(255) DEFAULT NULL,
  `remember_token` varchar(100) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `users_email_unique` (`email`),
  UNIQUE KEY `users_google_id_unique` (`google_id`)
) ENGINE=InnoDB AUTO_INCREMENT=13 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `users`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `users` WRITE;
/*!40000 ALTER TABLE `users` DISABLE KEYS */;
INSERT INTO `users` VALUES
(1,'Administrador Root','root@email.com',NULL,'2026-12-09 17:10:19','$2y$12$IXL2Z7YNmBvCKpRD7TQz3egSdL8WIt0oSo0qOVCIcjhayLVWzAVH6',NULL,NULL,NULL,'root','1986-04-10','(762) 284-3510',NULL,'fcJO0F5H78','2026-12-09 17:10:19','2026-12-09 17:10:19'),
(2,'Administrador 01','adm@email.com',NULL,'2026-12-09 17:10:19','$2y$12$oSpb6ncDyWSf3xj1egZVCO3PcqUKcE5ExUQZtBq1U45Wesxbt0WiS',NULL,NULL,NULL,'admin','2000-07-16','1-863-831-0528',NULL,'9rmLfsQ3QD','2026-12-09 17:10:19','2026-12-09 17:10:19'),
(9,'Maria Silva','teste@email.com',NULL,NULL,'$2y$12$VW30/CyW.fjeBuTVSLsTYOtTjWbz2OS8IlDymyOytZ6oYRT/30iRm',NULL,NULL,NULL,'user','2000-01-11','81 98888-8888','perfis/h280VBsPrWUShEKU3BBdgtP7qTJu8JVyRpE1tfaV.jpg',NULL,'2026-12-11 19:33:08','2026-12-11 19:45:07'),
(10,'João Carlos','teste@email.com1',NULL,NULL,'$2y$12$84IM6HWDuXKHkmXEQsdzde5M/tNkKEIhcLhEQNi6QhsnAphKEXeae',NULL,NULL,NULL,'user',NULL,NULL,'perfis/qfP60SjwD9zvHPc9gt6hlxnHYvpg2HfyyjGgxkKE.jpg',NULL,'2026-12-11 19:34:10','2026-12-11 20:56:47'),
(11,'Ana Elena','teste@email.com2',NULL,NULL,'$2y$12$Jj4WRODzr5FG127xVxXLOOD/4RxedHurmRZLvdK611DFT2irPCaie',NULL,NULL,NULL,'user',NULL,NULL,'perfis/w7bnSPFimxqlzwliJOkor5hnwdLp3JQy6XgQeHho.jpg',NULL,'2026-12-11 19:35:32','2026-12-11 21:10:06'),
(12,'Maviael Melo','maviaelmelo330@gmail.com','105863212848143539049','2026-12-12 01:31:54','$2y$12$3aXbb8wW6HMwsXc5QH382.VIzf32B1eKzFh57iUQp00Fccf2IEyq2',NULL,NULL,NULL,'user',NULL,NULL,NULL,NULL,'2026-12-12 01:31:54','2026-12-12 01:32:10');
/*!40000 ALTER TABLE `users` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*M!100616 SET NOTE_VERBOSITY=@OLD_NOTE_VERBOSITY */;

-- Dump completed on 2026-12-12  2:00:00
