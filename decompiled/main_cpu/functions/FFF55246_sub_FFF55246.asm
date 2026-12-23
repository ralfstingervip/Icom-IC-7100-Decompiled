; ============================================================================
; Function: sub_FFF55246
; Address:  0xFFF55246 - 0xFFF552A5 (size=95 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF3461E (sub_FFF3461A) [Code_Near_Call]
; Callees (3):
;   -> 0xFFF55DAF (sub_FFF55DAF) [Code_Near_Call]
;   -> 0xFFF3BF6F (sub_FFF3BF6F) [Code_Near_Call]
;   -> 0xFFF5BB70 (sub_FFF5BB70) [Code_Near_Call]
; ============================================================================

sub_FFF55246:
  ; XREF IN: 0xFFF3461E(Code_Near_Call)
  FFF55246  7EA6              push.l  r6
  FFF55248  FB621AF20000      mov.l   #byte_F21A, r6  ; XREF OUT: 0x0000F21A:byte_F21A
  FFF5524E  B0E5              movu.b  2[r6], r5
  FFF55250  B06A              movu.b  1[r6], r2
  FFF55252  6215              add     #1, r5
  FFF55254  FB12EBF10000      mov.l   #byte_F1EB, r1  ; XREF OUT: 0x0000F1EB:byte_F1EB
  FFF5525A  6614              mov.l   #1, r4
  FFF5525C  5B53              movu.b  r5, r3
  FFF5525E  39510B            bsr.w   sub_FFF55DAF  ; XREF OUT: 0xFFF55DAF:sub_FFF55DAF
  FFF55261  5865              movu.b  [r6], r5
  FFF55263  6155              cmp     #5, r5
  FFF55265  1E                bne.s   loc_FFF5526B  ; XREF OUT: 0xFFF5526B:loc_FFF5526B
  FFF55266  05096DFE          bsr.a   sub_FFF3BF6F  ; XREF OUT: 0xFFF3BF6F:sub_FFF3BF6F
  FFF5526A  0A                bra.s   loc_FFF55274  ; XREF OUT: 0xFFF55274:loc_FFF55274
loc_FFF5526B:
  ; XREF IN: 0xFFF55265(Code_Near_Jump)
  FFF5526B  FB521AF20000      mov.l   #byte_F21A, r5  ; XREF OUT: 0x0000F21A:byte_F21A
  FFF55271  F15767            bset    #7, 67h[r5].b
loc_FFF55274:
  ; XREF IN: 0xFFF5526A(Code_Near_Jump)
  FFF55274  FB2209F20000      mov.l   #byte_F209, r2  ; XREF OUT: 0x0000F209:byte_F209
  FFF5527A  B06B              movu.b  1[r6], r3
  FFF5527C  5821              movu.b  [r2], r1
  FFF5527E  4713              cmp     r1, r3
  FFF55280  17                beq.s   loc_FFF55287  ; XREF OUT: 0xFFF55287:loc_FFF55287
  FFF55281  05EF6800          bsr.a   sub_FFF5BB70  ; XREF OUT: 0xFFF5BB70:sub_FFF5BB70
  FFF55285  2E12              bra.b   loc_FFF55297  ; XREF OUT: 0xFFF55297:loc_FFF55297
loc_FFF55287:
  ; XREF IN: 0xFFF55280(Code_Near_Jump)
  FFF55287  EF31              mov.l   r3, r1
  FFF55289  05E76800          bsr.a   sub_FFF5BB70  ; XREF OUT: 0xFFF5BB70:sub_FFF5BB70
  FFF5528D  6101              cmp     #0, r1
  FFF5528F  16                beq.s   loc_FFF55295  ; XREF OUT: 0xFFF55295:loc_FFF55295
  FFF55290  B0E1              movu.b  2[r6], r1
  FFF55292  6211              add     #1, r1
  FFF55294  0B                bra.s   loc_FFF55297  ; XREF OUT: 0xFFF55297:loc_FFF55297
loc_FFF55295:
  ; XREF IN: 0xFFF5528F(Code_Near_Jump)
  FFF55295  6601              mov.l   #0, r1
loc_FFF55297:
  ; XREF IN: 0xFFF55285(Code_Near_Jump), 0xFFF55294(Code_Near_Jump)
  FFF55297  FB2209F20000      mov.l   #byte_F209, r2  ; XREF OUT: 0x0000F209:byte_F209
  FFF5529D  C42601            mov.b   [r2], 1[r6]
  FFF552A0  80E1              mov.b   r1, 2[r6]
  FFF552A2  3F6601            rtsd    #4, r6-r6
