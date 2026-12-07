# Huynh Vi Khang - 25520782 - Nhap dien nang (kWh), goi thu tuc tier de xac dinh bac gia dien (1-4) va in ket qua.
# Ke hoach dung thanh ghi trong main: $a0 = tham so dien nang/dia chi in, $v0 = ma syscall/ket qua tra ve, $t0 = bien tam giu ket qua bac gia.

.data
prompt: .asciiz "Nhap dien nang (kWh): " 
msg:    .asciiz "Bac: "                  

.text
.globl main                              
main:
  li   $v0, 4                             # Nap ma syscall 4 (in chuoi) vao $v0
  la   $a0, prompt                        # Nap dia chi chuoi prompt vao $a0
  syscall                                 # Goi he thong de in "Nhap dien nang (kWh): "

  li   $v0, 5                             # Nap ma syscall 5 (doc so nguyen) vao $v0
  syscall                                 # Goi he thong de doc dien nang (kWh), ket qua o $v0

  add  $a0, $v0, $zero                    # Chuyen dien nang vua nhap vao tham so $a0
  jal  tier                               # Goi thu tuc tier, luu dia chi tro ve vao $ra
  add  $t0, $v0, $zero                    # Cat ket qua bac gia tu $v0 sang $t0 de tranh bi syscall 4 ghi de

  li   $v0, 4                             # Nap ma syscall 4 (in chuoi) vao $v0
  la   $a0, msg                           # Nap dia chi chuoi "Bac: " vao $a0
  syscall                                 # Goi he thong de in "Bac: "

  li   $v0, 1                             # Nap ma syscall 1 (in so nguyen) vao $v0
  add  $a0, $t0, $zero                    # Dua ket qua bac gia da cat o $t0 vao $a0
  syscall                                 # Goi he thong de in bac gia dien

  li   $v0, 10                            # Nap ma syscall 10 (ket thuc chuong trinh) vao $v0
  syscall                                 # Goi he thong de thoat chuong trinh

# Thu tuc tier (thu tuc la)
# Tham so: $a0 = dien nang tieu thu trong thang (kWh)
# Gia tri tra ve: $v0 = bac gia dien (1..4) theo Bang 2
# Thanh ghi su dung: $a0 (doc), $v0 (ghi ket qua), $t0 (bien tam so sanh)
tier:
  slti $t0, $a0, 101                      # Dat $t0 = 1 neu $a0 < 101 (tuc <= 100), nguoc lai $t0 = 0
  bne  $t0, $zero, Tier1                  # Neu $t0 != 0 thi nhay den Tier1

  slti $t0, $a0, 151                      # Dat $t0 = 1 neu $a0 < 151 (tuc <= 150), nguoc lai $t0 = 0
  bne  $t0, $zero, Tier2                  # Neu $t0 != 0 thi nhay den Tier2

  slti $t0, $a0, 201                      # Dat $t0 = 1 neu $a0 < 201 (tuc <= 200), nguoc lai $t0 = 0
  bne  $t0, $zero, Tier3                  # Neu $t0 != 0 thi nhay den Tier3

  addi $v0, $zero, 4                      # Truong hop con lai (>= 201): dat ket qua tra ve $v0 = 4
  j    TierDone                           # Nhay den cuoi thu tuc de tro ve

Tier1:
  addi $v0, $zero, 1                      # Dat ket qua tra ve $v0 = 1 (Bac 1)
  j    TierDone                           # Nhay den cuoi thu tuc de tro ve

Tier2:
  addi $v0, $zero, 2                      # Dat ket qua tra ve $v0 = 2 (Bac 2)
  j    TierDone                           # Nhay den cuoi thu tuc de tro ve

Tier3:
  addi $v0, $zero, 3                      # Dat ket qua tra ve $v0 = 3 (Bac 3)

TierDone:
  jr   $ra                                # Tro ve dia chi lenh ke tiep trong thu tuc goi