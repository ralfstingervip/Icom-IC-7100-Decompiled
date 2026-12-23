; ============================================================================
; Function: sub_FFF1453E
; Address:  0xFFF1453E - 0xFFF14568 (size=42 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF17636 (sub_FFF17632) [Code_Near_Jump]
; ============================================================================

sub_FFF1453E:
  ; XREF IN: 0xFFF17636(Code_Near_Jump)
  FFF1453E  6E67              pushm   r6-r7
  FFF14540  7100F0            add     #-10h, sp, sp
  FFF14543  6667              mov.l   #6, r7
  FFF14545  6606              mov.l   #0, r6
loc_FFF14547:
  ; XREF IN: 0xFFF14563(Code_Near_Jump)
  FFF14547  FB22BCE4F7FF      mov.l   #unk_FFF7E4BC, r2  ; XREF OUT: 0xFFF7E4BC:unk_FFF7E4BC
  FFF1454D  4B62              add     r6, r2
  FFF1454F  EF01              mov.l   sp, r1
  FFF14551  754310            mov.l   #10h, r3
  FFF14554  7F8F              smovf
  FFF14556  A809              mov.l   10h+var_C[sp], r1
  FFF14558  EC02              mov.l   10h+var_10[sp], r2
  FFF1455A  A88B              mov.l   10h+var_4[sp], r3
  FFF1455C  7F8F              smovf
  FFF1455E  716610            add     #10h, r6, r6
  FFF14561  6017              sub     #1, r7
  FFF14563  21E4              bne.b   loc_FFF14547  ; XREF OUT: 0xFFF14547:loc_FFF14547
  FFF14565  3F6706            rtsd    #18h, r6-r7
