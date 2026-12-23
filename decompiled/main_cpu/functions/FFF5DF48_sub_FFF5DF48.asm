; ============================================================================
; Function: sub_FFF5DF48
; Address:  0xFFF5DF48 - 0xFFF5DF79 (size=49 bytes, chunks=1)
; Callers (6):
;   <- 0xFFF0E0A5 (sub_FFF0C94B) [Code_Near_Call]
;   <- 0xFFF0E211 (sub_FFF0C94B) [Code_Near_Call]
;   <- 0xFFF0E3A8 (sub_FFF0C94B) [Code_Near_Call]
;   <- 0xFFF656CA (sub_FFF654BE) [Code_Near_Call]
;   <- 0xFFF69A88 (sub_FFF699BB) [Code_Near_Call]
;   <- 0xFFF6A0DB (sub_FFF6A016) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF5DB6B (sub_FFF5DB6B) [Code_Near_Jump]
; ============================================================================

sub_FFF5DF48:
  ; XREF IN: 0xFFF0E0A5(Code_Near_Call), 0xFFF0E211(Code_Near_Call), 0xFFF0E3A8(Code_Near_Call), 0xFFF656CA(Code_Near_Call), 0xFFF69A88(Code_Near_Call), 0xFFF6A0DB(Code_Near_Call)
  FFF5DF48  6E67              pushm   r6-r7
  FFF5DF4A  EF27              mov.l   r2, r7
  FFF5DF4C  EF12              mov.l   r1, r2
  FFF5DF4E  EF36              mov.l   r3, r6
  FFF5DF50  FB123B160100      mov.l   #byte_1163B, r1  ; XREF OUT: 0x0001163B:byte_1163B
  FFF5DF56  FB36FF            mov.l   #-1, r3
  FFF5DF59  7F87              smovu
  FFF5DF5B  FB4221160100      mov.l   #byte_11621, r4  ; XREF OUT: 0x00011621:byte_11621
  FFF5DF61  F8440F            mov.b   #0Fh, [r4]
  FFF5DF64  FB5210150000      mov.l   #byte_1510, r5  ; XREF OUT: 0x00001510:byte_1510
  FFF5DF6A  FB4288160100      mov.l   #byte_11688, r4  ; XREF OUT: 0x00011688:byte_11688
  FFF5DF70  E357              mov.l   r7, [r5]
  FFF5DF72  C346              mov.b   r6, [r4]
  FFF5DF74  6F67              popm    r6-r7
  FFF5DF76  38F5FB            bra.w   sub_FFF5DB6B  ; XREF OUT: 0xFFF5DB6B:sub_FFF5DB6B
