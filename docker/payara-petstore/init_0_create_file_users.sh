#!/bin/bash
set -eu

touch "${POSTBOOT_COMMANDS}"

append_once() {
  command="$1"
  marker="$2"

  if grep -q "${marker}" "${POSTBOOT_COMMANDS}"; then
    echo "[PetStore] File user command already present: ${marker}"
    return
  fi

  echo "${command}" >> "${POSTBOOT_COMMANDS}"
}

create_file_user() {
  user_name="$1"
  password="$2"
  groups="$3"

  password_file="/tmp/petstore-${user_name}-password.txt"
  printf 'AS_ADMIN_USERPASSWORD=%s\n' "${password}" > "${password_file}"

  append_once \
    "create-file-user --authrealmname file --groups ${groups} --passwordfile ${password_file} ${user_name}" \
    " ${user_name}"
}

create_file_user "jps_admin" "admin" "administrator:administrator_group"
create_file_user "supplier" "supplier" "administrator:administrator_group"
