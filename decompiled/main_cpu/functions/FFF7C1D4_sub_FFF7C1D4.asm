; ============================================================================
; Function: sub_FFF7C1D4
; Address:  0xFFF7C1D4 - 0xFFF7C218 (size=68 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF7B36D (sub_FFF7B349) [Code_Near_Call]
;   <- 0xFFF7B4B7 (sub_FFF7B493) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF7C919 (sub_FFF7C919) [Code_Near_Call]
; ============================================================================

sub_FFF7C1D4:
  ; XREF IN: 0xFFF7B36D(Code_Near_Call), 0xFFF7B4B7(Code_Near_Call)
  FFF7C1D4  60C0              sub     #0Ch, sp
  FFF7C1D6  7EA0              push.l  sp
  FFF7C1D8  05410700          bsr.a   sub_FFF7C919  ; XREF OUT: 0xFFF7C919:sub_FFF7C919
  FFF7C1DC  6240              add     #4, sp
  FFF7C1DE  A00A              mov.l   r2, 0Ch+var_8[sp]
  FFF7C1E0  A081              mov.l   r1, 0Ch+var_4[sp]
  FFF7C1E2  A80C              mov.l   0Ch+var_8[sp], r4
  FFF7C1E4  FB320000F07F      mov.l   #7FF00000h, r3
  FFF7C1EA  FF4543            and     r4, r3, r5
  FFF7C1ED  4735              cmp     r3, r5
  FFF7C1EF  2123              bne.b   loc_FFF7C212  ; XREF OUT: 0xFFF7C212:loc_FFF7C212
  FFF7C1F1  FD7CC4FFFF0F      tst     #0FFFFFh, r4
  FFF7C1F7  2112              bne.b   loc_FFF7C209  ; XREF OUT: 0xFFF7C209:loc_FFF7C209
  FFF7C1F9  A885              mov.l   0Ch+var_4[sp], r5
  FFF7C1FB  6105              cmp     #0, r5
  FFF7C1FD  210C              bne.b   loc_FFF7C209  ; XREF OUT: 0xFFF7C209:loc_FFF7C209
  FFF7C1FF  FB420C2C0000      mov.l   #byte_2C0C, r4  ; XREF OUT: 0x00002C0C:byte_2C0C
  FFF7C205  F84622            mov.l   #22h, [r4] ; '"'
  FFF7C208  0A                bra.s   loc_FFF7C212  ; XREF OUT: 0xFFF7C212:loc_FFF7C212
loc_FFF7C209:
  ; XREF IN: 0xFFF7C1F7(Code_Near_Jump), 0xFFF7C1FD(Code_Near_Jump)
  FFF7C209  FB420C2C0000      mov.l   #byte_2C0C, r4  ; XREF OUT: 0x00002C0C:byte_2C0C
  FFF7C20F  F84621            mov.l   #21h, [r4] ; '!'
loc_FFF7C212:
  ; XREF IN: 0xFFF7C1EF(Code_Near_Jump), 0xFFF7C208(Code_Near_Jump)
  FFF7C212  A80A              mov.l   0Ch+var_8[sp], r2
  FFF7C214  A881              mov.l   0Ch+var_4[sp], r1
  FFF7C216  6703              rtsd    #3
