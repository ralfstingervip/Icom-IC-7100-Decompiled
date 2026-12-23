; ============================================================================
; Function: sub_FFF77464
; Address:  0xFFF77464 - 0xFFF77479 (size=21 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF72596 (sub_FFF7254A) [Code_Near_Call]
;   <- 0xFFF72603 (sub_FFF725A8) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF76F15 (sub_FFF76F15) [Code_Near_Jump]
; ============================================================================

sub_FFF77464:
  ; XREF IN: 0xFFF72596(Code_Near_Call), 0xFFF72603(Code_Near_Call)
  FFF77464  B894              movu.w  4[r1], r4
  FFF77466  7AB4              bclr    #0Bh, r4
  FFF77468  9094              mov.w   r4, 4[r1]
  FFF7746A  7CF4              btst    #0Fh, r4
  FFF7746C  200C              beq.b   loc_FFF77478  ; XREF OUT: 0xFFF77478:loc_FFF77478
  FFF7746E  7AF4              bclr    #0Fh, r4
  FFF77470  9094              mov.w   r4, 4[r1]
  FFF77472  71117C            add     #7Ch, r1, r1 ; '|'
  FFF77475  38A0FA            bra.w   sub_FFF76F15  ; XREF OUT: 0xFFF76F15:sub_FFF76F15
loc_FFF77478:
  ; XREF IN: 0xFFF7746C(Code_Near_Jump)
  FFF77478  02                rts
