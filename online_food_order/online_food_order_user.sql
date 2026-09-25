-- Sanitized sample data (replace real personal data before pushing to GitHub)
DROP TABLE IF EXISTS `user`;
CREATE TABLE `user` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `city` varchar(255) DEFAULT NULL,
  `email_id` varchar(255) DEFAULT NULL,
  `first_name` varchar(255) DEFAULT NULL,
  `last_name` varchar(255) DEFAULT NULL,
  `mobile_no` varchar(255) DEFAULT NULL,
  `password` varchar(255) DEFAULT NULL,
  `pincode` varchar(255) DEFAULT NULL,
  `street` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=latin1;

INSERT INTO `user` VALUES
(1,'Pune','demo.user1@example.com','Demo','UserOne','9000000001','demo123','411001','123 Sample Street, Demo Colony'),
(2,'Pune','demo.user2@example.com','Demo','UserTwo','9000000002','demo123','411002','456 Sample Road, Test Nagar'),
(3,'Mumbai','demo.user3@example.com','Demo','UserThree','9000000003','demo123','400001','789 Sample Avenue, Example Layout');
