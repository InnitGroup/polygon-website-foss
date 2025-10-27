CREATE TABLE `assets` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(255) NOT NULL,
  PRIMARY KEY (`id`)
);

CREATE TABLE `users` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `username` varchar(255) NOT NULL,
  `password` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `jointime` int(11) NOT NULL,
  `lastonline` int(11) NOT NULL,
  `currency` int(11) NOT NULL DEFAULT 0,
  `nextCurrencyStipend` int(11) NOT NULL,
  `adminlevel` int(11) NOT NULL DEFAULT 0,
  `banned` tinyint(1) NOT NULL DEFAULT 0,
  `twofa` tinyint(1) NOT NULL DEFAULT 0,
  `clientPresenceLocation` int(11) DEFAULT NULL,
  `clientPresencePing` int(11) DEFAULT NULL,
  `clientPresenceType` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`id`),
  FOREIGN KEY (`clientPresenceLocation`) REFERENCES `assets`(`id`)
);

CREATE TABLE `friends` (
  `requesterId` int(11) NOT NULL,
  `receiverId` int(11) NOT NULL,
  `status` int(11) NOT NULL,
  PRIMARY KEY (`requesterId`, `receiverId`),
  FOREIGN KEY (`requesterId`) REFERENCES `users`(`id`),
  FOREIGN KEY (`receiverId`) REFERENCES `users`(`id`)
);

CREATE TABLE `sessions` (
  `userId` int(11) NOT NULL,
  `sessionKey` varchar(255) NOT NULL,
  `csrf` varchar(255) NOT NULL,
  `created` int(11) NOT NULL,
  `lastonline` int(11) NOT NULL,
  `twofaVerified` tinyint(1) NOT NULL,
  `loginIp` varchar(255) NOT NULL,
  `isGameClient` tinyint(1) NOT NULL,
  PRIMARY KEY (`sessionKey`),
  FOREIGN KEY (`userId`) REFERENCES `users`(`id`)
);

CREATE TABLE `GameJobSessions` (
  `userId` int(11) NOT NULL,
  `ticket` varchar(255) NOT NULL,
  `verified` tinyint(1) NOT NULL,
  `timeCreated` int(11) NOT NULL,
  PRIMARY KEY (`ticket`),
  FOREIGN KEY (`userId`) REFERENCES `users`(`id`)
);

CREATE TABLE `bans` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `userId` int(11) NOT NULL,
  `banType` int(11) NOT NULL,
  `timeEnds` int(11) NOT NULL,
  `isDismissed` tinyint(1) NOT NULL,
  `reason` text NOT NULL,
  `adminId` int(11) NOT NULL,
  PRIMARY KEY (`id`),
  FOREIGN KEY (`userId`) REFERENCES `users`(`id`),
  FOREIGN KEY (`adminId`) REFERENCES `users`(`id`)
);

CREATE TABLE `stafflogs` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `time` int(11) NOT NULL,
  `adminId` int(11) NOT NULL,
  `action` text NOT NULL,
  PRIMARY KEY (`id`),
  FOREIGN KEY (`adminId`) REFERENCES `users`(`id`)
);
