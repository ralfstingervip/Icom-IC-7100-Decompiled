; ============================================================================
; Function: sub_FFF3A11E
; Address:  0xFFF3A11E - 0xFFF3A174 (size=86 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF39EDB (sub_FFF39EB9) [Code_Near_Jump]
;   <- 0xFFF39FAE (sub_FFF39F4C) [Code_Near_Jump]
;   <- 0xFFF3A05A (sub_FFF39FB2) [Code_Near_Call]
; Callees (3):
;   -> 0xFFF3A174 (sub_FFF3A174) [Code_Near_Call]
;   -> 0xFFF0E55D (sub_FFF0E55D) [Code_Near_Call]
;   -> 0xFFF0E55D (sub_FFF0E55D) [Code_Near_Jump]
; ============================================================================

sub_FFF3A11E:
  ; XREF IN: 0xFFF39EDB(Code_Near_Jump), 0xFFF39FAE(Code_Near_Jump), 0xFFF3A05A(Code_Near_Call)
  FFF3A11E  7EA6              push.l  r6
  FFF3A120  5B11              movu.b  r1, r1
  FFF3A122  6101              cmp     #0, r1
  FFF3A124  2111              bne.b   loc_FFF3A135  ; XREF OUT: 0xFFF3A135:loc_FFF3A135
  FFF3A126  FB42BFD30000      mov.l   #byte_D3BF, r4  ; XREF OUT: 0x0000D3BF:byte_D3BF
  FFF3A12C  FBF2CFC00000      mov.l   #byte_C0CF, r15  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF3A132  E44F0E            mov.l   [r4], 38h[r15]
loc_FFF3A135:
  ; XREF IN: 0xFFF3A124(Code_Near_Jump)
  FFF3A135  393F00            bsr.w   sub_FFF3A174  ; XREF OUT: 0xFFF3A174:sub_FFF3A174
  FFF3A138  FBF2CFC00000      mov.l   #byte_C0CF, r15  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF3A13E  EDF50E            mov.l   38h[r15], r5
  FFF3A141  EF16              mov.l   r1, r6
  FFF3A143  4315              sub     r1, r5
  FFF3A145  FB1288080000      mov.l   #byte_888, r1  ; XREF OUT: 0x00000888:byte_888
  FFF3A14B  6603              mov.l   #0, r3
  FFF3A14D  E315              mov.l   r5, [r1]
  FFF3A14F  EF32              mov.l   r3, r2
  FFF3A151  050C44FD          bsr.a   sub_FFF0E55D  ; XREF OUT: 0xFFF0E55D:sub_FFF0E55D
  FFF3A155  FBF2CFC00000      mov.l   #byte_C0CF, r15  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF3A15B  0689F60E          add     38h[r15].l, r6
  FFF3A15F  FB4288080000      mov.l   #byte_888, r4  ; XREF OUT: 0x00000888:byte_888
  FFF3A165  A04E              mov.l   r6, 4[r4]
  FFF3A167  714104            add     #4, r4, r1
  FFF3A16A  6603              mov.l   #0, r3
  FFF3A16C  6612              mov.l   #1, r2
  FFF3A16E  7EB6              pop     r6
  FFF3A170  04ED43FD          bra.a   sub_FFF0E55D  ; XREF OUT: 0xFFF0E55D:sub_FFF0E55D
