; ============================================================================
; Function: sub_FFF59275
; Address:  0xFFF59275 - 0xFFF592AE (size=57 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF594C3 (sub_FFF5945E) [Code_Near_Call]
; ============================================================================

sub_FFF59275:
  ; XREF IN: 0xFFF594C3(Code_Near_Call)
  FFF59275  6604              mov.l   #0, r4
  FFF59277  5F11              movu.w  r1, r1
  FFF59279  5F22              movu.w  r2, r2
  FFF5927B  FB326E430000      mov.l   #byte_436E, r3  ; XREF OUT: 0x0000436E:byte_436E
loc_FFF59281:
  ; XREF IN: 0xFFF59290(Code_Near_Jump), 0xFFF5929E(Code_Near_Jump)
  FFF59281  FED435            movu.w  [r4, r3], r5
  FFF59284  4715              cmp     r1, r5
  FFF59286  200C              beq.b   loc_FFF59292  ; XREF OUT: 0xFFF59292:loc_FFF59292
  FFF59288  6214              add     #1, r4
  FFF5928A  5F44              movu.w  r4, r4
  FFF5928C  76048403          cmp     #384h, r4
  FFF59290  23F1              bltu.b  loc_FFF59281  ; XREF OUT: 0xFFF59281:loc_FFF59281
loc_FFF59292:
  ; XREF IN: 0xFFF59286(Code_Near_Jump)
  FFF59292  4742              cmp     r4, r2
  FFF59294  210C              bne.b   loc_FFF592A0  ; XREF OUT: 0xFFF592A0:loc_FFF592A0
  FFF59296  6214              add     #1, r4
  FFF59298  5F44              movu.w  r4, r4
  FFF5929A  76048403          cmp     #384h, r4
  FFF5929E  23E3              bltu.b  loc_FFF59281  ; XREF OUT: 0xFFF59281:loc_FFF59281
loc_FFF592A0:
  ; XREF IN: 0xFFF59294(Code_Near_Jump)
  FFF592A0  76048403          cmp     #384h, r4
  FFF592A4  2307              bltu.b  loc_FFF592AB  ; XREF OUT: 0xFFF592AB:loc_FFF592AB
  FFF592A6  FB4EFFFF00        mov.l   #byte_FFFF, r4  ; XREF OUT: 0x0000FFFF:byte_FFFF
loc_FFF592AB:
  ; XREF IN: 0xFFF592A4(Code_Near_Jump)
  FFF592AB  EF41              mov.l   r4, r1
  FFF592AD  02                rts
