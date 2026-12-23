; ============================================================================
; Function: sub_FFF3C400
; Address:  0xFFF3C400 - 0xFFF3C45E (size=94 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF3C2AE (sub_FFF3C0ED) [Code_Near_Call]
; ============================================================================

sub_FFF3C400:
  ; XREF IN: 0xFFF3C2AE(Code_Near_Call)
  FFF3C400  FB4282B90000      mov.l   #byte_B982, r4  ; XREF OUT: 0x0000B982:byte_B982
  FFF3C406  5A45B105          movu.b  5B1h[r4], r5
  FFF3C40A  6105              cmp     #0, r5
  FFF3C40C  2051              beq.b   loc_FFF3C45D  ; XREF OUT: 0xFFF3C45D:loc_FFF3C45D
  FFF3C40E  FB22CFC00000      mov.l   #byte_C0CF, r2  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF3C414  B92D              movu.w  0Ah[r2], r5
  FFF3C416  61D5              cmp     #0Dh, r5
  FFF3C418  2012              beq.b   loc_FFF3C42A  ; XREF OUT: 0xFFF3C42A:loc_FFF3C42A
  FFF3C41A  75551A            cmp     #1Ah, r5
  FFF3C41D  2011              beq.b   loc_FFF3C42E  ; XREF OUT: 0xFFF3C42E:loc_FFF3C42E
  FFF3C41F  61C5              cmp     #0Ch, r5
  FFF3C421  2010              beq.b   loc_FFF3C431  ; XREF OUT: 0xFFF3C431:loc_FFF3C431
  FFF3C423  755519            cmp     #19h, r5
  FFF3C426  200E              beq.b   loc_FFF3C434  ; XREF OUT: 0xFFF3C434:loc_FFF3C434
  FFF3C428  2E0F              bra.b   loc_FFF3C437  ; XREF OUT: 0xFFF3C437:loc_FFF3C437
loc_FFF3C42A:
  ; XREF IN: 0xFFF3C418(Code_Near_Jump)
  FFF3C42A  6614              mov.l   #1, r4
  FFF3C42C  2E0D              bra.b   loc_FFF3C439  ; XREF OUT: 0xFFF3C439:loc_FFF3C439
loc_FFF3C42E:
  ; XREF IN: 0xFFF3C41D(Code_Near_Jump)
  FFF3C42E  6624              mov.l   #2, r4
  FFF3C430  09                bra.s   loc_FFF3C439  ; XREF OUT: 0xFFF3C439:loc_FFF3C439
loc_FFF3C431:
  ; XREF IN: 0xFFF3C421(Code_Near_Jump)
  FFF3C431  6634              mov.l   #3, r4
  FFF3C433  0E                bra.s   loc_FFF3C439  ; XREF OUT: 0xFFF3C439:loc_FFF3C439
loc_FFF3C434:
  ; XREF IN: 0xFFF3C426(Code_Near_Jump)
  FFF3C434  6644              mov.l   #4, r4
  FFF3C436  0B                bra.s   loc_FFF3C439  ; XREF OUT: 0xFFF3C439:loc_FFF3C439
loc_FFF3C437:
  ; XREF IN: 0xFFF3C428(Code_Near_Jump)
  FFF3C437  6604              mov.l   #0, r4
loc_FFF3C439:
  ; XREF IN: 0xFFF3C42C(Code_Near_Jump), 0xFFF3C430(Code_Near_Jump), 0xFFF3C433(Code_Near_Jump), 0xFFF3C436(Code_Near_Jump)
  FFF3C439  FB32D4CCF8FF      mov.l   #off_FFF8CCD4, r3  ; XREF OUT: 0xFFF8CCD4:off_FFF8CCD4
  FFF3C43F  6C24              shll    #2, r4
  FFF3C441  4B43              add     r4, r3
  FFF3C443  5C35              movu.w  [r3], r5
  FFF3C445  7705FFFF00        cmp     #0FFFFh, r5
  FFF3C44A  11                beq.s   loc_FFF3C453  ; XREF OUT: 0xFFF3C453:loc_FFF3C453
  FFF3C44B  FB42A8360000      mov.l   #byte_36A8, r4  ; XREF OUT: 0x000036A8:byte_36A8
  FFF3C451  904D              mov.w   r5, 2[r4]
loc_FFF3C453:
  ; XREF IN: 0xFFF3C44A(Code_Near_Jump)
  FFF3C453  B83D              movu.w  2[r3], r5
  FFF3C455  7705FFFF00        cmp     #0FFFFh, r5
  FFF3C45A  13                beq.s   loc_FFF3C45D  ; XREF OUT: 0xFFF3C45D:loc_FFF3C45D
  FFF3C45B  91A5              mov.w   r5, 0Ch[r2]
loc_FFF3C45D:
  ; XREF IN: 0xFFF3C40C(Code_Near_Jump), 0xFFF3C45A(Code_Near_Jump)
  FFF3C45D  02                rts
