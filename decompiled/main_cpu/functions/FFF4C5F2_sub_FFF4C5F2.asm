; ============================================================================
; Function: sub_FFF4C5F2
; Address:  0xFFF4C5F2 - 0xFFF4C605 (size=19 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF58235 (sub_FFF57EA9) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF28759 (sub_FFF28759) [Code_Near_Jump]
; ============================================================================

sub_FFF4C5F2:
  ; XREF IN: 0xFFF58235(Code_Near_Call)
  FFF4C5F2  FB42CFC00000      mov.l   #byte_C0CF, r4  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF4C5F8  B94D              movu.w  0Ah[r4], r5
  FFF4C5FA  755583            cmp     #-7Dh, r5
  FFF4C5FD  1F                bne.s   loc_FFF4C604  ; XREF OUT: 0xFFF4C604:loc_FFF4C604
  FFF4C5FE  6601              mov.l   #0, r1
  FFF4C600  0459C1FD          bra.a   sub_FFF28759  ; XREF OUT: 0xFFF28759:sub_FFF28759
loc_FFF4C604:
  ; XREF IN: 0xFFF4C5FD(Code_Near_Jump)
  FFF4C604  02                rts
