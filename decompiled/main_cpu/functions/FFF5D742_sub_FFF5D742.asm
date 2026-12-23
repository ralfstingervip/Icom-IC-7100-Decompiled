; ============================================================================
; Function: sub_FFF5D742
; Address:  0xFFF5D742 - 0xFFF5D840 (size=254 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF5E978 (sub_FFF5E95A) [Code_Near_Call]
; Callees (6):
;   -> 0xFFF5CDFA (sub_FFF5CDFA) [Code_Near_Call]
;   -> 0xFFF613DD (sub_FFF613DD) [Code_Near_Call]
;   -> 0xFFF5CF0D (sub_FFF5CF0D) [Code_Near_Call]
;   -> 0xFFF61476 (sub_FFF61476) [Code_Near_Call]
;   -> 0xFFF61405 (sub_FFF61405) [Code_Near_Call]
;   -> 0xFFF5CE63 (sub_FFF5CE63) [Code_Near_Call]
; ============================================================================

sub_FFF5D742:
  ; XREF IN: 0xFFF5E978(Code_Near_Call)
  FFF5D742  6E68              pushm   r6-r8
  FFF5D744  72003CFF          add     #-0C4h, sp, sp
  FFF5D748  EF17              mov.l   r1, r7
  FFF5D74A  EF01              mov.l   sp, r1
  FFF5D74C  EF28              mov.l   r2, r8
  FFF5D74E  39ACF6            bsr.w   sub_FFF5CDFA  ; XREF OUT: 0xFFF5CDFA:sub_FFF5CDFA
  FFF5D751  710138            add     #0C4h+var_8C, sp, r1
  FFF5D754  EF72              mov.l   r7, r2
  FFF5D756  754354            mov.l   #54h, r3 ; 'T'
  FFF5D759  FF2613            add     r1, r3, r6
  FFF5D75C  7F87              smovu
  FFF5D75E  6602              mov.l   #0, r2
  FFF5D760  FF0136            sub     r3, r6, r1
  FFF5D763  7F88              sstr.b
  FFF5D765  710138            add     #0C4h+var_8C, sp, r1
  FFF5D768  6602              mov.l   #0, r2
  FFF5D76A  FB36FF            mov.l   #-1, r3
  FFF5D76D  7F80              suntil.b
  FFF5D76F  FB46FE            mov.l   #-2, r4
  FFF5D772  FF0534            sub     r3, r4, r5
  FFF5D775  6015              sub     #1, r5
  FFF5D777  0A                bra.s   loc_FFF5D781  ; XREF OUT: 0xFFF5D781:loc_FFF5D781
loc_FFF5D778:
  ; XREF IN: 0xFFF5D78A(Code_Near_Jump)
  FFF5D778  5834              movu.b  [r3], r4
  FFF5D77A  75545C            cmp     #5Ch, r4 ; '\'
  FFF5D77D  200F              beq.b   loc_FFF5D78C  ; XREF OUT: 0xFFF5D78C:loc_FFF5D78C
  FFF5D77F  6015              sub     #1, r5
loc_FFF5D781:
  ; XREF IN: 0xFFF5D777(Code_Near_Jump)
  FFF5D781  710338            add     #0C4h+var_8C, sp, r3
  FFF5D784  5F55              movu.w  r5, r5
  FFF5D786  4B53              add     r5, r3
  FFF5D788  6105              cmp     #0, r5
  FFF5D78A  2AEE              bgt.b   loc_FFF5D778  ; XREF OUT: 0xFFF5D778:loc_FFF5D778
loc_FFF5D78C:
  ; XREF IN: 0xFFF5D77D(Code_Near_Jump)
  FFF5D78C  FF2275            add     r7, r5, r2
  FFF5D78F  F83400            mov.b   #0, [r3]
  FFF5D792  72019000          add     #0C4h+var_34, sp, r1
  FFF5D796  6212              add     #1, r2
  FFF5D798  754314            mov.l   #14h, r3
  FFF5D79B  FF2613            add     r1, r3, r6
  FFF5D79E  7F87              smovu
  FFF5D7A0  6602              mov.l   #0, r2
  FFF5D7A2  FF0136            sub     r3, r6, r1
  FFF5D7A5  7F88              sstr.b
  FFF5D7A7  EF03              mov.l   sp, r3
  FFF5D7A9  7202A800          add     #0C4h+var_1C, sp, r2
  FFF5D7AD  710138            add     #0C4h+var_8C, sp, r1
  FFF5D7B0  392D3C            bsr.w   sub_FFF613DD  ; XREF OUT: 0xFFF613DD:sub_FFF613DD
  FFF5D7B3  395AF7            bsr.w   sub_FFF5CF0D  ; XREF OUT: 0xFFF5CF0D:sub_FFF5CF0D
  FFF5D7B6  711600            add     #0, r1, r6
  FFF5D7B9  217C              bne.b   loc_FFF5D835  ; XREF OUT: 0xFFF5D835:loc_FFF5D835
  FFF5D7BB  7205AC00          add     #0C4h+var_18, sp, r5
  FFF5D7BF  E78502            mov.l   r5, 8[r8]
  FFF5D7C2  F9860C00          mov.l   #0, 30h[r8]
loc_FFF5D7C6:
  ; XREF IN: 0xFFF5D7F8(Code_Near_Jump), 0xFFF5D806(Code_Near_Jump), 0xFFF5D81E(Code_Near_Jump), 0xFFF5D825(Code_Near_Jump)
  FFF5D7C6  E5880C0B          mov.l   30h[r8], 2Ch[r8]
  FFF5D7CA  F9850614          mov.w   #14h, 0Ch[r8]
  FFF5D7CE  ED012A            mov.l   0C4h+var_1C[sp], r1
  FFF5D7D1  EF82              mov.l   r8, r2
  FFF5D7D3  39A33C            bsr.w   sub_FFF61476  ; XREF OUT: 0xFFF61476:sub_FFF61476
  FFF5D7D6  3937F7            bsr.w   sub_FFF5CF0D  ; XREF OUT: 0xFFF5CF0D:sub_FFF5CF0D
  FFF5D7D9  711600            add     #0, r1, r6
  FFF5D7DC  214B              bne.b   loc_FFF5D827  ; XREF OUT: 0xFFF5D827:loc_FFF5D827
  FFF5D7DE  59850E            movu.b  0Eh[r8], r5
  FFF5D7E1  6125              cmp     #2, r5
  FFF5D7E3  2110              bne.b   loc_FFF5D7F3  ; XREF OUT: 0xFFF5D7F3:loc_FFF5D7F3
  FFF5D7E5  ED8202            mov.l   8[r8], r2
  FFF5D7E8  FB36FF            mov.l   #-1, r3
  FFF5D7EB  72019000          add     #0C4h+var_34, sp, r1
  FFF5D7EF  7F83              scmpu
  FFF5D7F1  2036              beq.b   loc_FFF5D827  ; XREF OUT: 0xFFF5D827:loc_FFF5D827
loc_FFF5D7F3:
  ; XREF IN: 0xFFF5D7E3(Code_Near_Jump)
  FFF5D7F3  59850E            movu.b  0Eh[r8], r5
  FFF5D7F6  6135              cmp     #3, r5
  FFF5D7F8  21CE              bne.b   loc_FFF5D7C6  ; XREF OUT: 0xFFF5D7C6:loc_FFF5D7C6
  FFF5D7FA  ED8202            mov.l   8[r8], r2
  FFF5D7FD  FB36FF            mov.l   #-1, r3
  FFF5D800  72019000          add     #0C4h+var_34, sp, r1
  FFF5D804  7F83              scmpu
  FFF5D806  21C0              bne.b   loc_FFF5D7C6  ; XREF OUT: 0xFFF5D7C6:loc_FFF5D7C6
  FFF5D808  E5880C0B          mov.l   30h[r8], 2Ch[r8]
  FFF5D80C  F9850614          mov.w   #14h, 0Ch[r8]
  FFF5D810  ED012A            mov.l   0C4h+var_1C[sp], r1
  FFF5D813  EF82              mov.l   r8, r2
  FFF5D815  39613C            bsr.w   sub_FFF61476  ; XREF OUT: 0xFFF61476:sub_FFF61476
  FFF5D818  39F5F6            bsr.w   sub_FFF5CF0D  ; XREF OUT: 0xFFF5CF0D:sub_FFF5CF0D
  FFF5D81B  711600            add     #0, r1, r6
  FFF5D81E  21A8              bne.b   loc_FFF5D7C6  ; XREF OUT: 0xFFF5D7C6:loc_FFF5D7C6
  FFF5D820  59850E            movu.b  0Eh[r8], r5
  FFF5D823  6125              cmp     #2, r5
  FFF5D825  21A1              bne.b   loc_FFF5D7C6  ; XREF OUT: 0xFFF5D7C6:loc_FFF5D7C6
loc_FFF5D827:
  ; XREF IN: 0xFFF5D7DC(Code_Near_Jump), 0xFFF5D7F1(Code_Near_Jump)
  FFF5D827  ED012A            mov.l   0C4h+var_1C[sp], r1
  FFF5D82A  39DB3B            bsr.w   sub_FFF61405  ; XREF OUT: 0xFFF61405:sub_FFF61405
  FFF5D82D  39E0F6            bsr.w   sub_FFF5CF0D  ; XREF OUT: 0xFFF5CF0D:sub_FFF5CF0D
  FFF5D830  6106              cmp     #0, r6
  FFF5D832  1B                bne.s   loc_FFF5D835  ; XREF OUT: 0xFFF5D835:loc_FFF5D835
  FFF5D833  EF16              mov.l   r1, r6
loc_FFF5D835:
  ; XREF IN: 0xFFF5D7B9(Code_Near_Jump), 0xFFF5D832(Code_Near_Jump)
  FFF5D835  754244            mov.l   #44h, r2 ; 'D'
  FFF5D838  EF61              mov.l   r6, r1
  FFF5D83A  3929F6            bsr.w   sub_FFF5CE63  ; XREF OUT: 0xFFF5CE63:sub_FFF5CE63
  FFF5D83D  3F6834            rtsd    #0D0h, r6-r8
