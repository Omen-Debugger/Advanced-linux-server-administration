#!/bin/bash

echo "================================"
echo " LINUX USER & GROUP INFORMATION"
echo "================================"

echo ""
echo "Current User:"
whoami

echo ""
echo "User ID and Group Information:"
id

echo ""
echo "Developers Group Information:"
getent group developers

echo ""
echo "User Account Information:"
getent passwd devuser01

echo ""
echo "Script execution completed."
