; ============================================================================
; Function: sub_FFF57A9C
; Address:  0xFFF57A9C - 0xFFF57AA5 (size=9 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF65C2C (sub_FFF65B7E) [Code_Near_Call]
; ============================================================================

sub_FFF57A9C:
  ; XREF IN: 0xFFF65C2C(Code_Near_Call)
  FFF57A9C  B19D              movu.b  7[r1], r5
  FFF57A9E  755547            cmp     #47h, r5 ; 'G'
  FFF57AA1  FCDB10            sceq.l  r1
  FFF57AA4  02                rts
