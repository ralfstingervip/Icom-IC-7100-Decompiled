; ============================================================================
; Function: sub_FFF71A8D
; Address:  0xFFF71A8D - 0xFFF71ADE (size=81 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF79B0D (sub_FFF79AF7) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF70FAF (sub_FFF70FAF) [Code_Near_Call]
;   -> 0xFFF70245 (sub_FFF70245) [Code_Near_Call]
; ============================================================================

sub_FFF71A8D:
  ; XREF IN: 0xFFF79B0D(Code_Near_Call)
  FFF71A8D  6E67              pushm   r6-r7
  FFF71A8F  5B16              movu.b  r1, r6
  FFF71A91  FB328ED3F9FF      mov.l   #unk_FFF9D38E, r3  ; XREF OUT: 0xFFF9D38E:unk_FFF9D38E
  FFF71A97  EF27              mov.l   r2, r7
  FFF71A99  4436              cmp     [r3], r6
  FFF71A9B  2833              bge.b   loc_FFF71ACE  ; XREF OUT: 0xFFF71ACE:loc_FFF71ACE
  FFF71A9D  6107              cmp     #0, r7
  FFF71A9F  202F              beq.b   loc_FFF71ACE  ; XREF OUT: 0xFFF71ACE:loc_FFF71ACE
  FFF71AA1  FB42B12B0100      mov.l   #byte_12BB1, r4  ; XREF OUT: 0x00012BB1:byte_12BB1
  FFF71AA7  FEC645            movu.b  [r6, r4], r5
  FFF71AAA  EF61              mov.l   r6, r1
  FFF71AAC  C375              mov.b   r5, [r7]
  FFF71AAE  0501F5FF          bsr.a   sub_FFF70FAF  ; XREF OUT: 0xFFF70FAF:sub_FFF70FAF
  FFF71AB2  EF65              mov.l   r6, r5
  FFF71AB4  FB42C02B0000      mov.l   #byte_2BC0, r4  ; XREF OUT: 0x00002BC0:byte_2BC0
  FFF71ABA  751514            mul     #14h, r5
  FFF71ABD  8079              mov.b   r1, 1[r7]
  FFF71ABF  4B54              add     r5, r4
  FFF71AC1  E5470201          mov.l   8[r4], 4[r7]
  FFF71AC5  E5470302          mov.l   0Ch[r4], 8[r7]
  FFF71AC9  6601              mov.l   #0, r1
  FFF71ACB  3F6702            rtsd    #8, r6-r7
loc_FFF71ACE:
  ; XREF IN: 0xFFF71A9B(Code_Near_Jump), 0xFFF71A9F(Code_Near_Jump)
  FFF71ACE  FB12005C22C0      mov.l   #-3FDDA400h, r1
  FFF71AD4  0571E7FF          bsr.a   sub_FFF70245  ; XREF OUT: 0xFFF70245:sub_FFF70245
  FFF71AD8  FB16FF            mov.l   #-1, r1
  FFF71ADB  3F6702            rtsd    #8, r6-r7
