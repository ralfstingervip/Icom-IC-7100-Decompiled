; ============================================================================
; Function: sub_FFF2B1FC
; Address:  0xFFF2B1FC - 0xFFF2B25E (size=137 bytes, chunks=2)
; Callers (2):
;   <- 0xFFF08A80 (sub_FFF0894A) [Code_Near_Call]
;   <- 0xFFF2B27F (sub_FFF2B25E) [Code_Near_Call]
; Callees (6):
;   -> 0xFFF2B285 (sub_FFF2B285) [Code_Near_Call]
;   -> 0xFFF1754D (sub_FFF1754D) [Code_Near_Call]
;   -> 0xFFF2AFBF (sub_FFF2AFBF) [Code_Near_Call]
;   -> 0xFFF2AFF0 (sub_FFF2AFF0) [Code_Near_Call]
;   -> 0xFFF2B021 (sub_FFF2B021) [Code_Near_Call]
;   -> 0xFFF3A52A (sub_FFF3A52A) [Code_Near_Jump]
; ============================================================================

; --- Chunk 0xFFF2B1FC..0xFFF2B25E ---
sub_FFF2B1FC:
  ; XREF IN: 0xFFF08A80(Code_Near_Call), 0xFFF2B27F(Code_Near_Call)
  FFF2B1FC  6E6A              pushm   r6-r10
  FFF2B1FE  EF38              mov.l   r3, r8
  FFF2B200  5B26              movu.b  r2, r6
  FFF2B202  FB32A6D50000      mov.l   #byte_D5A6, r3  ; XREF OUT: 0x0000D5A6:byte_D5A6
  FFF2B208  5B17              movu.b  r1, r7
  FFF2B20A  EF49              mov.l   r4, r9
  FFF2B20C  590A18            movu.b  arg_0[sp], r10
  FFF2B20F  4436              cmp     [r3], r6
  FFF2B211  2119              bne.b   loc_FFF2B22A  ; XREF OUT: 0xFFF2B22A:loc_FFF2B22A
  FFF2B213  FB32A7D50000      mov.l   #byte_D5A7, r3  ; XREF OUT: 0x0000D5A7:byte_D5A7
  FFF2B219  4437              cmp     [r3], r7
  FFF2B21B  210F              bne.b   loc_FFF2B22A  ; XREF OUT: 0xFFF2B22A:loc_FFF2B22A
  FFF2B21D  FB124DD50000      mov.l   #byte_D54D, r1  ; XREF OUT: 0x0000D54D:byte_D54D
  FFF2B223  754359            mov.l   #59h, r3 ; 'Y'
  FFF2B226  EF82              mov.l   r8, r2
  FFF2B228  7F8F              smovf
loc_FFF2B22A:
  ; XREF IN: 0xFFF2B211(Code_Near_Jump), 0xFFF2B21B(Code_Near_Jump)
  FFF2B22A  EF71              mov.l   r7, r1
  FFF2B22C  EF62              mov.l   r6, r2
  FFF2B22E  395700            bsr.w   sub_FFF2B285  ; XREF OUT: 0xFFF2B285:sub_FFF2B285
  FFF2B231  754359            mov.l   #59h, r3 ; 'Y'
  FFF2B234  EF82              mov.l   r8, r2
  FFF2B236  0517C3FE          bsr.a   sub_FFF1754D  ; XREF OUT: 0xFFF1754D:sub_FFF1754D
  FFF2B23A  EF71              mov.l   r7, r1
  FFF2B23C  EF62              mov.l   r6, r2
  FFF2B23E  5B93              movu.b  r9, r3
  FFF2B240  397FFD            bsr.w   sub_FFF2AFBF  ; XREF OUT: 0xFFF2AFBF:sub_FFF2AFBF
  FFF2B243  EF71              mov.l   r7, r1
  FFF2B245  EF62              mov.l   r6, r2
  FFF2B247  EFA3              mov.l   r10, r3
  FFF2B249  39A7FD            bsr.w   sub_FFF2AFF0  ; XREF OUT: 0xFFF2AFF0:sub_FFF2AFF0
  FFF2B24C  598305            movu.b  5[r8], r3
  FFF2B24F  EF71              mov.l   r7, r1
  FFF2B251  64F3              and     #0Fh, r3
  FFF2B253  EF62              mov.l   r6, r2
  FFF2B255  39CCFD            bsr.w   sub_FFF2B021  ; XREF OUT: 0xFFF2B021:sub_FFF2B021
  FFF2B258  6F6A              popm    r6-r10
  FFF2B25A  0452F600          bra.a   loc_FFF3A8AC  ; XREF OUT: 0xFFF3A8AC:loc_FFF3A8AC
; --- Chunk 0xFFF3A8AC..0xFFF3A8D3 ---
loc_FFF3A8AC:
  ; XREF IN: 0xFFF2B25A(Code_Near_Jump)
  FFF3A8AC  FB42CFC00000      mov.l   #byte_C0CF, r4  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF3A8B2  F54732            btst    #7, 32h[r4].b
  FFF3A8B5  201D              beq.b   loc_FFF3A8D2  ; XREF OUT: 0xFFF3A8D2:loc_FFF3A8D2
  FFF3A8B7  594532            movu.b  32h[r4], r5
  FFF3A8BA  6D95              shll    #19h, r5
  FFF3A8BC  69C5              shlr    #1Ch, r5
  FFF3A8BE  6435              and     #3, r5
  FFF3A8C0  6125              cmp     #2, r5
  FFF3A8C2  2110              bne.b   loc_FFF3A8D2  ; XREF OUT: 0xFFF3A8D2:loc_FFF3A8D2
  FFF3A8C4  FB4288080000      mov.l   #byte_888, r4  ; XREF OUT: 0x00000888:byte_888
  FFF3A8CA  B3C5              movu.b  0Eh[r4], r5
  FFF3A8CC  6105              cmp     #0, r5
  FFF3A8CE  14                beq.s   loc_FFF3A8D2  ; XREF OUT: 0xFFF3A8D2:loc_FFF3A8D2
  FFF3A8CF  385BFC            bra.w   sub_FFF3A52A  ; XREF OUT: 0xFFF3A52A:sub_FFF3A52A
loc_FFF3A8D2:
  ; XREF IN: 0xFFF3A8B5(Code_Near_Jump), 0xFFF3A8C2(Code_Near_Jump), 0xFFF3A8CE(Code_Near_Jump)
  FFF3A8D2  02                rts
