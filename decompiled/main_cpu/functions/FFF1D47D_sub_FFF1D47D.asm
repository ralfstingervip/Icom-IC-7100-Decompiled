; ============================================================================
; Function: sub_FFF1D47D
; Address:  0xFFF1D47D - 0xFFF1D4A7 (size=42 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF1B787 (sub_FFF1B771) [Code_Near_Call]
;   <- 0xFFF1CF61 (sub_FFF1CF3E) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF1754D (sub_FFF1754D) [Code_Near_Jump]
; ============================================================================

sub_FFF1D47D:
  ; XREF IN: 0xFFF1B787(Code_Near_Call), 0xFFF1CF61(Code_Near_Call)
  FFF1D47D  FB5210D60000      mov.l   #byte_D610, r5  ; XREF OUT: 0x0000D610:byte_D610
  FFF1D483  5853              movu.b  [r5], r3
  FFF1D485  FB2211D60000      mov.l   #byte_D611, r2  ; XREF OUT: 0x0000D611:byte_D611
  FFF1D48B  4423              cmp     [r2], r3
  FFF1D48D  2019              beq.b   loc_FFF1D4A6  ; XREF OUT: 0xFFF1D4A6:loc_FFF1D4A6
  FFF1D48F  6601              mov.l   #0, r1
  FFF1D491  7311C0FB01        add     #1FBC0h, r1, r1
  FFF1D496  C323              mov.b   r3, [r2]
  FFF1D498  FB2210D60000      mov.l   #byte_D610, r2  ; XREF OUT: 0x0000D610:byte_D610
  FFF1D49E  6001              sub     #0, r1
  FFF1D4A0  6613              mov.l   #1, r3
  FFF1D4A2  04ABA0FF          bra.a   sub_FFF1754D  ; XREF OUT: 0xFFF1754D:sub_FFF1754D
loc_FFF1D4A6:
  ; XREF IN: 0xFFF1D48D(Code_Near_Jump)
  FFF1D4A6  02                rts
