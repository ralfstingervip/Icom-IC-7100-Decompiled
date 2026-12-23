; ============================================================================
; Function: sub_FFF2D83C
; Address:  0xFFF2D83C - 0xFFF2D841 (size=97 bytes, chunks=2)
; Callers (1):
;   <- 0xFFF2D851 (sub_FFF2D84F) [Code_Near_Jump]
; Callees (2):
;   -> 0xFFF2DAAE (sub_FFF2DAAE) [Code_Near_Call]
;   -> 0xFFF1565A (sub_FFF1565A) [Code_Near_Call]
; ============================================================================

; --- Chunk 0xFFF2D83C..0xFFF2D841 ---
sub_FFF2D83C:
  ; XREF IN: 0xFFF85CF4(Data_Offset)
  FFF2D83C  6601              mov.l   #0, r1
  FFF2D83E  3853FF            bra.w   loc_FFF2D791  ; XREF OUT: 0xFFF2D791:loc_FFF2D791
; --- Chunk 0xFFF2D791..0xFFF2D7ED ---
loc_FFF2D791:
  ; XREF IN: 0xFFF2D83E(Code_Near_Jump), 0xFFF2D851(Code_Near_Jump)
  FFF2D791  6E67              pushm   r6-r7
  FFF2D793  6040              sub     #4, sp
  FFF2D795  FB5252B10000      mov.l   #byte_B152, r5  ; XREF OUT: 0x0000B152:byte_B152
  FFF2D79B  5855              movu.b  [r5], r5
  FFF2D79D  FB72585BF8FF      mov.l   #unk_FFF85B58, r7  ; XREF OUT: 0xFFF85B58:unk_FFF85B58
  FFF2D7A3  751524            mul     #24h, r5 ; '$'
  FFF2D7A6  4B57              add     r5, r7
  FFF2D7A8  5B16              movu.b  r1, r6
  FFF2D7AA  6040              sub     #4, sp
  FFF2D7AC  A8F3              mov.l   8[r7], r3
  FFF2D7AE  EC72              mov.l   [r7], r2
  FFF2D7B0  F80400            mov.b   #0, 10h+var_10[sp]
  FFF2D7B3  710404            add     #10h+var_C, sp, r4
  FFF2D7B6  EF61              mov.l   r6, r1
  FFF2D7B8  39F602            bsr.w   sub_FFF2DAAE  ; XREF OUT: 0xFFF2DAAE:sub_FFF2DAAE
  FFF2D7BB  6240              add     #4, sp
  FFF2D7BD  6675              mov.l   #7, r5
  FFF2D7BF  6106              cmp     #0, r6
  FFF2D7C1  1B                bne.s   loc_FFF2D7C4  ; XREF OUT: 0xFFF2D7C4:loc_FFF2D7C4
  FFF2D7C2  6665              mov.l   #6, r5
loc_FFF2D7C4:
  ; XREF IN: 0xFFF2D7C1(Code_Near_Jump)
  FFF2D7C4  6040              sub     #4, sp
  FFF2D7C6  C10004            mov.b   10h+var_C[sp], 10h+var_10[sp]
  FFF2D7C9  F57A07            push.l  1Ch[r7]
  FFF2D7CC  F57A06            push.l  18h[r7]
  FFF2D7CF  6040              sub     #4, sp
  FFF2D7D1  C5700D01          mov.b   0Dh[r7], 1Ch+var_1B[sp]
  FFF2D7D5  C305              mov.b   r5, 1Ch+var_1C[sp]
  FFF2D7D7  FB52B3C20000      mov.l   #byte_C2B3, r5  ; XREF OUT: 0x0000C2B3:byte_C2B3
  FFF2D7DD  A8F3              mov.l   8[r7], r3
  FFF2D7DF  B371              movu.b  0Ch[r7], r1
  FFF2D7E1  59529A            movu.b  9Ah[r5], r2
  FFF2D7E4  6604              mov.l   #0, r4
  FFF2D7E6  05747EFE          bsr.a   sub_FFF1565A  ; XREF OUT: 0xFFF1565A:sub_FFF1565A
  FFF2D7EA  3F6707            rtsd    #1Ch, r6-r7
