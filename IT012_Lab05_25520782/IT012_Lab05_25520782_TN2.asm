# Huynh Vi Khang - 25520782 - Bao toan thanh ghi $s0 bang ngan xep trong thu tuc triple.
# Ke hoach dung thanh ghi trong main: $s0 = tong ca nam (1995), $a0 = tham so/du lieu in, $v0 = ma syscall/ket qua tra ve.

.data
msg: .asciiz "Tong ca nam: "              # Chuoi nhan in tong dien nang ca nam
nl:  .asciiz "\n"                         # Ky tu xuong dong

.text
.globl main                               # Khai bao nhan main la diem bat dau toan cuc
main:
  li   $s0, 1995                          # tong dien nang ca nam
  li   $a0, 95                            # dien nang thang 1
  jal  triple                             # Goi thu tuc triple, luu dia chi tro ve vao $ra
  add  $a0, $v0, $zero                    # in 3 lan dien nang thang 1
  li   $v0, 1                             # Nap ma syscall 1 (in so nguyen) vao $v0
  syscall                                 # In ket qua 3x (285)
  li   $v0, 4                             # Nap ma syscall 4 (in chuoi) vao $v0
  la   $a0, nl                            # Nap dia chi ky tu xuong dong "\n"
  syscall                                 # In xuong dong
  la   $a0, msg                           # Nap dia chi chuoi "Tong ca nam: "
  syscall                                 # In chuoi "Tong ca nam: "
  li   $v0, 1                             # Nap ma syscall 1 (in so nguyen) vao $v0
  add  $a0, $s0, $zero                    # in tong ca nam
  syscall                                 # In gia tri trong $s0 (1995)
  li   $v0, 10                            # Nap ma syscall 10 (ket thuc chuong trinh)
  syscall                                 # Thoat chuong trinh

# Thu tuc triple (thu tuc la)
# Tham so: $a0 = x (dien nang thang 1)
# Gia tri tra ve: $v0 = 3x
# Thanh ghi su dung: $a0 (doc), $v0 (ghi ket qua), $s0 (cat va khoi phuc qua ngan xep), $sp (con tro ngan xep)
triple:
  addi $sp, $sp, -4                       # Cap phat 1 tu (4 byte) tren ngan xep
  sw   $s0, 0($sp)                        # Cat gia tri cu cua $s0 (1995) len dinh ngan xep
  add  $s0, $a0, $a0                      # $s0 = 2x
  add  $v0, $s0, $a0                      # $v0 = 3x
  lw   $s0, 0($sp)                        # Khoi phuc gia tri cu cua $s0 (1995) tu ngan xep
  addi $sp, $sp, 4                        # Giai phong 4 byte tren ngan xep (tra $sp ve vi tri cu)
  jr   $ra                                # Tro ve dia chi lenh ke tiep trong main