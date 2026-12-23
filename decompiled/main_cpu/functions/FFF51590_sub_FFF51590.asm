; ============================================================================
; Function: sub_FFF51590
; Address:  0xFFF51590 - 0xFFF51614 (size=132 bytes, chunks=1)
; Callees (4):
;   -> 0xFFF2DCFC (sub_FFF2DCFC) [Code_Near_Call]
;   -> 0xFFF591D5 (sub_FFF591D5) [Code_Near_Call]
;   -> 0xFFF29C1E (sub_FFF29C1E) [Code_Near_Call]
;   -> 0xFFF29C5B (sub_FFF29C5B) [Code_Near_Call]
; ============================================================================

sub_FFF51590:
  ; XREF IN: 0xFFF51658(Data_Offset)
  FFF51590  6E68              pushm   r6-r8
  FFF51592  6040              sub     #4, sp
  FFF51594  EF12              mov.l   r1, r2
  FFF51596  EF01              mov.l   sp, r1
  FFF51598  6613              mov.l   #1, r3
  FFF5159A  0562C7FD          bsr.a   sub_FFF2DCFC  ; XREF OUT: 0xFFF2DCFC:sub_FFF2DCFC
  FFF5159E  FB82700D0000      mov.l   #byte_D70, r8  ; XREF OUT: 0x00000D70:byte_D70
  FFF515A4  EC81              mov.l   [r8], r1
  FFF515A6  7547FF            mov.l   #-1, r7
  FFF515A9  EF76              mov.l   r7, r6
  FFF515AB  6101              cmp     #0, r1
  FFF515AD  17                beq.s   loc_FFF515B4  ; XREF OUT: 0xFFF515B4:loc_FFF515B4
  FFF515AE  05277C00          bsr.a   sub_FFF591D5  ; XREF OUT: 0xFFF591D5:sub_FFF591D5
  FFF515B2  EF16              mov.l   r1, r6
loc_FFF515B4:
  ; XREF IN: 0xFFF515AD(Code_Near_Jump)
  FFF515B4  EC01              mov.l   4+var_4[sp], r1
  FFF515B6  6101              cmp     #0, r1
  FFF515B8  17                beq.s   loc_FFF515BF  ; XREF OUT: 0xFFF515BF:loc_FFF515BF
  FFF515B9  051C7C00          bsr.a   sub_FFF591D5  ; XREF OUT: 0xFFF591D5:sub_FFF591D5
  FFF515BD  EF17              mov.l   r1, r7
loc_FFF515BF:
  ; XREF IN: 0xFFF515B8(Code_Near_Jump)
  FFF515BF  EC05              mov.l   4+var_4[sp], r5
  FFF515C1  6105              cmp     #0, r5
  FFF515C3  2114              bne.b   loc_FFF515D7  ; XREF OUT: 0xFFF515D7:loc_FFF515D7
  FFF515C5  FB42C40C0000      mov.l   #byte_CC4, r4  ; XREF OUT: 0x00000CC4:byte_CC4
  FFF515CB  5945B4            movu.b  0B4h[r4], r5
  FFF515CE  F9860100          mov.l   #0, 4[r8]
  FFF515D2  75253F            and     #3Fh, r5 ; '?'
  FFF515D5  2E29              bra.b   loc_FFF515FE  ; XREF OUT: 0xFFF515FE:loc_FFF515FE
loc_FFF515D7:
  ; XREF IN: 0xFFF515C3(Code_Near_Jump)
  FFF515D7  5B64              movu.b  r6, r4
  FFF515D9  4774              cmp     r7, r4
  FFF515DB  2032              beq.b   loc_FFF5160D  ; XREF OUT: 0xFFF5160D:loc_FFF5160D
  FFF515DD  EF71              mov.l   r7, r1
  FFF515DF  053F86FD          bsr.a   sub_FFF29C1E  ; XREF OUT: 0xFFF29C1E:sub_FFF29C1E
  FFF515E3  E78101            mov.l   r1, 4[r8]
  FFF515E6  EF71              mov.l   r7, r1
  FFF515E8  057386FD          bsr.a   sub_FFF29C5B  ; XREF OUT: 0xFFF29C5B:sub_FFF29C5B
  FFF515EC  FB42C40C0000      mov.l   #byte_CC4, r4  ; XREF OUT: 0x00000CC4:byte_CC4
  FFF515F2  5945B4            movu.b  0B4h[r4], r5
  FFF515F5  6431              and     #3, r1
  FFF515F7  75253F            and     #3Fh, r5 ; '?'
  FFF515FA  6C61              shll    #6, r1
  FFF515FC  5715              or      r1, r5
loc_FFF515FE:
  ; XREF IN: 0xFFF515D5(Code_Near_Jump)
  FFF515FE  C745B4            mov.b   r5, 0B4h[r4]
  FFF51601  5B55              movu.b  r5, r5
  FFF51603  6865              shlr    #6, r5
  FFF51605  FB422DD90000      mov.l   #byte_D92D, r4  ; XREF OUT: 0x0000D92D:byte_D92D
  FFF5160B  C345              mov.b   r5, [r4]
loc_FFF5160D:
  ; XREF IN: 0xFFF515DB(Code_Near_Jump)
  FFF5160D  E008              mov.l   4+var_4[sp], [r8]
  FFF5160F  6611              mov.l   #1, r1
  FFF51611  3F6804            rtsd    #10h, r6-r8
