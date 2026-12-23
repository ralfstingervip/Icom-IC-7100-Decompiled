; ============================================================================
; Function: sub_FFF5D642
; Address:  0xFFF5D642 - 0xFFF5D742 (size=256 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF5F52E (sub_FFF5F525) [Code_Near_Call]
;   <- 0xFFF5F557 (sub_FFF5F54E) [Code_Near_Call]
; Callees (5):
;   -> 0xFFF5CDFA (sub_FFF5CDFA) [Code_Near_Call]
;   -> 0xFFF613DD (sub_FFF613DD) [Code_Near_Call]
;   -> 0xFFF5CF0D (sub_FFF5CF0D) [Code_Near_Call]
;   -> 0xFFF61476 (sub_FFF61476) [Code_Near_Call]
;   -> 0xFFF61405 (sub_FFF61405) [Code_Near_Call]
; ============================================================================

sub_FFF5D642:
  ; XREF IN: 0xFFF5F52E(Code_Near_Call), 0xFFF5F557(Code_Near_Call)
  FFF5D642  6E68              pushm   r6-r8
  FFF5D644  72000CFF          add     #-0F4h, sp, sp
  FFF5D648  EF17              mov.l   r1, r7
  FFF5D64A  EF01              mov.l   sp, r1
  FFF5D64C  EF28              mov.l   r2, r8
  FFF5D64E  39ACF7            bsr.w   sub_FFF5CDFA  ; XREF OUT: 0xFFF5CDFA:sub_FFF5CDFA
  FFF5D651  710138            add     #0F4h+var_BC, sp, r1
  FFF5D654  EF72              mov.l   r7, r2
  FFF5D656  754354            mov.l   #54h, r3 ; 'T'
  FFF5D659  FF2613            add     r1, r3, r6
  FFF5D65C  7F87              smovu
  FFF5D65E  6602              mov.l   #0, r2
  FFF5D660  FF0136            sub     r3, r6, r1
  FFF5D663  7F88              sstr.b
  FFF5D665  710138            add     #0F4h+var_BC, sp, r1
  FFF5D668  6602              mov.l   #0, r2
  FFF5D66A  FB36FF            mov.l   #-1, r3
  FFF5D66D  7F80              suntil.b
  FFF5D66F  FB46FE            mov.l   #-2, r4
  FFF5D672  FF0534            sub     r3, r4, r5
  FFF5D675  6015              sub     #1, r5
  FFF5D677  0A                bra.s   loc_FFF5D681  ; XREF OUT: 0xFFF5D681:loc_FFF5D681
loc_FFF5D678:
  ; XREF IN: 0xFFF5D68A(Code_Near_Jump)
  FFF5D678  5834              movu.b  [r3], r4
  FFF5D67A  75545C            cmp     #5Ch, r4 ; '\'
  FFF5D67D  200F              beq.b   loc_FFF5D68C  ; XREF OUT: 0xFFF5D68C:loc_FFF5D68C
  FFF5D67F  6015              sub     #1, r5
loc_FFF5D681:
  ; XREF IN: 0xFFF5D677(Code_Near_Jump)
  FFF5D681  710338            add     #0F4h+var_BC, sp, r3
  FFF5D684  5F55              movu.w  r5, r5
  FFF5D686  4B53              add     r5, r3
  FFF5D688  6105              cmp     #0, r5
  FFF5D68A  2AEE              bgt.b   loc_FFF5D678  ; XREF OUT: 0xFFF5D678:loc_FFF5D678
loc_FFF5D68C:
  ; XREF IN: 0xFFF5D67D(Code_Near_Jump)
  FFF5D68C  FF2275            add     r7, r5, r2
  FFF5D68F  F83400            mov.b   #0, [r3]
  FFF5D692  72019000          add     #0F4h+var_64, sp, r1
  FFF5D696  6212              add     #1, r2
  FFF5D698  754314            mov.l   #14h, r3
  FFF5D69B  FF2613            add     r1, r3, r6
  FFF5D69E  7F87              smovu
  FFF5D6A0  6602              mov.l   #0, r2
  FFF5D6A2  FF0136            sub     r3, r6, r1
  FFF5D6A5  7F88              sstr.b
  FFF5D6A7  EF03              mov.l   sp, r3
  FFF5D6A9  7202A800          add     #0F4h+var_4C, sp, r2
  FFF5D6AD  710138            add     #0F4h+var_BC, sp, r1
  FFF5D6B0  392D3D            bsr.w   sub_FFF613DD  ; XREF OUT: 0xFFF613DD:sub_FFF613DD
  FFF5D6B3  395AF8            bsr.w   sub_FFF5CF0D  ; XREF OUT: 0xFFF5CF0D:sub_FFF5CF0D
  FFF5D6B6  711600            add     #0, r1, r6
  FFF5D6B9  2179              bne.b   loc_FFF5D732  ; XREF OUT: 0xFFF5D732:loc_FFF5D732
  FFF5D6BB  7205AC00          add     #0F4h+var_48, sp, r5
  FFF5D6BF  E70532            mov.l   r5, 0F4h+var_2C[sp]
  FFF5D6C2  F9063C00          mov.l   #0, 0F4h+var_4[sp]
  FFF5D6C6  754714            mov.l   #14h, r7
loc_FFF5D6C9:
  ; XREF IN: 0xFFF5D6FD(Code_Near_Jump), 0xFFF5D70C(Code_Near_Jump)
  FFF5D6C9  E5003C3B          mov.l   0F4h+var_4[sp], 0F4h+var_8[sp]
  FFF5D6CD  ED012A            mov.l   0F4h+var_4C[sp], r1
  FFF5D6D0  D70766            mov.w   r7, 0F4h+var_28[sp]
  FFF5D6D3  7202C000          add     #0F4h+var_34, sp, r2
  FFF5D6D7  399F3D            bsr.w   sub_FFF61476  ; XREF OUT: 0xFFF61476:sub_FFF61476
  FFF5D6DA  3933F8            bsr.w   sub_FFF5CF0D  ; XREF OUT: 0xFFF5CF0D:sub_FFF5CF0D
  FFF5D6DD  711600            add     #0, r1, r6
  FFF5D6E0  2144              bne.b   loc_FFF5D724  ; XREF OUT: 0xFFF5D724:loc_FFF5D724
  FFF5D6E2  5905CE            movu.b  0F4h+var_26[sp], r5
  FFF5D6E5  6115              cmp     #1, r5
  FFF5D6E7  2111              bne.b   loc_FFF5D6F8  ; XREF OUT: 0xFFF5D6F8:loc_FFF5D6F8
  FFF5D6E9  72019000          add     #0F4h+var_64, sp, r1
  FFF5D6ED  7202AC00          add     #0F4h+var_48, sp, r2
  FFF5D6F1  FB36FF            mov.l   #-1, r3
  FFF5D6F4  7F83              scmpu
  FFF5D6F6  202E              beq.b   loc_FFF5D724  ; XREF OUT: 0xFFF5D724:loc_FFF5D724
loc_FFF5D6F8:
  ; XREF IN: 0xFFF5D6E7(Code_Near_Jump)
  FFF5D6F8  5905CE            movu.b  0F4h+var_26[sp], r5
  FFF5D6FB  6135              cmp     #3, r5
  FFF5D6FD  21CC              bne.b   loc_FFF5D6C9  ; XREF OUT: 0xFFF5D6C9:loc_FFF5D6C9
  FFF5D6FF  72019000          add     #0F4h+var_64, sp, r1
  FFF5D703  7202AC00          add     #0F4h+var_48, sp, r2
  FFF5D707  FB36FF            mov.l   #-1, r3
  FFF5D70A  7F83              scmpu
  FFF5D70C  21BD              bne.b   loc_FFF5D6C9  ; XREF OUT: 0xFFF5D6C9:loc_FFF5D6C9
  FFF5D70E  E5003C3B          mov.l   0F4h+var_4[sp], 0F4h+var_8[sp]
  FFF5D712  ED012A            mov.l   0F4h+var_4C[sp], r1
  FFF5D715  D70766            mov.w   r7, 0F4h+var_28[sp]
  FFF5D718  7202C000          add     #0F4h+var_34, sp, r2
  FFF5D71C  395A3D            bsr.w   sub_FFF61476  ; XREF OUT: 0xFFF61476:sub_FFF61476
  FFF5D71F  39EEF7            bsr.w   sub_FFF5CF0D  ; XREF OUT: 0xFFF5CF0D:sub_FFF5CF0D
  FFF5D722  EF16              mov.l   r1, r6
loc_FFF5D724:
  ; XREF IN: 0xFFF5D6E0(Code_Near_Jump), 0xFFF5D6F6(Code_Near_Jump)
  FFF5D724  ED012A            mov.l   0F4h+var_4C[sp], r1
  FFF5D727  39DE3C            bsr.w   sub_FFF61405  ; XREF OUT: 0xFFF61405:sub_FFF61405
  FFF5D72A  39E3F7            bsr.w   sub_FFF5CF0D  ; XREF OUT: 0xFFF5CF0D:sub_FFF5CF0D
  FFF5D72D  6106              cmp     #0, r6
  FFF5D72F  1B                bne.s   loc_FFF5D732  ; XREF OUT: 0xFFF5D732:loc_FFF5D732
  FFF5D730  EF16              mov.l   r1, r6
loc_FFF5D732:
  ; XREF IN: 0xFFF5D6B9(Code_Near_Jump), 0xFFF5D72F(Code_Near_Jump)
  FFF5D732  7202C000          add     #0F4h+var_34, sp, r2
  FFF5D736  754334            mov.l   #34h, r3 ; '4'
  FFF5D739  EF81              mov.l   r8, r1
  FFF5D73B  7F8F              smovf
  FFF5D73D  EF61              mov.l   r6, r1
  FFF5D73F  3F6840            rtsd    #100h, r6-r8
