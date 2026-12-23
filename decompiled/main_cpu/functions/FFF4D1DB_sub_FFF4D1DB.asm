; ============================================================================
; Function: sub_FFF4D1DB
; Address:  0xFFF4D1DB - 0xFFF4D1E1 (size=50 bytes, chunks=2)
; Callers (2):
;   <- 0xFFF4C91C (sub_FFF4C909) [Code_Near_Call]
;   <- 0xFFF4D0A7 (sub_FFF4D0A0) [Code_Near_Call]
; ============================================================================

; --- Chunk 0xFFF4D1DB..0xFFF4D1E1 ---
sub_FFF4D1DB:
  ; XREF IN: 0xFFF4C91C(Code_Near_Call), 0xFFF4D0A7(Code_Near_Call)
  FFF4D1DB  5F11              movu.w  r1, r1
  FFF4D1DD  044ABD00          bra.a   loc_FFF58F27  ; XREF OUT: 0xFFF58F27:loc_FFF58F27
; --- Chunk 0xFFF58F27..0xFFF58F53 ---
loc_FFF58F27:
  ; XREF IN: 0xFFF4D1DD(Code_Near_Jump)
  FFF58F27  FB526C430000      mov.l   #byte_436C, r5  ; XREF OUT: 0x0000436C:byte_436C
  FFF58F2D  5C53              movu.w  [r5], r3
  FFF58F2F  6604              mov.l   #0, r4
  FFF58F31  5F11              movu.w  r1, r1
  FFF58F33  FB2299C70000      mov.l   #byte_C799, r2  ; XREF OUT: 0x0000C799:byte_C799
loc_FFF58F39:
  ; XREF IN: 0xFFF58F45(Code_Near_Jump)
  FFF58F39  FED425            movu.w  [r4, r2], r5
  FFF58F3C  4715              cmp     r1, r5
  FFF58F3E  11                beq.s   loc_FFF58F47  ; XREF OUT: 0xFFF58F47:loc_FFF58F47
  FFF58F3F  6214              add     #1, r4
  FFF58F41  5F44              movu.w  r4, r4
  FFF58F43  4734              cmp     r3, r4
  FFF58F45  29F4              blt.b   loc_FFF58F39  ; XREF OUT: 0xFFF58F39:loc_FFF58F39
loc_FFF58F47:
  ; XREF IN: 0xFFF58F3E(Code_Near_Jump)
  FFF58F47  4734              cmp     r3, r4
  FFF58F49  2B07              ble.b   loc_FFF58F50  ; XREF OUT: 0xFFF58F50:loc_FFF58F50
  FFF58F4B  FB4EFFFF00        mov.l   #byte_FFFF, r4  ; XREF OUT: 0x0000FFFF:byte_FFFF
loc_FFF58F50:
  ; XREF IN: 0xFFF58F49(Code_Near_Jump)
  FFF58F50  EF41              mov.l   r4, r1
  FFF58F52  02                rts
