; ============================================================================
; Function: sub_FFF24F2D
; Address:  0xFFF24F2D - 0xFFF24F45 (size=24 bytes, chunks=1)
; Callers (14):
;   <- 0xFFF1CD8D (sub_FFF1CD23) [Code_Near_Call]
;   <- 0xFFF1CEF7 (sub_FFF1CD23) [Code_Near_Call]
;   <- 0xFFF20CCC (sub_FFF20C9D) [Code_Near_Call]
;   <- 0xFFF213E1 (sub_FFF21368) [Code_Near_Call]
;   <- 0xFFF21717 (sub_FFF216C7) [Code_Near_Call]
;   <- 0xFFF2448F (sub_FFF243AA) [Code_Near_Jump]
;   <- 0xFFF24F62 (sub_FFF24F45) [Code_Near_Jump]
;   <- 0xFFF3C182 (sub_FFF3C0ED) [Code_Near_Call]
;   <- 0xFFF3C3A5 (sub_FFF3C392) [Code_Near_Call]
;   <- 0xFFF4C73F (sub_FFF4C6B3) [Code_Near_Call]
;   <- 0xFFF54BCA (sub_FFF549D4) [Code_Near_Call]
;   <- 0xFFF69B3E (sub_FFF699BB) [Code_Near_Call]
;   <- 0xFFF69C74 (sub_FFF699BB) [Code_Near_Call]
;   <- 0xFFF6A4CD (sub_FFF6A2BA) [Code_Near_Call]
; ============================================================================

sub_FFF24F2D:
  ; XREF IN: 0xFFF1CD8D(Code_Near_Call), 0xFFF1CEF7(Code_Near_Call), 0xFFF20CCC(Code_Near_Call), 0xFFF213E1(Code_Near_Call), 0xFFF21717(Code_Near_Call), 0xFFF2448F(Code_Near_Jump), 0xFFF24F62(Code_Near_Jump), 0xFFF3C182(Code_Near_Call), ... (+6)
  FFF24F2D  FB42FAAE0000      mov.l   #byte_AEFA, r4  ; XREF OUT: 0x0000AEFA:byte_AEFA
  FFF24F33  5845              movu.b  [r4], r5
  FFF24F35  6105              cmp     #0, r5
  FFF24F37  200D              beq.b   loc_FFF24F44  ; XREF OUT: 0xFFF24F44:loc_FFF24F44
  FFF24F39  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF24F3F  F054              bset    #4, [r5].b
  FFF24F41  F84400            mov.b   #0, [r4]
loc_FFF24F44:
  ; XREF IN: 0xFFF24F37(Code_Near_Jump)
  FFF24F44  02                rts
