# Huynh Vi Khang - 25520782 - Bao cao dien nang va bac gia 12 thang bang thu tuc long nhau (du lieu rieng D = 2).
# Ke hoach dung thanh ghi trong main: $s0 = 111, $s2 = 222 (kiem tra bao toan), $a0-$a1 = tham so, $v0 = ket qua/syscall, $t0 = tong dien nang.

.data
reading: .word 980, 1095, 1205, 1345, 1510, 1715, 1955    
         .word 2210, 2440, 2625, 2775, 2895, 2995          
m1:  .asciiz "Thang "                                     
m2:  .asciiz ": "                                         
m3:  .asciiz " kWh - bac "                                
mt:  .asciiz "Tong: "                                   
nl:  .asciiz "\n"                                        

.text
.globl main                                               # Khai bao nhan main la diem bat dau toan cuc
main:
  li   $s0, 111                                           # Dat gia tri kiem tra bao toan $s0 = 111
  li   $s2, 222                                           # Dat gia tri kiem tra bao toan $s2 = 222
  la   $a0, reading                                       # Truyen tham so 1: dia chi nen mang reading
  li   $a1, 12                                            # Truyen tham so 2: so thang can bao cao (12)
  jal  year_report                                        # Goi thu tuc year_report
  add  $t0, $v0, $zero                                    # Cat tong dien nang tra ve tu $v0 sang $t0
  li   $v0, 4                                             # Nap ma syscall 4 (in chuoi)
  la   $a0, mt                                            # Nap dia chi chuoi "Tong: "
  syscall                                                 # In "Tong: "
  li   $v0, 1                                             # Nap ma syscall 1 (in so nguyen)
  add  $a0, $t0, $zero                                    # Dua tong dien nang vao $a0
  syscall                                                 # In tong dien nang ca nam
  li   $v0, 4                                             # Nap ma syscall 4 (in chuoi)
  la   $a0, nl                                            # Nap dia chi ky tu xuong dong
  syscall                                                 # In xuong dong
  li   $v0, 10                                            # Nap ma syscall 10 (ket thuc chuong trinh)
  syscall                                                 # Thoat chuong trinh

# Thu tuc year_report (thu tuc khong la)
# Tham so: $a0 = dia chi nen mang reading, $a1 = so thang n (12)
# Gia tri tra ve: $v0 = tong dien nang tieu thu ca nam (kWh)
# Thanh ghi su dung: $ra, $s0-$s4 (cat va khoi phuc qua khung ngan xep 24 byte), $sp, $a0-$a2, $v0, $t0
year_report:
  addi $sp, $sp, -24                                      # Mo dau: cap phat khung ngan xep 6 tu (24 byte)
  sw   $ra, 20($sp)                                       # Cat dia chi tro ve main o do doi 20
  sw   $s0, 16($sp)                                       # Cat $s0 cua main o do doi 16
  sw   $s2, 12($sp)                                       # Cat $s2 cua main o do doi 12
  sw   $s1, 8($sp)                                        # Cat $s1 cua main o do doi 8
  sw   $s3, 4($sp)                                        # Cat $s3 cua main o do doi 4
  sw   $s4, 0($sp)                                        # Cat $s4 cua main o do doi 0

  add  $s0, $a0, $zero                                    # $s0 = dia chi nen mang reading
  add  $s1, $a1, $zero                                    # $s1 = so thang n
  addi $s2, $zero, 0                                      # $s2 = chi so thang i = 0
  addi $s3, $zero, 0                                      # $s3 = tong dien nang ca nam = 0

Loop:
  beq  $s2, $s1, Done                                     # Neu i == n thi thoat vong lap nhay den Done

  sll  $t0, $s2, 2                                        # Tinh do doi theo byte: $t0 = i * 4
  add  $t0, $s0, $t0                                      # Tinh dia chi reading[i]: $t0 = reading + i * 4
  lw   $a0, 0($t0)                                        # Tham so 1 cho usage: $a0 = reading[i]
  lw   $a1, 4($t0)                                        # Tham so 2 cho usage: $a1 = reading[i+1]
  jal  usage                                              # Goi thu tuc usage, ket qua dien nang nam o $v0

  add  $s4, $v0, $zero                                    # Giu dien nang thang hien tai vao $s4
  add  $s3, $s3, $s4                                      # Cong don dien nang thang vao tong $s3

  add  $a0, $s4, $zero                                    # Truyen dien nang vao $a0 lam tham so cho tier
  jal  tier                                               # Goi thu tuc tier, ket qua bac gia nam o $v0

  addi $a0, $s2, 1                                        # Tham so 1 cho print_line: so thu tu thang (i + 1)
  add  $a1, $s4, $zero                                    # Tham so 2 cho print_line: dien nang thang
  add  $a2, $v0, $zero                                    # Tham so 3 cho print_line: bac gia
  jal  print_line                                         # Goi thu tuc print_line de in mot dong bao cao

  addi $s2, $s2, 1                                        # Tang chi so thang: i = i + 1
  j    Loop                                               # Quay lai dau vong lap Loop

Done:
  add  $v0, $s3, $zero                                    # Dat tong dien nang ca nam vao thanh ghi tra ve $v0

  lw   $s4, 0($sp)                                        # Khoi phuc $s4 tu do doi 0
  lw   $s3, 4($sp)                                        # Khoi phuc $s3 tu do doi 4
  lw   $s1, 8($sp)                                        # Khoi phuc $s1 tu do doi 8
  lw   $s2, 12($sp)                                       # Khoi phuc $s2 tu do doi 12
  lw   $s0, 16($sp)                                       # Khoi phuc $s0 tu do doi 16
  lw   $ra, 20($sp)                                       # Khoi phuc dia chi tro ve main tu do doi 20
  addi $sp, $sp, 24                                       # Giai phong khung ngan xep 24 byte
  jr   $ra                                                # Tro ve main

# Thu tuc usage (thu tuc la)
# Tham so: $a0 = chi so dau, $a1 = chi so cuoi
# Gia tri tra ve: $v0 = dien nang tieu thu ($a1 - $a0)
# Thanh ghi su dung: $a0, $a1 (doc), $v0 (ghi ket qua)
usage:
  sub  $v0, $a1, $a0                                      # Tinh hieu hai chi so lien tiep
  jr   $ra                                                # Tro ve thu tuc goi

# Thu tuc tier (thu tuc la)
# Tham so: $a0 = dien nang tieu thu trong thang (kWh)
# Gia tri tra ve: $v0 = bac gia dien (1..4) theo Bang 2
# Thanh ghi su dung: $a0 (doc), $v0 (ghi ket qua), $t0 (bien tam so sanh)
tier:
  slti $t0, $a0, 101                                      # Dat $t0 = 1 neu $a0 < 101 (<= 100)
  bne  $t0, $zero, Tier1                                  # Neu dung, nhay den Tier1

  slti $t0, $a0, 151                                      # Dat $t0 = 1 neu $a0 < 151 (<= 150)
  bne  $t0, $zero, Tier2                                  # Neu dung, nhay den Tier2

  slti $t0, $a0, 201                                      # Dat $t0 = 1 neu $a0 < 201 (<= 200)
  bne  $t0, $zero, Tier3                                  # Neu dung, nhay den Tier3

  addi $v0, $zero, 4                                      # Nguoc lai (>= 201): tra ve Bac 4
  j    TierDone                                           # Nhay den cuoi thu tuc

Tier1:
  addi $v0, $zero, 1                                      # Tra ve Bac 1
  j    TierDone                                           # Nhay den cuoi thu tuc

Tier2:
  addi $v0, $zero, 2                                      # Tra ve Bac 2
  j    TierDone                                           # Nhay den cuoi thu tuc

Tier3:
  addi $v0, $zero, 3                                      # Tra ve Bac 3

TierDone:
  jr   $ra                                                # Tro ve thu tuc goi

# Thu tuc print_line (cho san - thu tuc la)
# Tham so: $a0 = thang, $a1 = dien nang, $a2 = bac
# Gia tri tra ve: khong co (in "Thang <thang>: <dien nang> kWh - bac <bac>\n")
# Thanh ghi su dung: $a0-$a2, $v0, $t0
print_line:
  add  $t0, $a0, $zero                                    # Cat so thang tu $a0 sang $t0 truoc khi dung syscall
  li   $v0, 4                                             # Ma syscall 4 (in chuoi)
  la   $a0, m1                                            # Dia chi chuoi "Thang "
  syscall                                                 # In "Thang "
  li   $v0, 1                                             # Ma syscall 1 (in so nguyen)
  add  $a0, $t0, $zero                                    # Dua so thang vao $a0
  syscall                                                 # In so thang
  li   $v0, 4                                             # Ma syscall 4 (in chuoi)
  la   $a0, m2                                            # Dia chi chuoi ": "
  syscall                                                 # In ": "
  li   $v0, 1                                             # Ma syscall 1 (in so nguyen)
  add  $a0, $a1, $zero                                    # Dua dien nang vao $a0
  syscall                                                 # In dien nang
  li   $v0, 4                                             # Ma syscall 4 (in chuoi)
  la   $a0, m3                                            # Dia chi chuoi " kWh - bac "
  syscall                                                 # In " kWh - bac "
  li   $v0, 1                                             # Ma syscall 1 (in so nguyen)
  add  $a0, $a2, $zero                                    # Dua bac gia vao $a0
  syscall                                                 # In bac gia
  li   $v0, 4                                             # Ma syscall 4 (in chuoi)
  la   $a0, nl                                            # Dia chi ky tu xuong dong
  syscall                                                 # In xuong dong
  jr   $ra                                                # Tro ve thu tuc goi