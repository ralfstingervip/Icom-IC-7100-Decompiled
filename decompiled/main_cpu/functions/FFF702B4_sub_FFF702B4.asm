; ============================================================================
; Function: sub_FFF702B4
; Address:  0xFFF702B4 - 0xFFF702E6 (size=50 bytes, chunks=1)
; ============================================================================

sub_FFF702B4:
  FFF702B4  EF14              mov.l   r1, r4
  FFF702B6  4712              cmp     r1, r2
  FFF702B8  221D              bgeu.b  loc_FFF702D5  ; XREF OUT: 0xFFF702D5:loc_FFF702D5
  FFF702BA  5F33              movu.w  r3, r3
  FFF702BC  7135FF            add     #-1, r3, r5
  FFF702BF  4B54              add     r5, r4
  FFF702C1  4B52              add     r5, r2
loc_FFF702C3:
  ; XREF IN: 0xFFF702D3(Code_Near_Jump)
  FFF702C3  5F33              movu.w  r3, r3
  FFF702C5  6103              cmp     #0, r3
  FFF702C7  2B1E              ble.b   loc_FFF702E5  ; XREF OUT: 0xFFF702E5:loc_FFF702E5
  FFF702C9  CC25              mov.b   [r2], r5
  FFF702CB  6012              sub     #1, r2
  FFF702CD  C345              mov.b   r5, [r4]
  FFF702CF  6014              sub     #1, r4
  FFF702D1  6013              sub     #1, r3
  FFF702D3  2EF0              bra.b   loc_FFF702C3  ; XREF OUT: 0xFFF702C3:loc_FFF702C3
loc_FFF702D5:
  ; XREF IN: 0xFFF702B8(Code_Near_Jump), 0xFFF702E3(Code_Near_Jump)
  FFF702D5  5F33              movu.w  r3, r3
  FFF702D7  6103              cmp     #0, r3
  FFF702D9  2B0C              ble.b   loc_FFF702E5  ; XREF OUT: 0xFFF702E5:loc_FFF702E5
  FFF702DB  FD2825            mov.b   [r2+], r5
  FFF702DE  6013              sub     #1, r3
  FFF702E0  FD2045            mov.b   r5, [r4+]
  FFF702E3  2EF2              bra.b   loc_FFF702D5  ; XREF OUT: 0xFFF702D5:loc_FFF702D5
loc_FFF702E5:
  ; XREF IN: 0xFFF702C7(Code_Near_Jump), 0xFFF702D9(Code_Near_Jump)
  FFF702E5  02                rts
