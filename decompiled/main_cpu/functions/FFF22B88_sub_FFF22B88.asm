; ============================================================================
; Function: sub_FFF22B88
; Address:  0xFFF22B88 - 0xFFF22B9F (size=23 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF2266C (sub_FFF22661) [Code_Near_Call]
;   <- 0xFFF22740 (sub_FFF22740) [Code_Near_Call]
;   <- 0xFFF229E6 (sub_FFF229E6) [Code_Near_Call]
; ============================================================================

sub_FFF22B88:
  ; XREF IN: 0xFFF2266C(Code_Near_Call), 0xFFF22740(Code_Near_Call), 0xFFF229E6(Code_Near_Call)
  FFF22B88  FB5203D60000      mov.l   #byte_D603, r5  ; XREF OUT: 0x0000D603:byte_D603
  FFF22B8E  F5560B            btst    #6, 0Bh[r5].b
  FFF22B91  200D              beq.b   loc_FFF22B9E  ; XREF OUT: 0xFFF22B9E:loc_FFF22B9E
  FFF22B93  F15E0B            bclr    #6, 0Bh[r5].b
  FFF22B96  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF22B9C  F054              bset    #4, [r5].b
loc_FFF22B9E:
  ; XREF IN: 0xFFF22B91(Code_Near_Jump)
  FFF22B9E  02                rts
