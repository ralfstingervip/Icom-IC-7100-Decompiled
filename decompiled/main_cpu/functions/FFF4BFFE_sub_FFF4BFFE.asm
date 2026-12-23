; ============================================================================
; Function: sub_FFF4BFFE
; Address:  0xFFF4BFFE - 0xFFF4C016 (size=24 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF371E4 (sub_FFF37194) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF4BFBF (sub_FFF4BFBF) [Code_Near_Call]
; ============================================================================

sub_FFF4BFFE:
  ; XREF IN: 0xFFF371E4(Code_Near_Call)
  FFF4BFFE  FB42CFC00000      mov.l   #byte_C0CF, r4  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF4C004  B94D              movu.w  0Ah[r4], r5
  FFF4C006  6601              mov.l   #0, r1
  FFF4C008  755585            cmp     #-7Bh, r5
  FFF4C00B  12                beq.s   loc_FFF4C015  ; XREF OUT: 0xFFF4C015:loc_FFF4C015
  FFF4C00C  755584            cmp     #-7Ch, r5
  FFF4C00F  16                beq.s   loc_FFF4C015  ; XREF OUT: 0xFFF4C015:loc_FFF4C015
  FFF4C010  39AFFF            bsr.w   sub_FFF4BFBF  ; XREF OUT: 0xFFF4BFBF:sub_FFF4BFBF
  FFF4C013  6641              mov.l   #4, r1
loc_FFF4C015:
  ; XREF IN: 0xFFF4C00B(Code_Near_Jump), 0xFFF4C00F(Code_Near_Jump)
  FFF4C015  02                rts
