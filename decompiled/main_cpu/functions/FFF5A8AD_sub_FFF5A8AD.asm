; ============================================================================
; Function: sub_FFF5A8AD
; Address:  0xFFF5A8AD - 0xFFF5A95C (size=175 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF1BBAE (sub_FFF1B9B1) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF5AB8E (sub_FFF5AB8E) [Code_Near_Call]
;   -> 0xFFF1AAA0 (sub_FFF1AAA0) [Code_Near_Call]
; ============================================================================

sub_FFF5A8AD:
  ; XREF IN: 0xFFF1BBAE(Code_Near_Call)
  FFF5A8AD  6E6A              pushm   r6-r10
  FFF5A8AF  6605              mov.l   #0, r5
  FFF5A8B1  FB42A1FB0000      mov.l   #byte_FBA1, r4  ; XREF OUT: 0x0000FBA1:byte_FBA1
  FFF5A8B7  FBF2A3FB0000      mov.l   #byte_FBA3, r15  ; XREF OUT: 0x0000FBA3:byte_FBA3
  FFF5A8BD  FBA2F6FB0000      mov.l   #byte_FBF6, r10  ; XREF OUT: 0x0000FBF6:byte_FBF6
  FFF5A8C3  FB92F4FB0000      mov.l   #byte_FBF4, r9  ; XREF OUT: 0x0000FBF4:byte_FBF4
  FFF5A8C9  D345              mov.w   r5, [r4]
  FFF5A8CB  C3F5              mov.b   r5, [r15]
  FFF5A8CD  C3A5              mov.b   r5, [r10]
  FFF5A8CF  EF91              mov.l   r9, r1
  FFF5A8D1  6623              mov.l   #2, r3
  FFF5A8D3  7542FF            mov.l   #-1, r2
  FFF5A8D6  7F88              sstr.b
  FFF5A8D8  FB8297FC0000      mov.l   #byte_FC97, r8  ; XREF OUT: 0x0000FC97:byte_FC97
  FFF5A8DE  EF81              mov.l   r8, r1
  FFF5A8E0  6633              mov.l   #3, r3
  FFF5A8E2  7542FF            mov.l   #-1, r2
  FFF5A8E5  7F88              sstr.b
  FFF5A8E7  66A7              mov.l   #0Ah, r7
  FFF5A8E9  FB623ED00000      mov.l   #byte_D03E, r6  ; XREF OUT: 0x0000D03E:byte_D03E
loc_FFF5A8EF:
  ; XREF IN: 0xFFF5A920(Code_Near_Jump)
  FFF5A8EF  5862              movu.b  [r6], r2
  FFF5A8F1  61A2              cmp     #0Ah, r2
  FFF5A8F3  222F              bgeu.b  loc_FFF5A922  ; XREF OUT: 0xFFF5A922:loc_FFF5A922
  FFF5A8F5  FB12A4FB0000      mov.l   #byte_FBA4, r1  ; XREF OUT: 0x0000FBA4:byte_FBA4
  FFF5A8FB  FDC325            shll    #3, r2, r5
  FFF5A8FE  6604              mov.l   #0, r4
  FFF5A900  4B51              add     r5, r1
  FFF5A902  EF43              mov.l   r4, r3
  FFF5A904  398A02            bsr.w   sub_FFF5AB8E  ; XREF OUT: 0xFFF5AB8E:sub_FFF5AB8E
  FFF5A907  FD3862            movu.b  [r6+], r2
  FFF5A90A  6603              mov.l   #0, r3
  FFF5A90C  EF91              mov.l   r9, r1
  FFF5A90E  059201FC          bsr.a   sub_FFF1AAA0  ; XREF OUT: 0xFFF1AAA0:sub_FFF1AAA0
  FFF5A912  FBF2A3FB0000      mov.l   #byte_FBA3, r15  ; XREF OUT: 0x0000FBA3:byte_FBA3
  FFF5A918  58F5              movu.b  [r15], r5
  FFF5A91A  6215              add     #1, r5
  FFF5A91C  C3F5              mov.b   r5, [r15]
  FFF5A91E  6017              sub     #1, r7
  FFF5A920  21CF              bne.b   loc_FFF5A8EF  ; XREF OUT: 0xFFF5A8EF:loc_FFF5A8EF
loc_FFF5A922:
  ; XREF IN: 0xFFF5A8F3(Code_Near_Jump)
  FFF5A922  754714            mov.l   #14h, r7
  FFF5A925  FB6248D00000      mov.l   #byte_D048, r6  ; XREF OUT: 0x0000D048:byte_D048
loc_FFF5A92B:
  ; XREF IN: 0xFFF5A957(Code_Near_Jump)
  FFF5A92B  5862              movu.b  [r6], r2
  FFF5A92D  755214            cmp     #14h, r2
  FFF5A930  2229              bgeu.b  loc_FFF5A959  ; XREF OUT: 0xFFF5A959:loc_FFF5A959
  FFF5A932  FB12F7FB0000      mov.l   #byte_FBF7, r1  ; XREF OUT: 0x0000FBF7:byte_FBF7
  FFF5A938  FDC325            shll    #3, r2, r5
  FFF5A93B  4B51              add     r5, r1
  FFF5A93D  6604              mov.l   #0, r4
  FFF5A93F  6613              mov.l   #1, r3
  FFF5A941  394D02            bsr.w   sub_FFF5AB8E  ; XREF OUT: 0xFFF5AB8E:sub_FFF5AB8E
  FFF5A944  FD3862            movu.b  [r6+], r2
  FFF5A947  6603              mov.l   #0, r3
  FFF5A949  EF81              mov.l   r8, r1
  FFF5A94B  055501FC          bsr.a   sub_FFF1AAA0  ; XREF OUT: 0xFFF1AAA0:sub_FFF1AAA0
  FFF5A94F  58A5              movu.b  [r10], r5
  FFF5A951  6215              add     #1, r5
  FFF5A953  C3A5              mov.b   r5, [r10]
  FFF5A955  6017              sub     #1, r7
  FFF5A957  21D4              bne.b   loc_FFF5A92B  ; XREF OUT: 0xFFF5A92B:loc_FFF5A92B
loc_FFF5A959:
  ; XREF IN: 0xFFF5A930(Code_Near_Jump)
  FFF5A959  3F6A05            rtsd    #14h, r6-r10
