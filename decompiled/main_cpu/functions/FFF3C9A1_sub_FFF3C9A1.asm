; ============================================================================
; Function: sub_FFF3C9A1
; Address:  0xFFF3C9A1 - 0xFFF3CA04 (size=99 bytes, chunks=1)
; Callees (5):
;   -> 0xFFF57C7C (sub_FFF57C7C) [Code_Near_Call]
;   -> 0xFFF4D381 (sub_FFF4D381) [Code_Near_Call]
;   -> 0xFFF4D3BE (sub_FFF4D3BE) [Code_Near_Call]
;   -> 0xFFF4D399 (sub_FFF4D399) [Code_Near_Call]
;   -> 0xFFF53046 (sub_FFF53046) [Code_Near_Call]
; ============================================================================

sub_FFF3C9A1:
  ; XREF IN: 0xFFF86DC4(Data_Offset)
  FFF3C9A1  6E6A              pushm   r6-r10
  FFF3C9A3  EF17              mov.l   r1, r7
  FFF3C9A5  6621              mov.l   #2, r1
  FFF3C9A7  05D5B201          bsr.a   sub_FFF57C7C  ; XREF OUT: 0xFFF57C7C:sub_FFF57C7C
  FFF3C9AB  661A              mov.l   #1, r10
  FFF3C9AD  6101              cmp     #0, r1
  FFF3C9AF  214D              bne.b   loc_FFF3C9FC  ; XREF OUT: 0xFFF3C9FC:loc_FFF3C9FC
  FFF3C9B1  6631              mov.l   #3, r1
  FFF3C9B3  05C9B201          bsr.a   sub_FFF57C7C  ; XREF OUT: 0xFFF57C7C:sub_FFF57C7C
  FFF3C9B7  6101              cmp     #0, r1
  FFF3C9B9  2143              bne.b   loc_FFF3C9FC  ; XREF OUT: 0xFFF3C9FC:loc_FFF3C9FC
  FFF3C9BB  05C60901          bsr.a   sub_FFF4D381  ; XREF OUT: 0xFFF4D381:sub_FFF4D381
  FFF3C9BF  6101              cmp     #0, r1
  FFF3C9C1  213B              bne.b   loc_FFF3C9FC  ; XREF OUT: 0xFFF3C9FC:loc_FFF3C9FC
  FFF3C9C3  05FB0901          bsr.a   sub_FFF4D3BE  ; XREF OUT: 0xFFF4D3BE:sub_FFF4D3BE
  FFF3C9C7  EF19              mov.l   r1, r9
  FFF3C9C9  EF18              mov.l   r1, r8
  FFF3C9CB  6101              cmp     #0, r1
  FFF3C9CD  202B              beq.b   loc_FFF3C9F8  ; XREF OUT: 0xFFF3C9F8:loc_FFF3C9F8
  FFF3C9CF  6606              mov.l   #0, r6
  FFF3C9D1  2E0D              bra.b   loc_FFF3C9DE  ; XREF OUT: 0xFFF3C9DE:loc_FFF3C9DE
loc_FFF3C9D3:
  ; XREF IN: 0xFFF3C9E2(Code_Near_Jump)
  FFF3C9D3  EF61              mov.l   r6, r1
  FFF3C9D5  05C40901          bsr.a   sub_FFF4D399  ; XREF OUT: 0xFFF4D399:sub_FFF4D399
  FFF3C9D9  6101              cmp     #0, r1
  FFF3C9DB  19                bne.s   loc_FFF3C9E4  ; XREF OUT: 0xFFF3C9E4:loc_FFF3C9E4
  FFF3C9DC  6216              add     #1, r6
loc_FFF3C9DE:
  ; XREF IN: 0xFFF3C9D1(Code_Near_Jump)
  FFF3C9DE  5B66              movu.b  r6, r6
  FFF3C9E0  4786              cmp     r8, r6
  FFF3C9E2  29F1              blt.b   loc_FFF3C9D3  ; XREF OUT: 0xFFF3C9D3:loc_FFF3C9D3
loc_FFF3C9E4:
  ; XREF IN: 0xFFF3C9DB(Code_Near_Jump)
  FFF3C9E4  4786              cmp     r8, r6
  FFF3C9E6  2812              bge.b   loc_FFF3C9F8  ; XREF OUT: 0xFFF3C9F8:loc_FFF3C9F8
  FFF3C9E8  6603              mov.l   #0, r3
  FFF3C9EA  EF92              mov.l   r9, r2
  FFF3C9EC  EF61              mov.l   r6, r1
  FFF3C9EE  05586601          bsr.a   sub_FFF53046  ; XREF OUT: 0xFFF53046:sub_FFF53046
  FFF3C9F2  F87401            mov.b   #1, [r7]
  FFF3C9F5  660A              mov.l   #0, r10
  FFF3C9F7  08                bra.s   loc_FFF3C9FF  ; XREF OUT: 0xFFF3C9FF:loc_FFF3C9FF
loc_FFF3C9F8:
  ; XREF IN: 0xFFF3C9CD(Code_Near_Jump), 0xFFF3C9E6(Code_Near_Jump)
  FFF3C9F8  F87402            mov.b   #2, [r7]
  FFF3C9FB  0C                bra.s   loc_FFF3C9FF  ; XREF OUT: 0xFFF3C9FF:loc_FFF3C9FF
loc_FFF3C9FC:
  ; XREF IN: 0xFFF3C9AF(Code_Near_Jump), 0xFFF3C9B9(Code_Near_Jump), 0xFFF3C9C1(Code_Near_Jump)
  FFF3C9FC  F87400            mov.b   #0, [r7]
loc_FFF3C9FF:
  ; XREF IN: 0xFFF3C9F7(Code_Near_Jump), 0xFFF3C9FB(Code_Near_Jump)
  FFF3C9FF  EFA1              mov.l   r10, r1
  FFF3CA01  3F6A05            rtsd    #14h, r6-r10
