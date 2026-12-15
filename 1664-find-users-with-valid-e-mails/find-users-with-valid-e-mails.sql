SELECT *
FROM Users
WHERE mail REGEXP '^[a-z]+[-a-zA-Z0-9._]*@(?-i)leetcode\\.com$';