; ============================================================================
; Function: sub_FFF2D2CA
; Address:  0xFFF2D2CA - 0xFFF2D2EF (size=37 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF2E491 (sub_FFF2E41D) [Code_Near_Call]
; ============================================================================

sub_FFF2D2CA:
  ; XREF IN: 0xFFF2E491(Code_Near_Call)
  FFF2D2CA  FB52CFC00000      mov.l   #byte_C0CF, r5  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF2D2D0  595440            movu.b  40h[r5], r4
  FFF2D2D3  FB128ED10000      mov.l   #byte_D18E, r1  ; XREF OUT: 0x0000D18E:byte_D18E
  FFF2D2D9  6DA4              shll    #1Ah, r4
  FFF2D2DB  69C4              shlr    #1Ch, r4
  FFF2D2DD  5B44              movu.b  r4, r4
  FFF2D2DF  6014              sub     #1, r4
  FFF2D2E1  751446            mul     #46h, r4 ; 'F'
  FFF2D2E4  4B41              add     r4, r1
  FFF2D2E6  754346            mov.l   #46h, r3 ; 'F'
  FFF2D2E9  754220            mov.l   #20h, r2 ; ' '
  FFF2D2EC  7F88              sstr.b
  FFF2D2EE  02                rts
