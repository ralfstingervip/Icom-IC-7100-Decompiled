; ============================================================================
; Function: sub_FFF31B98
; Address:  0xFFF31B98 - 0xFFF31C17 (size=127 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF2F606 (sub_FFF2F4CF) [Code_Near_Call]
; Callees (7):
;   -> 0xFFF2E6B7 (sub_FFF2E6B7) [Code_Near_Call]
;   -> 0xFFF321D3 (sub_FFF321D3) [Code_Near_Call]
;   -> 0xFFF322B1 (sub_FFF322B1) [Code_Near_Call]
;   -> 0xFFF32378 (sub_FFF32378) [Code_Near_Call]
;   -> 0xFFF324C6 (sub_FFF324C6) [Code_Near_Call]
;   -> 0xFFF2C42E (sub_FFF2C42E) [Code_Near_Call]
;   -> 0xFFF2501F (sub_FFF2501F) [Code_Near_Call]
; ============================================================================

sub_FFF31B98:
  ; XREF IN: 0xFFF2F606(Code_Near_Call)
  FFF31B98  6E68              pushm   r6-r8
  FFF31B9A  FB821E340000      mov.l   #byte_341E, r8  ; XREF OUT: 0x0000341E:byte_341E
  FFF31BA0  5C82              movu.w  [r8], r2
  FFF31BA2  FB7217B20000      mov.l   #byte_B217, r7  ; XREF OUT: 0x0000B217:byte_B217
  FFF31BA8  FB621C1DF8FF      mov.l   #unk_FFF81D1C, r6  ; XREF OUT: 0xFFF81D1C:unk_FFF81D1C
  FFF31BAE  FDC525            shll    #5, r2, r5
  FFF31BB1  EF71              mov.l   r7, r1
  FFF31BB3  4B56              add     r5, r6
  FFF31BB5  3902CB            bsr.w   sub_FFF2E6B7  ; XREF OUT: 0xFFF2E6B7:sub_FFF2E6B7
  FFF31BB8  B765              movu.b  1Ch[r6], r5
  FFF31BBA  61A5              cmp     #0Ah, r5
  FFF31BBC  2010              beq.b   loc_FFF31BCC  ; XREF OUT: 0xFFF31BCC:loc_FFF31BCC
  FFF31BBE  61B5              cmp     #0Bh, r5
  FFF31BC0  2015              beq.b   loc_FFF31BD5  ; XREF OUT: 0xFFF31BD5:loc_FFF31BD5
  FFF31BC2  61C5              cmp     #0Ch, r5
  FFF31BC4  201A              beq.b   loc_FFF31BDE  ; XREF OUT: 0xFFF31BDE:loc_FFF31BDE
  FFF31BC6  61D5              cmp     #0Dh, r5
  FFF31BC8  201E              beq.b   loc_FFF31BE6  ; XREF OUT: 0xFFF31BE6:loc_FFF31BE6
  FFF31BCA  2E23              bra.b   loc_FFF31BED  ; XREF OUT: 0xFFF31BED:loc_FFF31BED
loc_FFF31BCC:
  ; XREF IN: 0xFFF31BBC(Code_Near_Jump)
  FFF31BCC  EF71              mov.l   r7, r1
  FFF31BCE  EF62              mov.l   r6, r2
  FFF31BD0  390306            bsr.w   sub_FFF321D3  ; XREF OUT: 0xFFF321D3:sub_FFF321D3
  FFF31BD3  2E1A              bra.b   loc_FFF31BED  ; XREF OUT: 0xFFF31BED:loc_FFF31BED
loc_FFF31BD5:
  ; XREF IN: 0xFFF31BC0(Code_Near_Jump)
  FFF31BD5  EF71              mov.l   r7, r1
  FFF31BD7  EF62              mov.l   r6, r2
  FFF31BD9  39D806            bsr.w   sub_FFF322B1  ; XREF OUT: 0xFFF322B1:sub_FFF322B1
  FFF31BDC  2E11              bra.b   loc_FFF31BED  ; XREF OUT: 0xFFF31BED:loc_FFF31BED
loc_FFF31BDE:
  ; XREF IN: 0xFFF31BC4(Code_Near_Jump)
  FFF31BDE  EF71              mov.l   r7, r1
  FFF31BE0  EF62              mov.l   r6, r2
  FFF31BE2  399607            bsr.w   sub_FFF32378  ; XREF OUT: 0xFFF32378:sub_FFF32378
  FFF31BE5  08                bra.s   loc_FFF31BED  ; XREF OUT: 0xFFF31BED:loc_FFF31BED
loc_FFF31BE6:
  ; XREF IN: 0xFFF31BC8(Code_Near_Jump)
  FFF31BE6  5C82              movu.w  [r8], r2
  FFF31BE8  EF71              mov.l   r7, r1
  FFF31BEA  39DC08            bsr.w   sub_FFF324C6  ; XREF OUT: 0xFFF324C6:sub_FFF324C6
loc_FFF31BED:
  ; XREF IN: 0xFFF31BCA(Code_Near_Jump), 0xFFF31BD3(Code_Near_Jump), 0xFFF31BDC(Code_Near_Jump), 0xFFF31BE5(Code_Near_Jump)
  FFF31BED  5C81              movu.w  [r8], r1
  FFF31BEF  393FA8            bsr.w   sub_FFF2C42E  ; XREF OUT: 0xFFF2C42E:sub_FFF2C42E
  FFF31BF2  80F1              mov.b   r1, 2[r7]
  FFF31BF4  FB5220340000      mov.l   #byte_3420, r5  ; XREF OUT: 0x00003420:byte_3420
  FFF31BFA  5C54              movu.w  [r5], r4
  FFF31BFC  717210            add     #10h, r7, r2
  FFF31BFF  6214              add     #1, r4
  FFF31C01  83FC              mov.b   r4, 0Fh[r7]
  FFF31C03  6601              mov.l   #0, r1
  FFF31C05  051A34FF          bsr.a   sub_FFF2501F  ; XREF OUT: 0xFFF2501F:sub_FFF2501F
  FFF31C09  B475              movu.b  10h[r7], r5
  FFF31C0B  6155              cmp     #5, r5
  FFF31C0D  14                beq.s   loc_FFF31C11  ; XREF OUT: 0xFFF31C11:loc_FFF31C11
  FFF31C0E  6165              cmp     #6, r5
  FFF31C10  1C                bne.s   loc_FFF31C14  ; XREF OUT: 0xFFF31C14:loc_FFF31C14
loc_FFF31C11:
  ; XREF IN: 0xFFF31C0D(Code_Near_Jump)
  FFF31C11  3C7F00            mov.b   #0, 0Fh[r7]
loc_FFF31C14:
  ; XREF IN: 0xFFF31C10(Code_Near_Jump)
  FFF31C14  3F6803            rtsd    #0Ch, r6-r8
