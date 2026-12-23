; ============================================================================
; Function: sub_FFF35752
; Address:  0xFFF35752 - 0xFFF3579A (size=72 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF355F3 (sub_FFF355BD) [Code_Near_Call]
; ============================================================================

sub_FFF35752:
  ; XREF IN: 0xFFF355F3(Code_Near_Call)
  FFF35752  5F33              movu.w  r3, r3
  FFF35754  EF2F              mov.l   r2, r15
  FFF35756  EF32              mov.l   r3, r2
  FFF35758  75533E            cmp     #3Eh, r3 ; '>'
  FFF3575B  2B3A              ble.b   loc_FFF35795  ; XREF OUT: 0xFFF35795:loc_FFF35795
  FFF3575D  B81D              movu.w  2[r1], r5
  FFF3575F  5F44              movu.w  r4, r4
  FFF35761  4F35              mul     r3, r5
  FFF35763  06E00915          divu    [r1].uw, r5
  FFF35767  5F53              movu.w  r5, r3
  FFF35769  4734              cmp     r3, r4
  FFF3576B  2B2A              ble.b   loc_FFF35795  ; XREF OUT: 0xFFF35795:loc_FFF35795
  FFF3576D  5FF5              movu.w  r15, r5
  FFF3576F  4334              sub     r3, r4
  FFF35771  4F45              mul     r4, r5
  FFF35773  7705000004        cmp     #40000h, r5
  FFF35778  2218              bgeu.b  loc_FFF35790  ; XREF OUT: 0xFFF35790:loc_FFF35790
  FFF3577A  6825              shlr    #2, r5
  FFF3577C  6C62              shll    #6, r2
  FFF3577E  5F53              movu.w  r5, r3
  FFF35780  5F22              movu.w  r2, r2
  FFF35782  4723              cmp     r2, r3
  FFF35784  2A0C              bgt.b   loc_FFF35790  ; XREF OUT: 0xFFF35790:loc_FFF35790
  FFF35786  EF35              mov.l   r3, r5
  FFF35788  7615FF03          mul     #3FFh, r5
  FFF3578C  FC2725            divu    r2, r5
  FFF3578F  08                bra.s   loc_FFF35797  ; XREF OUT: 0xFFF35797:loc_FFF35797
loc_FFF35790:
  ; XREF IN: 0xFFF35778(Code_Near_Jump), 0xFFF35784(Code_Near_Jump)
  FFF35790  FB5AFF03          mov.l   #3FFh, r5
  FFF35794  0B                bra.s   loc_FFF35797  ; XREF OUT: 0xFFF35797:loc_FFF35797
loc_FFF35795:
  ; XREF IN: 0xFFF3575B(Code_Near_Jump), 0xFFF3576B(Code_Near_Jump)
  FFF35795  6605              mov.l   #0, r5
loc_FFF35797:
  ; XREF IN: 0xFFF3578F(Code_Near_Jump), 0xFFF35794(Code_Near_Jump)
  FFF35797  5F51              movu.w  r5, r1
  FFF35799  02                rts
