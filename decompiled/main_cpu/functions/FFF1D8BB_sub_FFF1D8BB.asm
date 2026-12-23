; ============================================================================
; Function: sub_FFF1D8BB
; Address:  0xFFF1D8BB - 0xFFF1D8CA (size=15 bytes, chunks=1)
; Callers (4):
;   <- 0xFFF39EEC (sub_FFF39EE5) [Code_Near_Call]
;   <- 0xFFF3AAEB (sub_FFF3AADC) [Code_Near_Call]
;   <- 0xFFF422A5 (sub_FFF422A2) [Code_Near_Call]
;   <- 0xFFF422C3 (sub_FFF422C0) [Code_Near_Call]
; ============================================================================

sub_FFF1D8BB:
  ; XREF IN: 0xFFF39EEC(Code_Near_Call), 0xFFF3AAEB(Code_Near_Call), 0xFFF422A5(Code_Near_Call), 0xFFF422C3(Code_Near_Call)
  FFF1D8BB  FB4208AB0000      mov.l   #byte_AB08, r4  ; XREF OUT: 0x0000AB08:byte_AB08
  FFF1D8C1  5845              movu.b  [r4], r5
  FFF1D8C3  755530            cmp     #30h, r5 ; '0'
  FFF1D8C6  FCDB10            sceq.l  r1
  FFF1D8C9  02                rts
