; ============================================================================
; Function: sub_FFF22661
; Address:  0xFFF22661 - 0xFFF22685 (size=36 bytes, chunks=1)
; Callers (11):
;   <- 0xFFF0BDB1 (sub_FFF0BDAD) [Code_Near_Call]
;   <- 0xFFF21A8D (sub_FFF21A70) [Code_Near_Call]
;   <- 0xFFF22685 (sub_FFF22685) [Code_Near_Call]
;   <- 0xFFF226B7 (sub_FFF226B7) [Code_Near_Call]
;   <- 0xFFF227E7 (sub_FFF22762) [Code_Near_Call]
;   <- 0xFFF228B5 (sub_FFF2283B) [Code_Near_Call]
;   <- 0xFFF2295A (sub_FFF228EB) [Code_Near_Call]
;   <- 0xFFF3C00D (sub_FFF3BF6F) [Code_Near_Call]
;   <- 0xFFF41B4A (sub_FFF4184B) [Code_Near_Call]
;   <- 0xFFF41C02 (sub_FFF4184B) [Code_Near_Call]
;   <- 0xFFF42719 (sub_FFF42629) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF22B88 (sub_FFF22B88) [Code_Near_Call]
;   -> 0xFFF0F3E5 (sub_FFF0F3E5) [Code_Near_Jump]
; ============================================================================

sub_FFF22661:
  ; XREF IN: 0xFFF0BDB1(Code_Near_Call), 0xFFF21A8D(Code_Near_Call), 0xFFF22685(Code_Near_Call), 0xFFF226B7(Code_Near_Call), 0xFFF227E7(Code_Near_Call), 0xFFF228B5(Code_Near_Call), 0xFFF2295A(Code_Near_Call), 0xFFF3C00D(Code_Near_Call), ... (+3)
  FFF22661  FB5203D60000      mov.l   #byte_D603, r5  ; XREF OUT: 0x0000D603:byte_D603
  FFF22667  F5570B            btst    #7, 0Bh[r5].b
  FFF2266A  201A              beq.b   loc_FFF22684  ; XREF OUT: 0xFFF22684:loc_FFF22684
  FFF2266C  391C05            bsr.w   sub_FFF22B88  ; XREF OUT: 0xFFF22B88:sub_FFF22B88
  FFF2266F  FB5203D60000      mov.l   #byte_D603, r5  ; XREF OUT: 0x0000D603:byte_D603
  FFF22675  F15F0B            bclr    #7, 0Bh[r5].b
  FFF22678  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF2267E  F054              bset    #4, [r5].b
  FFF22680  0465CDFE          bra.a   sub_FFF0F3E5  ; XREF OUT: 0xFFF0F3E5:sub_FFF0F3E5
loc_FFF22684:
  ; XREF IN: 0xFFF2266A(Code_Near_Jump)
  FFF22684  02                rts
