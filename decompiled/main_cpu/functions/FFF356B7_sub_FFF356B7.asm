; ============================================================================
; Function: sub_FFF356B7
; Address:  0xFFF356B7 - 0xFFF356CA (size=19 bytes, chunks=1)
; Callers (7):
;   <- 0xFFF03FEE (sub_FFF03F52) [Code_Near_Call]
;   <- 0xFFF041F1 (sub_FFF041D6) [Code_Near_Call]
;   <- 0xFFF0425C (sub_FFF0423A) [Code_Near_Call]
;   <- 0xFFF04270 (sub_FFF0423A) [Code_Near_Call]
;   <- 0xFFF198AD (sub_FFF1987A) [Code_Near_Call]
;   <- 0xFFF355E0 (sub_FFF355BD) [Code_Near_Call]
;   <- 0xFFF41AE2 (sub_FFF4184B) [Code_Near_Call]
; ============================================================================

sub_FFF356B7:
  ; XREF IN: 0xFFF03FEE(Code_Near_Call), 0xFFF041F1(Code_Near_Call), 0xFFF0425C(Code_Near_Call), 0xFFF04270(Code_Near_Call), 0xFFF198AD(Code_Near_Call), 0xFFF355E0(Code_Near_Call), 0xFFF41AE2(Code_Near_Call)
  FFF356B7  FB5292DA0000      mov.l   #byte_DA92, r5  ; XREF OUT: 0x0000DA92:byte_DA92
  FFF356BD  6601              mov.l   #0, r1
  FFF356BF  F457              btst    #7, [r5].b
  FFF356C1  18                bne.s   loc_FFF356C9  ; XREF OUT: 0xFFF356C9:loc_FFF356C9
  FFF356C2  FB5E608008        mov.l   #byte_88060, r5  ; XREF OUT: 0x00088060:byte_88060
  FFF356C7  5C51              movu.w  [r5], r1
loc_FFF356C9:
  ; XREF IN: 0xFFF356C1(Code_Near_Jump)
  FFF356C9  02                rts
