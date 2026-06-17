#!/bin/bash
set -e

systemctl daemon-reload
systemctl enable battery-programmer
systemctl restart battery-programmer
