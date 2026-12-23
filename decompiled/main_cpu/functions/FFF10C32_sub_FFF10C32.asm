; ============================================================================
; Function: sub_FFF10C32
; Address:  0xFFF10C32 - 0xFFF10CEB (size=185 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF10AF2 (sub_FFF107BA) [Code_Near_Call]
; Callees (5):
;   -> 0xFFF05B29 (sub_FFF05B29) [Code_Near_Call]
;   -> 0xFFF1A63C (sub_FFF1A63C) [Code_Near_Call]
;   -> 0xFFF05BD0 (sub_FFF05BD0) [Code_Near_Call]
;   -> 0xFFF1A79B (sub_FFF1A79B) [Code_Near_Call]
;   -> 0xFFF24F9B (sub_FFF24F9B) [Code_Near_Call]
; ============================================================================

sub_FFF10C32:
  ; XREF IN: 0xFFF10AF2(Code_Near_Call)
  FFF10C32  6E67              pushm   r6-r7
  FFF10C34  FB52EAD50000      mov.l   #byte_D5EA, r5  ; XREF OUT: 0x0000D5EA:byte_D5EA
  FFF10C3A  EF16              mov.l   r1, r6
  FFF10C3C  F55707            btst    #7, 7[r5].b
  FFF10C3F  3BA900            bne.w   loc_FFF10CE8  ; XREF OUT: 0xFFF10CE8:loc_FFF10CE8
  FFF10C42  05E74EFF          bsr.a   sub_FFF05B29  ; XREF OUT: 0xFFF05B29:sub_FFF05B29
  FFF10C46  6101              cmp     #0, r1
  FFF10C48  3BA000            bne.w   loc_FFF10CE8  ; XREF OUT: 0xFFF10CE8:loc_FFF10CE8
  FFF10C4B  FB52A8D50000      mov.l   #byte_D5A8, r5  ; XREF OUT: 0x0000D5A8:byte_D5A8
  FFF10C51  F457              btst    #7, [r5].b
  FFF10C53  FCDB42            scgeu.l r4
  FFF10C56  7E04              not     r4
  FFF10C58  F456              btst    #6, [r5].b
  FFF10C5A  FCDB52            scgeu.l r5
  FFF10C5D  FC3354            tst     r5, r4
  FFF10C60  3B8800            bne.w   loc_FFF10CE8  ; XREF OUT: 0xFFF10CE8:loc_FFF10CE8
  FFF10C63  FB7262340000      mov.l   #byte_3462, r7  ; XREF OUT: 0x00003462:byte_3462
  FFF10C69  5875              movu.b  [r7], r5
  FFF10C6B  6115              cmp     #1, r5
  FFF10C6D  217B              bne.b   loc_FFF10CE8  ; XREF OUT: 0xFFF10CE8:loc_FFF10CE8
  FFF10C6F  FB52A9D50000      mov.l   #byte_D5A9, r5  ; XREF OUT: 0x0000D5A9:byte_D5A9
  FFF10C75  F456              btst    #6, [r5].b
  FFF10C77  2171              bne.b   loc_FFF10CE8  ; XREF OUT: 0xFFF10CE8:loc_FFF10CE8
  FFF10C79  5B61              movu.b  r6, r1
  FFF10C7B  05C19900          bsr.a   sub_FFF1A63C  ; XREF OUT: 0xFFF1A63C:sub_FFF1A63C
  FFF10C7F  FB52598D0000      mov.l   #byte_8D59, r5  ; XREF OUT: 0x00008D59:byte_8D59
  FFF10C85  5853              movu.b  [r5], r3
  FFF10C87  FB525D8D0000      mov.l   #byte_8D5D, r5  ; XREF OUT: 0x00008D5D:byte_8D5D
  FFF10C8D  EF16              mov.l   r1, r6
  FFF10C8F  CC1F              mov.b   [r1], r15
  FFF10C91  F457              btst    #7, [r5].b
  FFF10C93  2018              beq.b   loc_FFF10CAB  ; XREF OUT: 0xFFF10CAB:loc_FFF10CAB
  FFF10C95  B179              movu.b  5[r7], r1
  FFF10C97  89F2              mov.b   6[r7], r2
  FFF10C99  FF24F3            add     r15, r3, r4
  FFF10C9C  CF13              mov.b   r1, r3
  FFF10C9E  4323              sub     r2, r3
  FFF10CA0  CF44              mov.b   r4, r4
  FFF10CA2  4734              cmp     r3, r4
  FFF10CA4  2B1F              ble.b   loc_FFF10CC3  ; XREF OUT: 0xFFF10CC3:loc_FFF10CC3
  FFF10CA6  FF0421            sub     r2, r1, r4
  FFF10CA9  2E1A              bra.b   loc_FFF10CC3  ; XREF OUT: 0xFFF10CC3:loc_FFF10CC3
loc_FFF10CAB:
  ; XREF IN: 0xFFF10C93(Code_Near_Jump)
  FFF10CAB  B17A              movu.b  5[r7], r2
  FFF10CAD  FF043F            sub     r3, r15, r4
  FFF10CB0  CF25              mov.b   r2, r5
  FFF10CB2  89F3              mov.b   6[r7], r3
  FFF10CB4  7E15              neg     r5
  FFF10CB6  4335              sub     r3, r5
  FFF10CB8  CF44              mov.b   r4, r4
  FFF10CBA  4754              cmp     r5, r4
  FFF10CBC  2807              bge.b   loc_FFF10CC3  ; XREF OUT: 0xFFF10CC3:loc_FFF10CC3
  FFF10CBE  FC0724            neg     r2, r4
  FFF10CC1  4334              sub     r3, r4
loc_FFF10CC3:
  ; XREF IN: 0xFFF10CA4(Code_Near_Jump), 0xFFF10CA9(Code_Near_Jump), 0xFFF10CBC(Code_Near_Jump)
  FFF10CC3  CF44              mov.b   r4, r4
  FFF10CC5  47F4              cmp     r15, r4
  FFF10CC7  201B              beq.b   loc_FFF10CE2  ; XREF OUT: 0xFFF10CE2:loc_FFF10CE2
  FFF10CC9  C364              mov.b   r4, [r6]
  FFF10CCB  6104              cmp     #0, r4
  FFF10CCD  1F                bne.s   loc_FFF10CD4  ; XREF OUT: 0xFFF10CD4:loc_FFF10CD4
  FFF10CCE  6611              mov.l   #1, r1
  FFF10CD0  05004FFF          bsr.a   sub_FFF05BD0  ; XREF OUT: 0xFFF05BD0:sub_FFF05BD0
loc_FFF10CD4:
  ; XREF IN: 0xFFF10CCD(Code_Near_Jump)
  FFF10CD4  05C79A00          bsr.a   sub_FFF1A79B  ; XREF OUT: 0xFFF1A79B:sub_FFF1A79B
  FFF10CD8  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF10CDE  F056              bset    #6, [r5].b
  FFF10CE0  F054              bset    #4, [r5].b
loc_FFF10CE2:
  ; XREF IN: 0xFFF10CC7(Code_Near_Jump)
  FFF10CE2  6611              mov.l   #1, r1
  FFF10CE4  05B74201          bsr.a   sub_FFF24F9B  ; XREF OUT: 0xFFF24F9B:sub_FFF24F9B
loc_FFF10CE8:
  ; XREF IN: 0xFFF10C3F(Code_Near_Jump), 0xFFF10C48(Code_Near_Jump), 0xFFF10C60(Code_Near_Jump), 0xFFF10C6D(Code_Near_Jump), 0xFFF10C77(Code_Near_Jump)
  FFF10CE8  3F6702            rtsd    #8, r6-r7
