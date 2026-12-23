; ============================================================================
; Function: sub_FFF281D3
; Address:  0xFFF281D3 - 0xFFF28217 (size=68 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF28A54 (sub_FFF288CC) [Code_Near_Call]
; ============================================================================

sub_FFF281D3:
  ; XREF IN: 0xFFF28A54(Code_Near_Call)
  FFF281D3  6E67              pushm   r6-r7
  FFF281D5  FB128EB20000      mov.l   #byte_B28E, r1  ; XREF OUT: 0x0000B28E:byte_B28E
  FFF281DB  754314            mov.l   #14h, r3
  FFF281DE  754220            mov.l   #20h, r2 ; ' '
  FFF281E1  7F88              sstr.b
  FFF281E3  FB72CFC00000      mov.l   #byte_C0CF, r7  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF281E9  B97D              movu.w  0Ah[r7], r5
  FFF281EB  FB621247F8FF      mov.l   #(aM1+1), r6; "M-1"  ; XREF OUT: 0xFFF84712
  FFF281F1  75151C            mul     #1Ch, r5
  FFF281F4  FF2165            add     r6, r5, r1
  FFF281F7  6602              mov.l   #0, r2
  FFF281F9  FB36FF            mov.l   #-1, r3
  FFF281FC  7F80              suntil.b
  FFF281FE  FB46FE            mov.l   #-2, r4
  FFF28201  B97D              movu.w  0Ah[r7], r5
  FFF28203  FF0334            sub     r3, r4, r3
  FFF28206  75151C            mul     #1Ch, r5
  FFF28209  FB128EB20000      mov.l   #byte_B28E, r1  ; XREF OUT: 0x0000B28E:byte_B28E
  FFF2820F  FF2265            add     r6, r5, r2
  FFF28212  7F8F              smovf
  FFF28214  3F6702            rtsd    #8, r6-r7
