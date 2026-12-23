; ============================================================================
; Function: sub_FFF3DEA8
; Address:  0xFFF3DEA8 - 0xFFF3DFF7 (size=335 bytes, chunks=1)
; Callers (7):
;   <- 0xFFF3DCEE (sub_FFF3DCE6) [Code_Near_Call]
;   <- 0xFFF3DCFC (sub_FFF35FF2) [Code_Near_Call]
;   <- 0xFFF3DD0D (sub_FFF3DD02) [Code_Near_Call]
;   <- 0xFFF3DD21 (sub_FFF3DD13) [Code_Near_Call]
;   <- 0xFFF3DDFC (sub_FFF3DDF2) [Code_Near_Call]
;   <- 0xFFF3DE35 (sub_FFF3DE2B) [Code_Near_Call]
;   <- 0xFFF3DE74 (sub_FFF3DE64) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF1AA0A (sub_FFF1AA0A) [Code_Near_Call]
;   -> 0xFFF1A9E2 (sub_FFF1A9E2) [Code_Near_Call]
; ============================================================================

sub_FFF3DEA8:
  ; XREF IN: 0xFFF3DCEE(Code_Near_Call), 0xFFF3DCFC(Code_Near_Call), 0xFFF3DD0D(Code_Near_Call), 0xFFF3DD21(Code_Near_Call), 0xFFF3DDFC(Code_Near_Call), 0xFFF3DE35(Code_Near_Call), 0xFFF3DE74(Code_Near_Call)
  FFF3DEA8  6E67              pushm   r6-r7
  FFF3DEAA  FB7283D90000      mov.l   #byte_D983, r7  ; XREF OUT: 0x0000D983:byte_D983
  FFF3DEB0  5873              movu.b  [r7], r3
  FFF3DEB2  6103              cmp     #0, r3
  FFF3DEB4  2015              beq.b   loc_FFF3DEC9  ; XREF OUT: 0xFFF3DEC9:loc_FFF3DEC9
  FFF3DEB6  FB5283D90000      mov.l   #byte_D983, r5  ; XREF OUT: 0x0000D983:byte_D983
  FFF3DEBC  EF54              mov.l   r5, r4
  FFF3DEBE  F451              btst    #1, [r5].b
  FFF3DEC0  FCDB52            scgeu.l r5
  FFF3DEC3  715200            add     #0, r5, r2
  FFF3DEC6  3A8300            beq.w   loc_FFF3DF49  ; XREF OUT: 0xFFF3DF49:loc_FFF3DF49
loc_FFF3DEC9:
  ; XREF IN: 0xFFF3DEB4(Code_Near_Jump)
  FFF3DEC9  FB6274070000      mov.l   #byte_774, r6  ; XREF OUT: 0x00000774:byte_774
  FFF3DECF  EC62              mov.l   [r6], r2
  FFF3DED1  FB1262D90000      mov.l   #byte_D962, r1  ; XREF OUT: 0x0000D962:byte_D962
  FFF3DED7  6653              mov.l   #5, r3
  FFF3DED9  0531CBFD          bsr.a   sub_FFF1AA0A  ; XREF OUT: 0xFFF1AA0A:sub_FFF1AA0A
  FFF3DEDD  B163              movu.b  4[r6], r3
  FFF3DEDF  FB528781F9FF      mov.l   #(aSx3393DvChecks+1Eh), r5; ""  ; XREF OUT: 0xFFF98187
  FFF3DEE5  FEC354            movu.b  [r3, r5], r4
  FFF3DEE8  B26D              movu.b  9[r6], r5
  FFF3DEEA  FBF262D90000      mov.l   #byte_D962, r15  ; XREF OUT: 0x0000D962:byte_D962
  FFF3DEF0  6C45              shll    #4, r5
  FFF3DEF2  49650A            add     0Ah[r6], r5
  FFF3DEF5  B9E2              movu.w  0Ch[r6], r2
  FFF3DEF7  C7F405            mov.b   r4, 5[r15]
  FFF3DEFA  C7F506            mov.b   r5, 6[r15]
  FFF3DEFD  FB1269D90000      mov.l   #byte_D969, r1  ; XREF OUT: 0x0000D969:byte_D969
  FFF3DF03  05DFCAFD          bsr.a   sub_FFF1A9E2  ; XREF OUT: 0xFFF1A9E2:sub_FFF1A9E2
  FFF3DF07  98EB              mov.w   6[r6], r3
  FFF3DF09  6614              mov.l   #1, r4
  FFF3DF0B  6103              cmp     #0, r3
  FFF3DF0D  2904              blt.b   loc_FFF3DF11  ; XREF OUT: 0xFFF3DF11:loc_FFF3DF11
  FFF3DF0F  6604              mov.l   #0, r4
loc_FFF3DF11:
  ; XREF IN: 0xFFF3DF0D(Code_Near_Jump)
  FFF3DF11  FB5274070000      mov.l   #byte_774, r5  ; XREF OUT: 0x00000774:byte_774
  FFF3DF17  6C44              shll    #4, r4
  FFF3DF19  F5560E            btst    #6, 0Eh[r5].b
  FFF3DF1C  FCDB52            scgeu.l r5
  FFF3DF1F  4B54              add     r5, r4
  FFF3DF21  FBF262D90000      mov.l   #byte_D962, r15  ; XREF OUT: 0x0000D962:byte_D962
  FFF3DF27  7E23              abs     r3
  FFF3DF29  C7F409            mov.b   r4, 9[r15]
  FFF3DF2C  FB126CD90000      mov.l   #byte_D96C, r1  ; XREF OUT: 0x0000D96C:byte_D96C
  FFF3DF32  5F32              movu.w  r3, r2
  FFF3DF34  05AECAFD          bsr.a   sub_FFF1A9E2  ; XREF OUT: 0xFFF1A9E2:sub_FFF1A9E2
  FFF3DF38  FB5283D90000      mov.l   #byte_D983, r5  ; XREF OUT: 0x0000D983:byte_D983
  FFF3DF3E  EF54              mov.l   r5, r4
  FFF3DF40  F451              btst    #1, [r5].b
  FFF3DF42  FCDB52            scgeu.l r5
  FFF3DF45  5873              movu.b  [r7], r3
  FFF3DF47  EF52              mov.l   r5, r2
loc_FFF3DF49:
  ; XREF IN: 0xFFF3DEC6(Code_Near_Jump)
  FFF3DF49  6103              cmp     #0, r3
  FFF3DF4B  2166              bne.b   loc_FFF3DFB1  ; XREF OUT: 0xFFF3DFB1:loc_FFF3DFB1
  FFF3DF4D  FB52B7D50000      mov.l   #byte_D5B7, r5  ; XREF OUT: 0x0000D5B7:byte_D5B7
  FFF3DF53  5853              movu.b  [r5], r3
  FFF3DF55  6113              cmp     #1, r3
  FFF3DF57  1A                bne.s   loc_FFF3DF61  ; XREF OUT: 0xFFF3DF61:loc_FFF3DF61
  FFF3DF58  FB12F4880000      mov.l   #byte_88F4, r1  ; XREF OUT: 0x000088F4:byte_88F4
  FFF3DF5E  5815              movu.b  [r1], r5
  FFF3DF60  09                bra.s   loc_FFF3DF69  ; XREF OUT: 0xFFF3DF69:loc_FFF3DF69
loc_FFF3DF61:
  ; XREF IN: 0xFFF3DF57(Code_Near_Jump)
  FFF3DF61  FB523BAA0000      mov.l   #byte_AA3B, r5  ; XREF OUT: 0x0000AA3B:byte_AA3B
  FFF3DF67  5855              movu.b  [r5], r5
loc_FFF3DF69:
  ; XREF IN: 0xFFF3DF60(Code_Near_Jump)
  FFF3DF69  FBF262D90000      mov.l   #byte_D962, r15  ; XREF OUT: 0x0000D962:byte_D962
  FFF3DF6F  C7F50D            mov.b   r5, 0Dh[r15]
  FFF3DF72  6113              cmp     #1, r3
  FFF3DF74  2111              bne.b   loc_FFF3DF85  ; XREF OUT: 0xFFF3DF85:loc_FFF3DF85
  FFF3DF76  FB32F9880000      mov.l   #byte_88F9, r3  ; XREF OUT: 0x000088F9:byte_88F9
  FFF3DF7C  5835              movu.b  [r3], r5
  FFF3DF7E  6105              cmp     #0, r5
  FFF3DF80  15                beq.s   loc_FFF3DF85  ; XREF OUT: 0xFFF3DF85:loc_FFF3DF85
  FFF3DF81  75459E            mov.l   #-62h, r5
  FFF3DF84  09                bra.s   loc_FFF3DF8D  ; XREF OUT: 0xFFF3DF8D:loc_FFF3DF8D
loc_FFF3DF85:
  ; XREF IN: 0xFFF3DF74(Code_Near_Jump), 0xFFF3DF80(Code_Near_Jump)
  FFF3DF85  FB3233AA0000      mov.l   #byte_AA33, r3  ; XREF OUT: 0x0000AA33:byte_AA33
  FFF3DF8B  B0B5              movu.b  2[r3], r5
loc_FFF3DF8D:
  ; XREF IN: 0xFFF3DF84(Code_Near_Jump)
  FFF3DF8D  C7F50E            mov.b   r5, 0Eh[r15]
  FFF3DF90  FB3274070000      mov.l   #byte_774, r3  ; XREF OUT: 0x00000774:byte_774
  FFF3DF96  FB5262D90000      mov.l   #byte_D962, r5  ; XREF OUT: 0x0000D962:byte_D962
  FFF3DF9C  F5370E            btst    #7, 0Eh[r3].b
  FFF3DF9F  FCE1520F          bmgeu   #0, 0Fh[r5].b
  FFF3DFA3  FB32A8D50000      mov.l   #byte_D5A8, r3  ; XREF OUT: 0x0000D5A8:byte_D5A8
  FFF3DFA9  F436              btst    #6, [r3].b
  FFF3DFAB  FCE5520F          bmgeu   #1, 0Fh[r5].b
  FFF3DFAF  2E15              bra.b   loc_FFF3DFC4  ; XREF OUT: 0xFFF3DFC4:loc_FFF3DFC4
loc_FFF3DFB1:
  ; XREF IN: 0xFFF3DF4B(Code_Near_Jump)
  FFF3DFB1  F440              btst    #0, [r4].b
  FFF3DFB3  2011              beq.b   loc_FFF3DFC4  ; XREF OUT: 0xFFF3DFC4:loc_FFF3DFC4
  FFF3DFB5  FBF262D90000      mov.l   #byte_D962, r15  ; XREF OUT: 0x0000D962:byte_D962
  FFF3DFBB  F9F906FF00        mov.w   #0FFh, 0Ch[r15]
  FFF3DFC0  F9F40E00          mov.b   #0, 0Eh[r15]
loc_FFF3DFC4:
  ; XREF IN: 0xFFF3DFAF(Code_Near_Jump), 0xFFF3DFB3(Code_Near_Jump)
  FFF3DFC4  FB5262D90000      mov.l   #byte_D962, r5  ; XREF OUT: 0x0000D962:byte_D962
  FFF3DFCA  FBF2F6AA0000      mov.l   #byte_AAF6, r15  ; XREF OUT: 0x0000AAF6:byte_AAF6
  FFF3DFD0  F4F0              btst    #0, [r15].b
  FFF3DFD2  FCE1520C          bmgeu   #0, 0Ch[r5].b
  FFF3DFD6  7C02              btst    #0, r2
  FFF3DFD8  FCF9520F          bmgeu   #6, 0Fh[r5].b
  FFF3DFDC  F442              btst    #2, [r4].b
  FFF3DFDE  FCF5520F          bmgeu   #5, 0Fh[r5].b
  FFF3DFE2  F443              btst    #3, [r4].b
  FFF3DFE4  FCF1520F          bmgeu   #4, 0Fh[r5].b
  FFF3DFE8  FB4282D90000      mov.l   #byte_D982, r4  ; XREF OUT: 0x0000D982:byte_D982
  FFF3DFEE  F440              btst    #0, [r4].b
  FFF3DFF0  FCE9520F          bmgeu   #2, 0Fh[r5].b
  FFF3DFF4  3F6702            rtsd    #8, r6-r7
