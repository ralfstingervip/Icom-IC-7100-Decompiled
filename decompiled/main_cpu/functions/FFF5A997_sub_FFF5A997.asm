; ============================================================================
; Function: sub_FFF5A997
; Address:  0xFFF5A997 - 0xFFF5A9C0 (size=41 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF4D50A (sub_FFF4D508) [Code_Near_Jump]
;   <- 0xFFF4FDB1 (sub_FFF4FE07) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF5A965 (sub_FFF5A965) [Code_Near_Call]
; ============================================================================

sub_FFF5A997:
  ; XREF IN: 0xFFF4D50A(Code_Near_Jump), 0xFFF4FDB1(Code_Near_Call)
  FFF5A997  6E67              pushm   r6-r7
  FFF5A999  EF17              mov.l   r1, r7
  FFF5A99B  5B26              movu.b  r2, r6
  FFF5A99D  39C8FF            bsr.w   sub_FFF5A965  ; XREF OUT: 0xFFF5A965:sub_FFF5A965
  FFF5A9A0  4716              cmp     r1, r6
  FFF5A9A2  281B              bge.b   loc_FFF5A9BD  ; XREF OUT: 0xFFF5A9BD:loc_FFF5A9BD
  FFF5A9A4  FB4248D00000      mov.l   #byte_D048, r4  ; XREF OUT: 0x0000D048:byte_D048
  FFF5A9AA  FEC645            movu.b  [r6, r4], r5
  FFF5A9AD  FB22F7FB0000      mov.l   #byte_FBF7, r2  ; XREF OUT: 0x0000FBF7:byte_FBF7
  FFF5A9B3  6C35              shll    #3, r5
  FFF5A9B5  4B52              add     r5, r2
  FFF5A9B7  6683              mov.l   #8, r3
  FFF5A9B9  EF71              mov.l   r7, r1
  FFF5A9BB  7F8F              smovf
loc_FFF5A9BD:
  ; XREF IN: 0xFFF5A9A2(Code_Near_Jump)
  FFF5A9BD  3F6702            rtsd    #8, r6-r7
