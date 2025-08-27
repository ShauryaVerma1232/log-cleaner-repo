echo "user_audit"
echo "================"
echo "This script audits user accounts on the system."
cut -d: -f1 /etc/passwd
echo "================"
echo "group_audit"
echo "================"
echo "This script audits group accounts on the system."
getent group | cut -d: -f1
echo "================"
echo "last logins"
lastlog | head -n 10 
echo "================"
echo "Currently logged in users"
who | head -n 10
echo "================"
echo "home directory usage"
du -sh /home/* | sort -hr | head -n 10
echo "================"
echo "new users added in last 24 hours"
awk -F: -v d="$(date --date= "1 day ago" +%s)" '{ if ($3 >= d) print $1 }' /etc/passwd
echo "================"
