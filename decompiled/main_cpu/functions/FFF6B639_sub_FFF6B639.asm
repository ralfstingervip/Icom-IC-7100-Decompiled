; ============================================================================
; Function: sub_FFF6B639
; Address:  0xFFF6B639 - 0xFFF6B68D (size=84 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF2B874 (sub_FFF2B808) [Code_Near_Call]
;   <- 0xFFF38F7C (sub_FFF38F57) [Code_Near_Call]
; Callees (4):
;   -> 0xFFF6B9D2 (sub_FFF6B9D2) [Code_Near_Call]
;   -> 0xFFF6B488 (sub_FFF6B488) [Code_Near_Call]
;   -> 0xFFF6B630 (sub_FFF6B630) [Code_Near_Call]
;   -> 0xFFF5EB40 (sub_FFF5EB40) [Code_Near_Jump]
; ============================================================================

sub_FFF6B639:
  ; XREF IN: 0xFFF2B874(Code_Near_Call), 0xFFF38F7C(Code_Near_Call)
  FFF6B639  6E67              pushm   r6-r7
  FFF6B63B  5F16              movu.w  r1, r6
  FFF6B63D  FB4284220000      mov.l   #byte_2284, r4  ; XREF OUT: 0x00002284:byte_2284
  FFF6B643  FDA265            shar    #2, r6, r5
  FFF6B646  FB72B6220000      mov.l   #byte_22B6, r7  ; XREF OUT: 0x000022B6:byte_22B6
  FFF6B64C  90C1              mov.w   r1, 4[r4]
  FFF6B64E  90CD              mov.w   r5, 6[r4]
  FFF6B650  EF71              mov.l   r7, r1
  FFF6B652  754315            mov.l   #15h, r3
  FFF6B655  6602              mov.l   #0, r2
  FFF6B657  7F88              sstr.b
  FFF6B659  6436              and     #3, r6
  FFF6B65B  EF65              mov.l   r6, r5
  FFF6B65D  FB2260130000      mov.l   #byte_1360, r2  ; XREF OUT: 0x00001360:byte_1360
  FFF6B663  751530            mul     #30h, r5 ; '0'
  FFF6B666  4B52              add     r5, r2
  FFF6B668  B523              movu.b  14h[r2], r3
  FFF6B66A  EF71              mov.l   r7, r1
  FFF6B66C  7F8F              smovf
  FFF6B66E  EF72              mov.l   r7, r2
  FFF6B670  FB12A1220000      mov.l   #byte_22A1, r1  ; XREF OUT: 0x000022A1:byte_22A1
  FFF6B676  395C03            bsr.w   sub_FFF6B9D2  ; XREF OUT: 0xFFF6B9D2:sub_FFF6B9D2
  FFF6B679  390FFE            bsr.w   sub_FFF6B488  ; XREF OUT: 0xFFF6B488:sub_FFF6B488
  FFF6B67C  EF16              mov.l   r1, r6
  FFF6B67E  39B2FF            bsr.w   sub_FFF6B630  ; XREF OUT: 0xFFF6B630:sub_FFF6B630
  FFF6B681  EF12              mov.l   r1, r2
  FFF6B683  6603              mov.l   #0, r3
  FFF6B685  EF61              mov.l   r6, r1
  FFF6B687  6F67              popm    r6-r7
  FFF6B689  04B734FF          bra.a   sub_FFF5EB40  ; XREF OUT: 0xFFF5EB40:sub_FFF5EB40
