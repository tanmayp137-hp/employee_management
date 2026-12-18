#!/usr/bin/env bash
set -o errexit

echo "BUILD START"
pip install -r requirements.txt
python employee_project/manage.py collectstatic --noinput
python employee_project/manage.py migrate --noinput
echo "BUILD END"
