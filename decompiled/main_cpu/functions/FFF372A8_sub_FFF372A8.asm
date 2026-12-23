; ============================================================================
; Function: sub_FFF372A8
; Address:  0xFFF372A8 - 0xFFF37373 (size=203 bytes, chunks=1)
; Callers (4):
;   <- 0xFFF1F8DD (sub_FFF239AC) [Code_Near_Call]
;   <- 0xFFF373A6 (sub_FFF3739C) [Code_Near_Jump]
;   <- 0xFFF39C08 (sub_FFF39BFF) [Code_Near_Call]
;   <- 0xFFF39D01 (sub_FFF39CF7) [Code_Near_Call]
; Callees (7):
;   -> 0xFFF6891B (sub_FFF6891B) [Code_Near_Call]
;   -> 0xFFF36F2F (sub_FFF36F2F) [Code_Near_Call]
;   -> 0xFFF37248 (sub_FFF37248) [Code_Near_Call]
;   -> 0xFFF1104E (sub_FFF1104E) [Code_Near_Call]
;   -> 0xFFF36FF1 (sub_FFF36FF1) [Code_Near_Call]
;   -> 0xFFF28759 (sub_FFF28759) [Code_Near_Call]
;   -> 0xFFF36EEE (sub_FFF36EEE) [Code_Near_Call]
; ============================================================================

sub_FFF372A8:
  ; XREF IN: 0xFFF1F8DD(Code_Near_Call), 0xFFF373A6(Code_Near_Jump), 0xFFF39C08(Code_Near_Call), 0xFFF39D01(Code_Near_Call)
  FFF372A8  6E6A              pushm   r6-r10
  FFF372AA  EF17              mov.l   r1, r7
  FFF372AC  EF26              mov.l   r2, r6
  FFF372AE  056D1603          bsr.a   sub_FFF6891B  ; XREF OUT: 0xFFF6891B:sub_FFF6891B
  FFF372B2  FBA2AC070000      mov.l   #byte_7AC, r10  ; XREF OUT: 0x000007AC:byte_7AC
  FFF372B8  5B75              movu.b  r7, r5
  FFF372BA  C3A7              mov.b   r7, [r10]
  FFF372BC  D7A64B            mov.w   r6, 96h[r10]
  FFF372BF  FB9204FEF7FF      mov.l   #unk_FFF7FE04, r9  ; XREF OUT: 0xFFF7FE04:unk_FFF7FE04
  FFF372C5  751530            mul     #30h, r5 ; '0'
  FFF372C8  FB12B0070000      mov.l   #byte_7B0, r1  ; XREF OUT: 0x000007B0:byte_7B0
  FFF372CE  6643              mov.l   #4, r3
  FFF372D0  7542FF            mov.l   #-1, r2
  FFF372D3  6608              mov.l   #0, r8
  FFF372D5  FF2695            add     r9, r5, r6
  FFF372D8  7F88              sstr.b
  FFF372DA  EF85              mov.l   r8, r5
  FFF372DC  AA6C              mov.l   24h[r6], r4
  FFF372DE  F1AF8C            bclr    #7, 8Ch[r10].b
  FFF372E1  AA63              mov.l   20h[r6], r3
  FFF372E3  6104              cmp     #0, r4
  FFF372E5  13                beq.s   loc_FFF372E8  ; XREF OUT: 0xFFF372E8:loc_FFF372E8
  FFF372E6  5845              movu.b  [r4], r5
loc_FFF372E8:
  ; XREF IN: 0xFFF372E5(Code_Near_Jump)
  FFF372E8  6103              cmp     #0, r3
  FFF372EA  2022              beq.b   loc_FFF3730C  ; XREF OUT: 0xFFF3730C:loc_FFF3730C
  FFF372EC  C335              mov.b   r5, [r3]
  FFF372EE  A86D              mov.l   4[r6], r5
  FFF372F0  6105              cmp     #0, r5
  FFF372F2  17                beq.s   loc_FFF372F9  ; XREF OUT: 0xFFF372F9:loc_FFF372F9
  FFF372F3  7F15              jsr     r5
  FFF372F5  AA65              mov.l   20h[r6], r5
  FFF372F7  C351              mov.b   r1, [r5]
loc_FFF372F9:
  ; XREF IN: 0xFFF372F2(Code_Near_Jump)
  FFF372F9  AA64              mov.l   20h[r6], r4
  FFF372FB  B06D              movu.b  1[r6], r5
  FFF372FD  FC1445            min     [r4], r5
  FFF37300  C345              mov.b   r5, [r4]
  FFF37302  AA65              mov.l   20h[r6], r5
  FFF37304  5851              movu.b  [r5], r1
  FFF37306  3929FC            bsr.w   sub_FFF36F2F  ; XREF OUT: 0xFFF36F2F:sub_FFF36F2F
  FFF37309  C7A102            mov.b   r1, 2[r10]
loc_FFF3730C:
  ; XREF IN: 0xFFF372EA(Code_Near_Jump)
  FFF3730C  58A1              movu.b  [r10], r1
  FFF3730E  393AFF            bsr.w   sub_FFF37248  ; XREF OUT: 0xFFF37248:sub_FFF37248
  FFF37311  6101              cmp     #0, r1
  FFF37313  2032              beq.b   loc_FFF37345  ; XREF OUT: 0xFFF37345:loc_FFF37345
  FFF37315  05399DFD          bsr.a   sub_FFF1104E  ; XREF OUT: 0xFFF1104E:sub_FFF1104E
  FFF37319  AA64              mov.l   20h[r6], r4
  FFF3731B  6104              cmp     #0, r4
  FFF3731D  201D              beq.b   loc_FFF3733A  ; XREF OUT: 0xFFF3733A:loc_FFF3733A
  FFF3731F  A96D              mov.l   14h[r6], r5
  FFF37321  5841              movu.b  [r4], r1
  FFF37323  7F15              jsr     r5
  FFF37325  6101              cmp     #0, r1
  FFF37327  2013              beq.b   loc_FFF3733A  ; XREF OUT: 0xFFF3733A:loc_FFF3733A
  FFF37329  6612              mov.l   #1, r2
  FFF3732B  EF21              mov.l   r2, r1
  FFF3732D  39C4FC            bsr.w   sub_FFF36FF1  ; XREF OUT: 0xFFF36FF1:sub_FFF36FF1
  FFF37330  AA65              mov.l   20h[r6], r5
  FFF37332  5851              movu.b  [r5], r1
  FFF37334  39FBFB            bsr.w   sub_FFF36F2F  ; XREF OUT: 0xFFF36F2F:sub_FFF36F2F
  FFF37337  C7A102            mov.b   r1, 2[r10]
loc_FFF3733A:
  ; XREF IN: 0xFFF3731D(Code_Near_Jump), 0xFFF37327(Code_Near_Jump)
  FFF3733A  A965              mov.l   10h[r6], r5
  FFF3733C  7F15              jsr     r5
  FFF3733E  6621              mov.l   #2, r1
  FFF37340  051914FF          bsr.a   sub_FFF28759  ; XREF OUT: 0xFFF28759:sub_FFF28759
  FFF37344  09                bra.s   loc_FFF3734D  ; XREF OUT: 0xFFF3734D:loc_FFF3734D
loc_FFF37345:
  ; XREF IN: 0xFFF37313(Code_Near_Jump)
  FFF37345  F8A400            mov.b   #0, [r10]
  FFF37348  39A6FB            bsr.w   sub_FFF36EEE  ; XREF OUT: 0xFFF36EEE:sub_FFF36EEE
  FFF3734B  6618              mov.l   #1, r8
loc_FFF3734D:
  ; XREF IN: 0xFFF37344(Code_Near_Jump)
  FFF3734D  58A3              movu.b  [r10], r3
  FFF3734F  755310            cmp     #10h, r3
  FFF37352  2A14              bgt.b   loc_FFF37366  ; XREF OUT: 0xFFF37366:loc_FFF37366
  FFF37354  EF34              mov.l   r3, r4
  FFF37356  751430            mul     #30h, r4 ; '0'
  FFF37359  71952A            add     #2Ah, r9, r5 ; '*'
  FFF3735C  4B45              add     r4, r5
  FFF3735E  FB4244080000      mov.l   #byte_844, r4  ; XREF OUT: 0x00000844:byte_844
  FFF37364  D054              mov.w   [r5], [r4]
loc_FFF37366:
  ; XREF IN: 0xFFF37352(Code_Near_Jump)
  FFF37366  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF3736C  F054              bset    #4, [r5].b
  FFF3736E  EF81              mov.l   r8, r1
  FFF37370  3F6A05            rtsd    #14h, r6-r10
