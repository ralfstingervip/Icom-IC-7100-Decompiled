; ============================================================================
; Function: sub_FFF39E33
; Address:  0xFFF39E33 - 0xFFF39E46 (size=19 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF39E06 (sub_FFF39DF8) [Code_Near_Call]
; ============================================================================

sub_FFF39E33:
  ; XREF IN: 0xFFF39E06(Code_Near_Call)
  FFF39E33  FB42CFC00000      mov.l   #byte_C0CF, r4  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF39E39  594532            movu.b  32h[r4], r5
  FFF39E3C  6D95              shll    #19h, r5
  FFF39E3E  69C5              shlr    #1Ch, r5
  FFF39E40  FD74D504          xor     #4, r5
  FFF39E44  5B51              movu.b  r5, r1
