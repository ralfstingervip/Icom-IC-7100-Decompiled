; ============================================================================
; Function: sub_FFF0BA9F
; Address:  0xFFF0BA9F - 0xFFF0BB8D (size=238 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF06FAC (sub_FFF06F87) [Code_Near_Call]
; Callees (5):
;   -> 0xFFF3E934 (sub_FFF3E934) [Code_Near_Call]
;   -> 0xFFF3EA12 (sub_FFF3EA12) [Code_Near_Call]
;   -> 0xFFF0BD6A (sub_FFF0BD6A) [Code_Near_Call]
;   -> 0xFFF0BBF7 (sub_FFF0BBF7) [Code_Near_Call]
;   -> 0xFFF0BDFB (sub_FFF0BDFB) [Code_Near_Call]
; ============================================================================

sub_FFF0BA9F:
  ; XREF IN: 0xFFF06FAC(Code_Near_Call)
  FFF0BA9F  6E67              pushm   r6-r7
  FFF0BAA1  05932E03          bsr.a   sub_FFF3E934  ; XREF OUT: 0xFFF3E934:sub_FFF3E934
  FFF0BAA5  056D2F03          bsr.a   sub_FFF3EA12  ; XREF OUT: 0xFFF3EA12:sub_FFF3EA12
  FFF0BAA9  FBF2C3890000      mov.l   #byte_89C3, r15  ; XREF OUT: 0x000089C3:byte_89C3
  FFF0BAAF  59F501            movu.b  1[r15], r5
  FFF0BAB2  7555F0            cmp     #-10h, r5
  FFF0BAB5  2905              blt.b   loc_FFF0BABA  ; XREF OUT: 0xFFF0BABA:loc_FFF0BABA
  FFF0BAB7  38CA00            bra.w   loc_FFF0BB81  ; XREF OUT: 0xFFF0BB81:loc_FFF0BB81
loc_FFF0BABA:
  ; XREF IN: 0xFFF0BAB5(Code_Near_Jump)
  FFF0BABA  755527            cmp     #27h, r5 ; '''
  FFF0BABD  2305              bltu.b  loc_FFF0BAC2  ; XREF OUT: 0xFFF0BAC2:loc_FFF0BAC2
  FFF0BABF  38BF00            bra.w   loc_FFF0BB7E  ; XREF OUT: 0xFFF0BB7E:loc_FFF0BB7E
loc_FFF0BAC2:
  ; XREF IN: 0xFFF0BABD(Code_Near_Jump)
  FFF0BAC2  FB32A8D3F7FF      mov.l   #unk_FFF7D3A8, r3  ; XREF OUT: 0xFFF7D3A8:unk_FFF7D3A8
  FFF0BAC8  6C35              shll    #3, r5
  FFF0BACA  4B53              add     r5, r3
  FFF0BACC  5837              movu.b  [r3], r7
  FFF0BACE  A839              mov.l   4[r3], r1
  FFF0BAD0  6107              cmp     #0, r7
  FFF0BAD2  3AAC00            beq.w   loc_FFF0BB7E  ; XREF OUT: 0xFFF0BB7E:loc_FFF0BB7E
  FFF0BAD5  FB423F8A0000      mov.l   #byte_8A3F, r4  ; XREF OUT: 0x00008A3F:byte_8A3F
  FFF0BADB  5846              movu.b  [r4], r6
  FFF0BADD  6046              sub     #4, r6
  FFF0BADF  6101              cmp     #0, r1
  FFF0BAE1  202B              beq.b   loc_FFF0BB0C  ; XREF OUT: 0xFFF0BB0C:loc_FFF0BB0C
  FFF0BAE3  5B66              movu.b  r6, r6
  FFF0BAE5  6106              cmp     #0, r6
  FFF0BAE7  201E              beq.b   loc_FFF0BB05  ; XREF OUT: 0xFFF0BB05:loc_FFF0BB05
  FFF0BAE9  EF13              mov.l   r1, r3
  FFF0BAEB  6602              mov.l   #0, r2
  FFF0BAED  59F502            movu.b  2[r15], r5
loc_FFF0BAF0:
  ; XREF IN: 0xFFF0BB03(Code_Near_Jump)
  FFF0BAF0  FD3834            movu.b  [r3+], r4
  FFF0BAF3  4754              cmp     r5, r4
  FFF0BAF5  19                bne.s   loc_FFF0BAFE  ; XREF OUT: 0xFFF0BAFE:loc_FFF0BAFE
  FFF0BAF6  661F              mov.l   #1, r15
  FFF0BAF8  4B27              add     r2, r7
  FFF0BAFA  6016              sub     #1, r6
  FFF0BAFC  2E12              bra.b   loc_FFF0BB0E  ; XREF OUT: 0xFFF0BB0E:loc_FFF0BB0E
loc_FFF0BAFE:
  ; XREF IN: 0xFFF0BAF5(Code_Near_Jump)
  FFF0BAFE  6212              add     #1, r2
  FFF0BB00  7554FD            cmp     #-3, r4
  FFF0BB03  21ED              bne.b   loc_FFF0BAF0  ; XREF OUT: 0xFFF0BAF0:loc_FFF0BAF0
loc_FFF0BB05:
  ; XREF IN: 0xFFF0BAE7(Code_Near_Jump)
  FFF0BB05  5815              movu.b  [r1], r5
  FFF0BB07  7555FE            cmp     #-2, r5
  FFF0BB0A  2174              bne.b   loc_FFF0BB7E  ; XREF OUT: 0xFFF0BB7E:loc_FFF0BB7E
loc_FFF0BB0C:
  ; XREF IN: 0xFFF0BAE1(Code_Near_Jump)
  FFF0BB0C  660F              mov.l   #0, r15
loc_FFF0BB0E:
  ; XREF IN: 0xFFF0BAFC(Code_Near_Jump)
  FFF0BB0E  5B77              movu.b  r7, r7
  FFF0BB10  FB42E0D4F7FF      mov.l   #unk_FFF7D4E0, r4  ; XREF OUT: 0xFFF7D4E0:unk_FFF7D4E0
  FFF0BB16  FDC475            shll    #4, r7, r5
  FFF0BB19  4B54              add     r5, r4
  FFF0BB1B  FB52B7D50000      mov.l   #byte_D5B7, r5  ; XREF OUT: 0x0000D5B7:byte_D5B7
  FFF0BB21  5853              movu.b  [r5], r3
  FFF0BB23  6103              cmp     #0, r3
  FFF0BB25  1D                bne.s   loc_FFF0BB2A  ; XREF OUT: 0xFFF0BB2A:loc_FFF0BB2A
  FFF0BB26  F447              btst    #7, [r4].b
  FFF0BB28  2056              beq.b   loc_FFF0BB7E  ; XREF OUT: 0xFFF0BB7E:loc_FFF0BB7E
loc_FFF0BB2A:
  ; XREF IN: 0xFFF0BB25(Code_Near_Jump)
  FFF0BB2A  6113              cmp     #1, r3
  FFF0BB2C  1D                bne.s   loc_FFF0BB31  ; XREF OUT: 0xFFF0BB31:loc_FFF0BB31
  FFF0BB2D  F446              btst    #6, [r4].b
  FFF0BB2F  204F              beq.b   loc_FFF0BB7E  ; XREF OUT: 0xFFF0BB7E:loc_FFF0BB7E
loc_FFF0BB31:
  ; XREF IN: 0xFFF0BB2C(Code_Near_Jump)
  FFF0BB31  FB32F8AA0000      mov.l   #byte_AAF8, r3  ; XREF OUT: 0x0000AAF8:byte_AAF8
  FFF0BB37  5835              movu.b  [r3], r5
  FFF0BB39  6135              cmp     #3, r5
  FFF0BB3B  1D                bne.s   loc_FFF0BB40  ; XREF OUT: 0xFFF0BB40:loc_FFF0BB40
  FFF0BB3C  F444              btst    #4, [r4].b
  FFF0BB3E  2040              beq.b   loc_FFF0BB7E  ; XREF OUT: 0xFFF0BB7E:loc_FFF0BB7E
loc_FFF0BB40:
  ; XREF IN: 0xFFF0BB3B(Code_Near_Jump)
  FFF0BB40  A8C5              mov.l   8[r4], r5
  FFF0BB42  6105              cmp     #0, r5
  FFF0BB44  2016              beq.b   loc_FFF0BB5A  ; XREF OUT: 0xFFF0BB5A:loc_FFF0BB5A
  FFF0BB46  5C45              movu.w  [r4], r5
  FFF0BB48  5B66              movu.b  r6, r6
  FFF0BB4A  6D75              shll    #17h, r5
  FFF0BB4C  69E5              shlr    #1Eh, r5
  FFF0BB4E  4756              cmp     r5, r6
  FFF0BB50  1A                bne.s   loc_FFF0BB5A  ; XREF OUT: 0xFFF0BB5A:loc_FFF0BB5A
  FFF0BB51  EF71              mov.l   r7, r1
  FFF0BB53  EFF2              mov.l   r15, r2
  FFF0BB55  391502            bsr.w   sub_FFF0BD6A  ; XREF OUT: 0xFFF0BD6A:sub_FFF0BD6A
  FFF0BB58  2E29              bra.b   loc_FFF0BB81  ; XREF OUT: 0xFFF0BB81:loc_FFF0BB81
loc_FFF0BB5A:
  ; XREF IN: 0xFFF0BB44(Code_Near_Jump), 0xFFF0BB50(Code_Near_Jump)
  FFF0BB5A  A84D              mov.l   4[r4], r5
  FFF0BB5C  6105              cmp     #0, r5
  FFF0BB5E  2020              beq.b   loc_FFF0BB7E  ; XREF OUT: 0xFFF0BB7E:loc_FFF0BB7E
  FFF0BB60  B04D              movu.b  1[r4], r5
  FFF0BB62  5B66              movu.b  r6, r6
  FFF0BB64  6D95              shll    #19h, r5
  FFF0BB66  69B5              shlr    #1Bh, r5
  FFF0BB68  4756              cmp     r5, r6
  FFF0BB6A  2314              bltu.b  loc_FFF0BB7E  ; XREF OUT: 0xFFF0BB7E:loc_FFF0BB7E
  FFF0BB6C  EC45              mov.l   [r4], r5
  FFF0BB6E  6CE5              shll    #0Eh, r5
  FFF0BB70  6995              shlr    #19h, r5
  FFF0BB72  4756              cmp     r5, r6
  FFF0BB74  240A              bgtu.b  loc_FFF0BB7E  ; XREF OUT: 0xFFF0BB7E:loc_FFF0BB7E
  FFF0BB76  EF71              mov.l   r7, r1
  FFF0BB78  EF62              mov.l   r6, r2
  FFF0BB7A  397D00            bsr.w   sub_FFF0BBF7  ; XREF OUT: 0xFFF0BBF7:sub_FFF0BBF7
  FFF0BB7D  0C                bra.s   loc_FFF0BB81  ; XREF OUT: 0xFFF0BB81:loc_FFF0BB81
loc_FFF0BB7E:
  ; XREF IN: 0xFFF0BABF(Code_Near_Jump), 0xFFF0BAD2(Code_Near_Jump), 0xFFF0BB0A(Code_Near_Jump), 0xFFF0BB28(Code_Near_Jump), 0xFFF0BB2F(Code_Near_Jump), 0xFFF0BB3E(Code_Near_Jump), 0xFFF0BB5E(Code_Near_Jump), 0xFFF0BB6A(Code_Near_Jump), ... (+1)
  FFF0BB7E  397D02            bsr.w   sub_FFF0BDFB  ; XREF OUT: 0xFFF0BDFB:sub_FFF0BDFB
loc_FFF0BB81:
  ; XREF IN: 0xFFF0BAB7(Code_Near_Jump), 0xFFF0BB58(Code_Near_Jump), 0xFFF0BB7D(Code_Near_Jump)
  FFF0BB81  FB423F8A0000      mov.l   #byte_8A3F, r4  ; XREF OUT: 0x00008A3F:byte_8A3F
  FFF0BB87  F84400            mov.b   #0, [r4]
  FFF0BB8A  3F6702            rtsd    #8, r6-r7
