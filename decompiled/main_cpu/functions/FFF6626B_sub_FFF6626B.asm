; ============================================================================
; Function: sub_FFF6626B
; Address:  0xFFF6626B - 0xFFF66283 (size=24 bytes, chunks=1)
; Callers (18):
;   <- 0xFFF22325 (sub_FFF222FA) [Code_Near_Call]
;   <- 0xFFF223CB (sub_FFF2237E) [Code_Near_Call]
;   <- 0xFFF2A93D (sub_FFF2A90F) [Code_Near_Call]
;   <- 0xFFF2AA6F (sub_FFF2A9CC) [Code_Near_Call]
;   <- 0xFFF2AC36 (sub_FFF2AB96) [Code_Near_Call]
;   <- 0xFFF2AC9C (sub_FFF2AC55) [Code_Near_Call]
;   <- 0xFFF2AD1E (sub_FFF2ACDD) [Code_Near_Call]
;   <- 0xFFF2AD5A (sub_FFF2AD40) [Code_Near_Call]
;   <- 0xFFF2ADC0 (sub_FFF2AD84) [Code_Near_Call]
;   <- 0xFFF39DCE (sub_FFF39D9D) [Code_Near_Call]
;   <- 0xFFF3EBCF (sub_FFF3EB9F) [Code_Near_Call]
;   <- 0xFFF3F016 (sub_FFF3EFFB) [Code_Near_Call]
;   <- 0xFFF43634 (sub_FFF4361A) [Code_Near_Call]
;   <- 0xFFF4CBAB (sub_FFF4CB7D) [Code_Near_Call]
;   <- 0xFFF4D05F (sub_FFF4D040) [Code_Near_Call]
;   <- 0xFFF4D095 (sub_FFF4D069) [Code_Near_Call]
;   <- 0xFFF4D0C9 (sub_FFF4D0A0) [Code_Near_Call]
;   <- 0xFFF4DB9E (sub_FFF4DB72) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF66250 (sub_FFF66250) [Code_Near_Jump]
; ============================================================================

sub_FFF6626B:
  ; XREF IN: 0xFFF22325(Code_Near_Call), 0xFFF223CB(Code_Near_Call), 0xFFF2A93D(Code_Near_Call), 0xFFF2AA6F(Code_Near_Call), 0xFFF2AC36(Code_Near_Call), 0xFFF2AC9C(Code_Near_Call), 0xFFF2AD1E(Code_Near_Call), 0xFFF2AD5A(Code_Near_Call), ... (+10)
  FFF6626B  FB42D51A0100      mov.l   #byte_11AD5, r4  ; XREF OUT: 0x00011AD5:byte_11AD5
  FFF66271  5845              movu.b  [r4], r5
  FFF66273  6105              cmp     #0, r5
  FFF66275  200D              beq.b   loc_FFF66282  ; XREF OUT: 0xFFF66282:loc_FFF66282
  FFF66277  FB5285DA0000      mov.l   #byte_DA85, r5  ; XREF OUT: 0x0000DA85:byte_DA85
  FFF6627D  F454              btst    #4, [r5].b
  FFF6627F  1B                bne.s   loc_FFF66282  ; XREF OUT: 0xFFF66282:loc_FFF66282
  FFF66280  2ED0              bra.b   sub_FFF66250  ; XREF OUT: 0xFFF66250:sub_FFF66250
loc_FFF66282:
  ; XREF IN: 0xFFF66275(Code_Near_Jump), 0xFFF6627F(Code_Near_Jump)
  FFF66282  02                rts
