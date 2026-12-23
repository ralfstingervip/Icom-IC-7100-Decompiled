; ============================================================================
; Function: sub_FFF356AF
; Address:  0xFFF356AF - 0xFFF356B7 (size=8 bytes, chunks=1)
; Callers (11):
;   <- 0xFFF03E1C (sub_FFF03E0F) [Code_Near_Call]
;   <- 0xFFF03EF9 (sub_FFF03EDD) [Code_Near_Call]
;   <- 0xFFF03F6C (sub_FFF03F52) [Code_Near_Call]
;   <- 0xFFF041E5 (sub_FFF041D6) [Code_Near_Call]
;   <- 0xFFF04250 (sub_FFF0423A) [Code_Near_Call]
;   <- 0xFFF04264 (sub_FFF0423A) [Code_Near_Call]
;   <- 0xFFF0465E (sub_FFF04637) [Code_Near_Call]
;   <- 0xFFF0475A (sub_FFF0474E) [Code_Near_Call]
;   <- 0xFFF04770 (sub_FFF0474E) [Code_Near_Call]
;   <- 0xFFF355AA (sub_FFF3557A) [Code_Near_Call]
;   <- 0xFFF355DB (sub_FFF355BD) [Code_Near_Call]
; ============================================================================

sub_FFF356AF:
  ; XREF IN: 0xFFF03E1C(Code_Near_Call), 0xFFF03EF9(Code_Near_Call), 0xFFF03F6C(Code_Near_Call), 0xFFF041E5(Code_Near_Call), 0xFFF04250(Code_Near_Call), 0xFFF04264(Code_Near_Call), 0xFFF0465E(Code_Near_Call), 0xFFF0475A(Code_Near_Call), ... (+3)
  FFF356AF  FB5E408008        mov.l   #byte_88040, r5  ; XREF OUT: 0x00088040:byte_88040
  FFF356B4  B8D9              movu.w  6[r5], r1
  FFF356B6  02                rts
