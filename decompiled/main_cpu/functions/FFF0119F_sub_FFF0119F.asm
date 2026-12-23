; ============================================================================
; Function: sub_FFF0119F
; Address:  0xFFF0119F - 0xFFF011E1 (size=66 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF00E68 (sub_FFF00E04) [Code_Near_Call]
;   <- 0xFFF0102A (sub_FFF00FC0) [Code_Near_Call]
; ============================================================================

sub_FFF0119F:
  ; XREF IN: 0xFFF00E68(Code_Near_Call), 0xFFF0102A(Code_Near_Call)
  FFF0119F  EF2F              mov.l   r2, r15
  FFF011A1  5B11              movu.b  r1, r1
  FFF011A3  FB2207360100      mov.l   #byte_13607, r2  ; XREF OUT: 0x00013607:byte_13607
  FFF011A9  FB52C0340100      mov.l   #byte_134C0, r5  ; XREF OUT: 0x000134C0:byte_134C0
  FFF011AF  4B12              add     r1, r2
  FFF011B1  FE6153            mov.l   [r1, r5], r3
  FFF011B4  CC25              mov.b   [r2], r5
  FFF011B6  715401            add     #1, r5, r4
  FFF011B9  6C25              shll    #2, r5
  FFF011BB  C324              mov.b   r4, [r2]
  FFF011BD  4B53              add     r5, r3
  FFF011BF  FB4206360100      mov.l   #byte_13606, r4  ; XREF OUT: 0x00013606:byte_13606
  FFF011C5  E33F              mov.l   r15, [r3]
  FFF011C7  4B14              add     r1, r4
  FFF011C9  CC45              mov.b   [r4], r5
  FFF011CB  6215              add     #1, r5
  FFF011CD  C345              mov.b   r5, [r4]
  FFF011CF  FB4205360100      mov.l   #byte_13605, r4  ; XREF OUT: 0x00013605:byte_13605
  FFF011D5  FE4145            mov.b   [r1, r4], r5
  FFF011D8  060425            cmp     [r2].b, r5
  FFF011DB  2A05              bgt.b   loc_FFF011E0  ; XREF OUT: 0xFFF011E0:loc_FFF011E0
  FFF011DD  F82400            mov.b   #0, [r2]
loc_FFF011E0:
  ; XREF IN: 0xFFF011DB(Code_Near_Jump)
  FFF011E0  02                rts
