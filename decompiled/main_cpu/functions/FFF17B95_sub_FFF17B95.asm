; ============================================================================
; Function: sub_FFF17B95
; Address:  0xFFF17B95 - 0xFFF17C27 (size=146 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF17DDC (sub_FFF17D8D) [Code_Near_Call]
;   <- 0xFFF234AD (sub_FFF23499) [Code_Near_Call]
;   <- 0xFFF2350F (sub_FFF234F5) [Code_Near_Call]
; Callees (4):
;   -> 0xFFF17C50 (sub_FFF17C50) [Code_Near_Call]
;   -> 0xFFF17D5D (sub_FFF17D5D) [Code_Near_Call]
;   -> 0xFFF17B29 (sub_FFF17B29) [Code_Near_Call]
;   -> 0xFFF17B50 (sub_FFF17B50) [Code_Near_Call]
; ============================================================================

sub_FFF17B95:
  ; XREF IN: 0xFFF17DDC(Code_Near_Call), 0xFFF234AD(Code_Near_Call), 0xFFF2350F(Code_Near_Call)
  FFF17B95  6E67              pushm   r6-r7
  FFF17B97  6040              sub     #4, sp
  FFF17B99  FB42CFC00000      mov.l   #byte_C0CF, r4  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF17B9F  B94D              movu.w  0Ah[r4], r5
  FFF17BA1  5B17              movu.b  r1, r7
  FFF17BA3  6606              mov.l   #0, r6
  FFF17BA5  7555CC            cmp     #-34h, r5
  FFF17BA8  200C              beq.b   loc_FFF17BB4  ; XREF OUT: 0xFFF17BB4:loc_FFF17BB4
  FFF17BAA  EF71              mov.l   r7, r1
  FFF17BAC  39A400            bsr.w   sub_FFF17C50  ; XREF OUT: 0xFFF17C50:sub_FFF17C50
  FFF17BAF  6101              cmp     #0, r1
  FFF17BB1  13                beq.s   loc_FFF17BB4  ; XREF OUT: 0xFFF17BB4:loc_FFF17BB4
  FFF17BB2  6616              mov.l   #1, r6
loc_FFF17BB4:
  ; XREF IN: 0xFFF17BA8(Code_Near_Jump), 0xFFF17BB1(Code_Near_Jump)
  FFF17BB4  6106              cmp     #0, r6
  FFF17BB6  206C              beq.b   loc_FFF17C22  ; XREF OUT: 0xFFF17C22:loc_FFF17C22
  FFF17BB8  6107              cmp     #0, r7
  FFF17BBA  2168              bne.b   loc_FFF17C22  ; XREF OUT: 0xFFF17C22:loc_FFF17C22
  FFF17BBC  39A101            bsr.w   sub_FFF17D5D  ; XREF OUT: 0xFFF17D5D:sub_FFF17D5D
  FFF17BBF  FB4254060000      mov.l   #byte_654, r4  ; XREF OUT: 0x00000654:byte_654
  FFF17BC5  F842B6A80000      mov.l   #byte_A8B6, [r4]  ; XREF OUT: 0x0000A8B6:byte_A8B6
  FFF17BCB  FB425CA80000      mov.l   #byte_A85C, r4  ; XREF OUT: 0x0000A85C:byte_A85C
  FFF17BD1  FB32F9C30000      mov.l   #byte_C3F9, r3  ; XREF OUT: 0x0000C3F9:byte_C3F9
  FFF17BD7  F84400            mov.b   #0, [r4]
  FFF17BDA  713401            add     #1, r3, r4
  FFF17BDD  5C45              movu.w  [r4], r5
  FFF17BDF  FB42D62C0000      mov.l   #byte_2CD6, r4  ; XREF OUT: 0x00002CD6:byte_2CD6
  FFF17BE5  D345              mov.w   r5, [r4]
  FFF17BE7  FB4259A80000      mov.l   #byte_A859, r4  ; XREF OUT: 0x0000A859:byte_A859
  FFF17BED  5845              movu.b  [r4], r5
  FFF17BEF  6105              cmp     #0, r5
  FFF17BF1  2010              beq.b   loc_FFF17C01  ; XREF OUT: 0xFFF17C01:loc_FFF17C01
  FFF17BF3  FB525BA80000      mov.l   #byte_A85B, r5  ; XREF OUT: 0x0000A85B:byte_A85B
  FFF17BF9  5854              movu.b  [r5], r4
  FFF17BFB  4434              cmp     [r3], r4
  FFF17BFD  1C                bne.s   loc_FFF17C01  ; XREF OUT: 0xFFF17C01:loc_FFF17C01
  FFF17BFE  392BFF            bsr.w   sub_FFF17B29  ; XREF OUT: 0xFFF17B29:sub_FFF17B29
loc_FFF17C01:
  ; XREF IN: 0xFFF17BF1(Code_Near_Jump), 0xFFF17BFD(Code_Near_Jump)
  FFF17C01  FB425EA80000      mov.l   #byte_A85E, r4  ; XREF OUT: 0x0000A85E:byte_A85E
  FFF17C07  C040              mov.b   [r4], 4+var_4[sp]
  FFF17C09  5805              movu.b  4+var_4[sp], r5
  FFF17C0B  7625E100          and     #0E1h, r5
  FFF17C0F  7635C000          or      #0C0h, r5
  FFF17C13  C305              mov.b   r5, 4+var_4[sp]
  FFF17C15  C004              mov.b   4+var_4[sp], [r4]
  FFF17C17  3939FF            bsr.w   sub_FFF17B50  ; XREF OUT: 0xFFF17B50:sub_FFF17B50
  FFF17C1A  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF17C20  F054              bset    #4, [r5].b
loc_FFF17C22:
  ; XREF IN: 0xFFF17BB6(Code_Near_Jump), 0xFFF17BBA(Code_Near_Jump)
  FFF17C22  EF61              mov.l   r6, r1
  FFF17C24  3F6703            rtsd    #0Ch, r6-r7
