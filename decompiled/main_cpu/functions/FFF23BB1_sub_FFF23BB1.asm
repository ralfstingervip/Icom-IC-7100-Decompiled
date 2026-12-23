; ============================================================================
; Function: sub_FFF23BB1
; Address:  0xFFF23BB1 - 0xFFF23C03 (size=82 bytes, chunks=1)
; Callees (3):
;   -> 0xFFF2416A (sub_FFF2416A) [Code_Near_Call]
;   -> 0xFFF158B3 (sub_FFF158B3) [Code_Near_Call]
;   -> 0xFFF23B7A (sub_FFF23B7A) [Code_Near_Call]
; ============================================================================

sub_FFF23BB1:
  ; XREF IN: 0xFFF7F94C(Data_Offset)
  FFF23BB1  7EA6              push.l  r6
  FFF23BB3  FB42E8050000      mov.l   #byte_5E8, r4  ; XREF OUT: 0x000005E8:byte_5E8
  FFF23BB9  B44D              movu.b  11h[r4], r5
  FFF23BBB  6616              mov.l   #1, r6
  FFF23BBD  6105              cmp     #0, r5
  FFF23BBF  16                beq.s   loc_FFF23BC5  ; XREF OUT: 0xFFF23BC5:loc_FFF23BC5
  FFF23BC0  39AA05            bsr.w   sub_FFF2416A  ; XREF OUT: 0xFFF2416A:sub_FFF2416A
  FFF23BC3  2E3B              bra.b   loc_FFF23BFE  ; XREF OUT: 0xFFF23BFE:loc_FFF23BFE
loc_FFF23BC5:
  ; XREF IN: 0xFFF23BBF(Code_Near_Jump)
  FFF23BC5  5845              movu.b  [r4], r5
  FFF23BC7  6155              cmp     #5, r5
  FFF23BC9  2032              beq.b   loc_FFF23BFB  ; XREF OUT: 0xFFF23BFB:loc_FFF23BFB
  FFF23BCB  6125              cmp     #2, r5
  FFF23BCD  202E              beq.b   loc_FFF23BFB  ; XREF OUT: 0xFFF23BFB:loc_FFF23BFB
  FFF23BCF  6135              cmp     #3, r5
  FFF23BD1  202A              beq.b   loc_FFF23BFB  ; XREF OUT: 0xFFF23BFB:loc_FFF23BFB
  FFF23BD3  6145              cmp     #4, r5
  FFF23BD5  2026              beq.b   loc_FFF23BFB  ; XREF OUT: 0xFFF23BFB:loc_FFF23BFB
  FFF23BD7  FB4240050000      mov.l   #byte_540, r4  ; XREF OUT: 0x00000540:byte_540
  FFF23BDD  B0C5              movu.b  2[r4], r5
  FFF23BDF  6105              cmp     #0, r5
  FFF23BE1  19                bne.s   loc_FFF23BEA  ; XREF OUT: 0xFFF23BEA:loc_FFF23BEA
  FFF23BE2  05D11CFF          bsr.a   sub_FFF158B3  ; XREF OUT: 0xFFF158B3:sub_FFF158B3
  FFF23BE6  6101              cmp     #0, r1
  FFF23BE8  200D              beq.b   loc_FFF23BF5  ; XREF OUT: 0xFFF23BF5:loc_FFF23BF5
loc_FFF23BEA:
  ; XREF IN: 0xFFF23BE1(Code_Near_Jump)
  FFF23BEA  FB4240050000      mov.l   #byte_540, r4  ; XREF OUT: 0x00000540:byte_540
  FFF23BF0  B0C5              movu.b  2[r4], r5
  FFF23BF2  6115              cmp     #1, r5
  FFF23BF4  1B                bne.s   loc_FFF23BF7  ; XREF OUT: 0xFFF23BF7:loc_FFF23BF7
loc_FFF23BF5:
  ; XREF IN: 0xFFF23BE8(Code_Near_Jump)
  FFF23BF5  6646              mov.l   #4, r6
loc_FFF23BF7:
  ; XREF IN: 0xFFF23BF4(Code_Near_Jump)
  FFF23BF7  3983FF            bsr.w   sub_FFF23B7A  ; XREF OUT: 0xFFF23B7A:sub_FFF23B7A
  FFF23BFA  0C                bra.s   loc_FFF23BFE  ; XREF OUT: 0xFFF23BFE:loc_FFF23BFE
loc_FFF23BFB:
  ; XREF IN: 0xFFF23BC9(Code_Near_Jump), 0xFFF23BCD(Code_Near_Jump), 0xFFF23BD1(Code_Near_Jump), 0xFFF23BD5(Code_Near_Jump)
  FFF23BFB  F84400            mov.b   #0, [r4]
loc_FFF23BFE:
  ; XREF IN: 0xFFF23BC3(Code_Near_Jump), 0xFFF23BFA(Code_Near_Jump)
  FFF23BFE  EF61              mov.l   r6, r1
  FFF23C00  3F6601            rtsd    #4, r6-r6
