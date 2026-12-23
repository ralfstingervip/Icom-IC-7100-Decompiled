; ============================================================================
; Function: sub_FFF4F5D7
; Address:  0xFFF4F5D7 - 0xFFF4F617 (size=64 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF4A3AE (sub_FFF4A2C6) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF1B36A (sub_FFF1B36A) [Code_Near_Call]
; ============================================================================

sub_FFF4F5D7:
  ; XREF IN: 0xFFF4A3AE(Code_Near_Call)
  FFF4F5D7  7EA6              push.l  r6
  FFF4F5D9  FB42A7C30000      mov.l   #byte_C3A7, r4  ; XREF OUT: 0x0000C3A7:byte_C3A7
  FFF4F5DF  5845              movu.b  [r4], r5
  FFF4F5E1  EF16              mov.l   r1, r6
  FFF4F5E3  75422B            mov.l   #2Bh, r2 ; '+'
  FFF4F5E6  6105              cmp     #0, r5
  FFF4F5E8  14                beq.s   loc_FFF4F5EC  ; XREF OUT: 0xFFF4F5EC:loc_FFF4F5EC
  FFF4F5E9  754224            mov.l   #24h, r2 ; '$'
loc_FFF4F5EC:
  ; XREF IN: 0xFFF4F5E8(Code_Near_Jump)
  FFF4F5EC  B0C5              movu.b  2[r4], r5
  FFF4F5EE  6105              cmp     #0, r5
  FFF4F5F0  13                beq.s   loc_FFF4F5F3  ; XREF OUT: 0xFFF4F5F3:loc_FFF4F5F3
  FFF4F5F1  6082              sub     #8, r2
loc_FFF4F5F3:
  ; XREF IN: 0xFFF4F5F0(Code_Near_Jump)
  FFF4F5F3  FB12B4C30000      mov.l   #byte_C3B4, r1  ; XREF OUT: 0x0000C3B4:byte_C3B4
  FFF4F5F9  5B22              movu.b  r2, r2
  FFF4F5FB  056FBDFC          bsr.a   sub_FFF1B36A  ; XREF OUT: 0xFFF1B36A:sub_FFF1B36A
  FFF4F5FF  6603              mov.l   #0, r3
  FFF4F601  FB42B4C30000      mov.l   #byte_C3B4, r4  ; XREF OUT: 0x0000C3B4:byte_C3B4
  FFF4F607  09                bra.s   loc_FFF4F610  ; XREF OUT: 0xFFF4F610:loc_FFF4F610
loc_FFF4F608:
  ; XREF IN: 0xFFF4F612(Code_Near_Jump)
  FFF4F608  FD3845            movu.b  [r4+], r5
  FFF4F60B  6213              add     #1, r3
  FFF4F60D  FD2065            mov.b   r5, [r6+]
loc_FFF4F610:
  ; XREF IN: 0xFFF4F607(Code_Near_Jump)
  FFF4F610  4713              cmp     r1, r3
  FFF4F612  29F6              blt.b   loc_FFF4F608  ; XREF OUT: 0xFFF4F608:loc_FFF4F608
  FFF4F614  3F6601            rtsd    #4, r6-r6
