; ============================================================================
; Function: sub_FFF54541
; Address:  0xFFF54541 - 0xFFF545C5 (size=132 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF1BFAA (sub_FFF1B9B1) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF5B185 (sub_FFF5B185) [Code_Near_Call]
;   -> 0xFFF5B197 (sub_FFF5B197) [Code_Near_Call]
; ============================================================================

sub_FFF54541:
  ; XREF IN: 0xFFF1BFAA(Code_Near_Call)
  FFF54541  FB527C0F0000      mov.l   #byte_F7C, r5  ; XREF OUT: 0x00000F7C:byte_F7C
  FFF54547  F05F              bclr    #7, [r5].b
  FFF54549  F05E              bclr    #6, [r5].b
  FFF5454B  F05D              bclr    #5, [r5].b
  FFF5454D  F05C              bclr    #4, [r5].b
  FFF5454F  F05B              bclr    #3, [r5].b
  FFF54551  F05A              bclr    #2, [r5].b
  FFF54553  05326C00          bsr.a   sub_FFF5B185  ; XREF OUT: 0xFFF5B185:sub_FFF5B185
  FFF54557  FB5250C30000      mov.l   #byte_C350, r5  ; XREF OUT: 0x0000C350:byte_C350
  FFF5455D  5C51              movu.w  [r5], r1
  FFF5455F  05386C00          bsr.a   sub_FFF5B197  ; XREF OUT: 0xFFF5B197:sub_FFF5B197
  FFF54563  FB52880F0000      mov.l   #byte_F88, r5  ; XREF OUT: 0x00000F88:byte_F88
  FFF54569  6634              mov.l   #3, r4
loc_FFF5456B:
  ; XREF IN: 0xFFF54575(Code_Near_Jump)
  FFF5456B  F856FF            mov.l   #-1, [r5]
  FFF5456E  3C54FF            mov.b   #-1, 4[r5]
  FFF54571  6285              add     #8, r5
  FFF54573  6014              sub     #1, r4
  FFF54575  21F6              bne.b   loc_FFF5456B  ; XREF OUT: 0xFFF5456B:loc_FFF5456B
  FFF54577  FB42A00F0000      mov.l   #byte_FA0, r4  ; XREF OUT: 0x00000FA0:byte_FA0
  FFF5457D  FB12A40F0000      mov.l   #byte_FA4, r1  ; XREF OUT: 0x00000FA4:byte_FA4
  FFF54583  6643              mov.l   #4, r3
  FFF54585  7542FF            mov.l   #-1, r2
  FFF54588  F849FFFF          mov.w   #-1, [r4]
  FFF5458C  3C4200            mov.b   #0, 2[r4]
  FFF5458F  7F88              sstr.b
  FFF54591  FB12A80F0000      mov.l   #byte_FA8, r1  ; XREF OUT: 0x00000FA8:byte_FA8
  FFF54597  6643              mov.l   #4, r3
  FFF54599  7542FF            mov.l   #-1, r2
  FFF5459C  7F88              sstr.b
  FFF5459E  6605              mov.l   #0, r5
  FFF545A0  FB42A00F0000      mov.l   #byte_FA0, r4  ; XREF OUT: 0x00000FA0:byte_FA0
  FFF545A6  80CD              mov.b   r5, 3[r4]
  FFF545A8  FB42E9F10000      mov.l   #byte_F1E9, r4  ; XREF OUT: 0x0000F1E9:byte_F1E9
  FFF545AE  C345              mov.b   r5, [r4]
  FFF545B0  FB42EAF10000      mov.l   #byte_F1EA, r4  ; XREF OUT: 0x0000F1EA:byte_F1EA
  FFF545B6  C345              mov.b   r5, [r4]
  FFF545B8  FB42AC0F0000      mov.l   #byte_FAC, r4  ; XREF OUT: 0x00000FAC:byte_FAC
  FFF545BE  F846FF            mov.l   #-1, [r4]
  FFF545C1  3C44FF            mov.b   #-1, 4[r4]
  FFF545C4  02                rts
