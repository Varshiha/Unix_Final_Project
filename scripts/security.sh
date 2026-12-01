#!/bin/bash

# PC-REBIRTH SECURITY-VERIFICATION SCRIPT

echo "================================"
echo "PC-REBIRTH SECURITY CHECK"
echo "================================"

# Check PASS or FAIL function
check() {
	if [ "$2" = "true" ]; then
		echo "PASS: $1"
	else
		echo "FAIL: $1"
		FAILURES=$((FAILURES + 1))
	fi
}

FAILURES=0

# USER ACCOUNTS
echo ""
echo "===== USER ACCOUNTS ====="

id administrator &>/dev/null
check "Administrator exists." "$([ $? -eq 0 ] && echo true || echo false)"

id technician &>/dev/null
check "Technician exists." "$([ $? -eq 0 ] && echo true || echo false)"

id customer &>/dev/null
check "Customer exists." "$([ $? -eq 0 ] && echo true || echo false)"

# GROUP MEMBERSHIP

echo ""
echo "===== GROUP MEMBERSHIP ====="

getent group Technicians &>/dev/null
check "Technician group exists." "$([ $? -eq 0 ] && echo true || echo false)"

id -nG technician | tr ' ' '\n' | grep -qx Technicians
check "Technician membership is correct." "$([ $? -eq 0 ] && echo true || echo false)"

if ! id -nG customer | grep -qw sudo; then
	check "Customer has no sudo membership." true
else
	check "Customer has no sudo membership." false
fi

# ADMINISTRATIVE PRIVILEGES
echo ""
echo "===== ADMINISTRATIVE PRIVILEGES ====="

sudo -l -U administrator &>/dev/null
check "Administrator has sudo authorization." "$([ $? -eq 0 ] && echo true || echo false)"

if sudo -l -U technician 2>/dev/null | grep -q 'not allowed';
then
	check "Technician has no sudo authorization." true
else
	check "Technician sudo restriction requires manual verification." false
fi

if sudo -l -U customer 2>/dev/null | grep -q 'not allowed'; then
	check "Customer has no sudo authorization." true
else
	check "Customer sudo restriction requires manual verification." false
fi

# DIRECTORY PERMISSIONS
echo ""
echo "===== DIRECTORY PERMISSIONS ====="

if [ "$(stat -c '%U:%G' /opt/pc-rebirth/scripts)" = "root:Technicians" ]; then
	check "Scripts ownership is correct." true
else
	check "Scripts ownership is correct." false
fi


if [ "$(stat -c '%a' /opt/pc-rebirth/scripts)" = "750" ]; then
        check "Scripts permissions are correct." true
else
        check "Scripts permissions are correct." false
fi


if [ "$(stat -c '%U:%G' /opt/pc-rebirth/reports)" = "root:Technicians" ]; then
        check "Reports ownership is correct." true
else
        check "Reports ownership is correct." false
fi


if [ "$(stat -c '%a' /opt/pc-rebirth/reports)" = "2770" ]; then
        check "Reports permissions are correct." true
else
        check "Reports permissions are correct." false
fi




# check "Scripts ownership is root:Technicians." \ "$([ "$(stat -c '%U:%G' /opt/pc-rebirth/scripts 2>/dev/null)" = "root:Technicians" ] && echo true || echo false)"

# check "Scripts permissions are 750." \ "$([ "$(stat -c '%a' /opt/pc-rebirth/scripts 2>/dev/null)" = "750" ] && echo true || echo false)"

# check "Reports ownership is root:Technicians." \ "$([ "$(stat -c '%U:%G' /opt/pc-rebirth/reports 2>/dev/null)" = "root:Technicians" ] && echo true || echo false)"

# check "Reports permissions are 2770." \ "$([ "$(stat -c '%a' /opt/pc-rebirth/reports 2>/dev/null)" = "2770" ] && echo true || echo false)"


# DEPLOYED SCRIPTS
echo ""
echo "===== DEPLOYED SCRIPTS ====="

check "maintenance.sh has permissions 700." \ "$([ "$(stat -c '%a' /opt/pc-rebirth/scripts/maintenance.sh 2>/dev/null)" = "700" ] && echo true || echo false)"

check "health_check.sh has permissions 750." \ "$([ "$(stat -c '%a' /opt/pc-rebirth/scripts/health_check.sh 2>/dev/null)" = "750" ] && echo true || echo false)"

check "security.sh has permissions 700." "$([ "$(stat -c '%a' /opt/pc-rebirth/scripts/security.sh 2>/dev/null)" = "700" ] && echo true || echo false)"


# FINAL RESULT
echo ""
echo "===== FINAL RESULT ====="

if [ "$FAILURES" -eq 0 ]; then
	echo "ALL SECURITY CHECKS PASSED"
else
	echo "SECURITY CHECKS FAILED: $FAILURES"
fi

echo "===== END OF SECURITY CHECK ====="
echo "================================="

exit "$FAILURES"



































