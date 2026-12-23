; ============================================================================
; Function: sub_FFF19636
; Address:  0xFFF19636 - 0xFFF1967D (size=71 bytes, chunks=1)
; Callers (4):
;   <- 0xFFF1CE26 (sub_FFF1CD23) [Code_Near_Call]
;   <- 0xFFF28D99 (sub_FFF28C7C) [Code_Near_Call]
;   <- 0xFFF28F16 (sub_FFF28ED0) [Code_Near_Call]
;   <- 0xFFF2907B (sub_FFF28FBC) [Code_Near_Call]
; ============================================================================

sub_FFF19636:
  ; XREF IN: 0xFFF1CE26(Code_Near_Call), 0xFFF28D99(Code_Near_Call), 0xFFF28F16(Code_Near_Call), 0xFFF2907B(Code_Near_Call)
  FFF19636  FB32B4D50000      mov.l   #byte_D5B4, r3  ; XREF OUT: 0x0000D5B4:byte_D5B4
  FFF1963C  5835              movu.b  [r3], r5
  FFF1963E  6105              cmp     #0, r5
  FFF19640  203C              beq.b   loc_FFF1967C  ; XREF OUT: 0xFFF1967C:loc_FFF1967C
  FFF19642  FB22B5D50000      mov.l   #byte_D5B5, r2  ; XREF OUT: 0x0000D5B5:byte_D5B5
  FFF19648  5825              movu.b  [r2], r5
  FFF1964A  6105              cmp     #0, r5
  FFF1964C  2020              beq.b   loc_FFF1966C  ; XREF OUT: 0xFFF1966C:loc_FFF1966C
  FFF1964E  FB5202DA0000      mov.l   #byte_DA02, r5  ; XREF OUT: 0x0000DA02:byte_DA02
  FFF19654  B0DC              movu.b  3[r5], r4
  FFF19656  FB323DAA0000      mov.l   #byte_AA3D, r3  ; XREF OUT: 0x0000AA3D:byte_AA3D
  FFF1965C  4434              cmp     [r3], r4
  FFF1965E  291E              blt.b   loc_FFF1967C  ; XREF OUT: 0xFFF1967C:loc_FFF1967C
  FFF19660  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF19666  F056              bset    #6, [r5].b
  FFF19668  F82400            mov.b   #0, [r2]
  FFF1966B  02                rts
loc_FFF1966C:
  ; XREF IN: 0xFFF1964C(Code_Near_Jump)
  FFF1966C  FB4202DA0000      mov.l   #byte_DA02, r4  ; XREF OUT: 0x0000DA02:byte_DA02
  FFF19672  B0CD              movu.b  3[r4], r5
  FFF19674  755528            cmp     #28h, r5 ; '('
  FFF19677  2905              blt.b   loc_FFF1967C  ; XREF OUT: 0xFFF1967C:loc_FFF1967C
  FFF19679  F83400            mov.b   #0, [r3]
loc_FFF1967C:
  ; XREF IN: 0xFFF19640(Code_Near_Jump), 0xFFF1965E(Code_Near_Jump), 0xFFF19677(Code_Near_Jump)
  FFF1967C  02                rts
