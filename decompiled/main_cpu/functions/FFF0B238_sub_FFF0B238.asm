; ============================================================================
; Function: sub_FFF0B238
; Address:  0xFFF0B238 - 0xFFF0B270 (size=56 bytes, chunks=1)
; Callees (2):
;   -> 0xFFF0E487 (sub_FFF0E487) [Code_Near_Call]
;   -> 0xFFF0ABCD (sub_FFF0ABCD) [Code_Near_Jump]
; ============================================================================

sub_FFF0B238:
  ; XREF IN: 0xFFF7DB28(Data_Offset)
  FFF0B238  7EA6              push.l  r6
  FFF0B23A  FB42EAD50000      mov.l   #byte_D5EA, r4  ; XREF OUT: 0x0000D5EA:byte_D5EA
  FFF0B240  EF16              mov.l   r1, r6
  FFF0B242  B241              movu.b  8[r4], r1
  FFF0B244  F54709            btst    #7, 9[r4].b
  FFF0B247  FCDB22            scgeu.l r2
  FFF0B24A  64F1              and     #0Fh, r1
  FFF0B24C  053B3200          bsr.a   sub_FFF0E487  ; XREF OUT: 0xFFF0E487:sub_FFF0E487
  FFF0B250  FB42EAD50000      mov.l   #byte_D5EA, r4  ; XREF OUT: 0x0000D5EA:byte_D5EA
  FFF0B256  B245              movu.b  8[r4], r5
  FFF0B258  6331              mul     #3, r1
  FFF0B25A  6845              shlr    #4, r5
  FFF0B25C  5B55              movu.b  r5, r5
  FFF0B25E  FB3242C10000      mov.l   #byte_C142, r3  ; XREF OUT: 0x0000C142:byte_C142
  FFF0B264  4B51              add     r5, r1
  FFF0B266  FEC132            movu.b  [r1, r3], r2
  FFF0B269  EF61              mov.l   r6, r1
  FFF0B26B  7EB6              pop     r6
  FFF0B26D  3860F9            bra.w   sub_FFF0ABCD  ; XREF OUT: 0xFFF0ABCD:sub_FFF0ABCD
