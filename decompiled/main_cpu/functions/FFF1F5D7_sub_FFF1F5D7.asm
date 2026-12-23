; ============================================================================
; Function: sub_FFF1F5D7
; Address:  0xFFF1F5D7 - 0xFFF1F5EE (size=23 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF21B79 (sub_FFF21A70) [Code_Near_Call]
;   <- 0xFFF41B46 (sub_FFF4184B) [Code_Near_Call]
;   <- 0xFFF4362C (sub_FFF4361A) [Code_Near_Call]
; ============================================================================

sub_FFF1F5D7:
  ; XREF IN: 0xFFF21B79(Code_Near_Call), 0xFFF41B46(Code_Near_Call), 0xFFF4362C(Code_Near_Call)
  FFF1F5D7  FB52C5D70000      mov.l   #byte_D7C5, r5  ; XREF OUT: 0x0000D7C5:byte_D7C5
  FFF1F5DD  F457              btst    #7, [r5].b
  FFF1F5DF  200E              beq.b   loc_FFF1F5ED  ; XREF OUT: 0xFFF1F5ED:loc_FFF1F5ED
  FFF1F5E1  F05F              bclr    #7, [r5].b
  FFF1F5E3  F05E              bclr    #6, [r5].b
  FFF1F5E5  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF1F5EB  F054              bset    #4, [r5].b
loc_FFF1F5ED:
  ; XREF IN: 0xFFF1F5DF(Code_Near_Jump)
  FFF1F5ED  02                rts
