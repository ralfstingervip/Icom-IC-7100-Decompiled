; ============================================================================
; Function: sub_FFF11A6A
; Address:  0xFFF11A6A - 0xFFF11A7B (size=17 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF11DCF (sub_FFF11D3E) [Code_Near_Call]
; ============================================================================

sub_FFF11A6A:
  ; XREF IN: 0xFFF11DCF(Code_Near_Call)
  FFF11A6A  FB52362C0000      mov.l   #byte_2C36, r5  ; XREF OUT: 0x00002C36:byte_2C36
  FFF11A70  B0D4              movu.b  2[r5], r4
  FFF11A72  F05B              bclr    #3, [r5].b
  FFF11A74  6114              cmp     #1, r4
  FFF11A76  1C                bne.s   loc_FFF11A7A  ; XREF OUT: 0xFFF11A7A:loc_FFF11A7A
  FFF11A77  F15706            bset    #7, 6[r5].b
loc_FFF11A7A:
  ; XREF IN: 0xFFF11A76(Code_Near_Jump)
  FFF11A7A  02                rts
