# Huynh Vi Khang - 25520782 - Tinh tong cac phan tu cua mang usage_arr bang thu tuc de quy sum_rec.
# Ke hoach dung thanh ghi trong main: $a0 = dia chi mang, $a1 = so phan tu (12), $v0 = ket qua/syscall, $t0 = bien tam giu tong.

.data
usage_arr: .word 95, 110, 140, 165, 205, 240, 255, 230, 185, 150, 120, 100 
msg:       .asciiz "Tong: "                                            
nl:        .asciiz "\n"                                                    

.text
.globl main                                                                  # Khai bao nhan main la diem bat dau toan cuc
main:
  la   $a0, usage_arr                                                        # Truyen tham so 1: dia chi phan tu dau cua usage_arr
  li   $a1, 12                                                               # Truyen tham so 2: so phan tu n = 12
  jal  sum_rec                                                               # Goi thu tuc de quy sum_rec, ket qua tra ve o $v0
  add  $t0, $v0, $zero                                                       # Cat ket qua tong (1995) tu $v0 sang $t0 truoc khi goi syscall

  li   $v0, 4                                                                # Nap ma syscall 4 (in chuoi) vao $v0
  la   $a0, msg                                                              # Nap dia chi chuoi "Tong: " vao $a0
  syscall                                                                    # Goi he thong de in "Tong: "

  li   $v0, 1                                                                # Nap ma syscall 1 (in so nguyen) vao $v0
  add  $a0, $t0, $zero                                                       # Dua gia tri tong da cat o $t0 vao $a0
  syscall                                                                    # Goi he thong de in tong (1995)

  li   $v0, 4                                                                # Nap ma syscall 4 (in chuoi) vao $v0
  la   $a0, nl                                                               # Nap dia chi ky tu xuong dong "\n" vao $a0
  syscall                                                                    # Goi he thong de xuong dong

  li   $v0, 10                                                               # Nap ma syscall 10 (ket thuc chuong trinh) vao $v0
  syscall                                                                    # Goi he thong de thoat chuong trinh

# Thu tuc sum_rec (thu tuc de quy)
# Tham so: $a0 = dia chi phan tu dau, $a1 = so phan tu n
# Gia tri tra ve: $v0 = tong cua n phan tu
# Thanh ghi su dung: $ra, $s0 (cat/khoi phuc qua khung ngan xep 8 byte), $sp, $a0, $a1, $v0
sum_rec:
  addi $sp, $sp, -8                                                          # Mo dau: cap phat khung ngan xep 2 tu (8 byte)
  sw   $ra, 4($sp)                                                           # Cat dia chi tro ve len ngan xep o do doi 4
  sw   $s0, 0($sp)                                                           # Cat gia tri cu cua $s0 len ngan xep o do doi 0

  beq  $a1, $zero, Base                                                      # Neu n == 0 thi nhay den truong hop co so Base

  lw   $s0, 0($a0)                                                           # Nap gia tri phan tu dau tien arr[0] vao $s0
  addi $a0, $a0, 4                                                           # Dich con tro sang phan tu ke tiep (arr + 4)
  addi $a1, $a1, -1                                                          # Giam so phan tu con lai: n = n - 1
  jal  sum_rec                                                               # Goi de quy sum_rec(arr + 4, n - 1), ket qua tra ve trong $v0
  add  $v0, $s0, $v0                                                         # Tinh tong: arr[0] + sum_rec(arr + 4, n - 1)
  j    SumDone                                                               # Nhay den phan ket thuc de khoi phuc thanh ghi

Base:
  addi $v0, $zero, 0                                                         # Truong hop co so (n == 0): dat gia tri tra ve $v0 = 0

SumDone:
  lw   $s0, 0($sp)                                                           # Ket thuc: khoi phuc gia tri cu cua $s0 tu ngan xep
  lw   $ra, 4($sp)                                                           # Khoi phuc dia chi tro ve $ra tu ngan xep
  addi $sp, $sp, 8                                                           # Giai phong khung ngan xep 8 byte
  jr   $ra                                                                   # Tro ve thu tuc goi