; ============================================================================
; Function: sub_FFF66E0D
; Address:  0xFFF66E0D - 0xFFF66E20 (size=151 bytes, chunks=2)
; Callers (1):
;   <- 0xFFF66E71 (sub_FFF66E20) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF13E82 (sub_FFF13E82) [Code_Near_Call]
;   -> 0xFFF667B6 (sub_FFF667B6) [Code_Near_Call]
; ============================================================================

; --- Chunk 0xFFF66E0D..0xFFF66E20 ---
sub_FFF66E0D:
  ; XREF IN: 0xFFF66E71(Code_Near_Call)
  FFF66E0D  FB42CFC00000      mov.l   #byte_C0CF, r4  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF66E13  B94D              movu.w  0Ah[r4], r5
  FFF66E15  6621              mov.l   #2, r1
  FFF66E17  75553C            cmp     #3Ch, r5 ; '<'
  FFF66E1A  1B                bne.s   loc_FFF66E1D  ; XREF OUT: 0xFFF66E1D:loc_FFF66E1D
  FFF66E1B  6611              mov.l   #1, r1
loc_FFF66E1D:
  ; XREF IN: 0xFFF66E1A(Code_Near_Jump)
  FFF66E1D  386CFF            bra.w   loc_FFF66D89  ; XREF OUT: 0xFFF66D89:loc_FFF66D89
; --- Chunk 0xFFF66D89..0xFFF66E0D ---
loc_FFF66D89:
  ; XREF IN: 0xFFF66E1D(Code_Near_Jump)
  FFF66D89  6E67              pushm   r6-r7
  FFF66D8B  FB32401C0100      mov.l   #byte_11C40, r3  ; XREF OUT: 0x00011C40:byte_11C40
  FFF66D91  5835              movu.b  [r3], r5
  FFF66D93  FBF21B1C0100      mov.l   #byte_11C1B, r15  ; XREF OUT: 0x00011C1B:byte_11C1B
  FFF66D99  EF17              mov.l   r1, r7
  FFF66D9B  58F6              movu.b  [r15], r6
  FFF66D9D  6105              cmp     #0, r5
  FFF66D9F  212F              bne.b   loc_FFF66DCE  ; XREF OUT: 0xFFF66DCE:loc_FFF66DCE
  FFF66DA1  6605              mov.l   #0, r5
  FFF66DA3  FB42801E0000      mov.l   #byte_1E80, r4  ; XREF OUT: 0x00001E80:byte_1E80
  FFF66DA9  A04D              mov.l   r5, 4[r4]
  FFF66DAB  A0C5              mov.l   r5, 8[r4]
  FFF66DAD  F94906FFFF        mov.w   #-1, 0Ch[r4]
  FFF66DB2  05D0D0FA          bsr.a   sub_FFF13E82  ; XREF OUT: 0xFFF13E82:sub_FFF13E82
  FFF66DB6  FB42D01A0100      mov.l   #byte_11AD0, r4  ; XREF OUT: 0x00011AD0:byte_11AD0
  FFF66DBC  B04D              movu.b  1[r4], r5
  FFF66DBE  FB32401C0100      mov.l   #byte_11C40, r3  ; XREF OUT: 0x00011C40:byte_11C40
  FFF66DC4  6215              add     #1, r5
  FFF66DC6  804D              mov.b   r5, 1[r4]
  FFF66DC8  5835              movu.b  [r3], r5
  FFF66DCA  6215              add     #1, r5
  FFF66DCC  C335              mov.b   r5, [r3]
loc_FFF66DCE:
  ; XREF IN: 0xFFF66D9F(Code_Near_Jump)
  FFF66DCE  FB321D1C0100      mov.l   #byte_11C1D, r3  ; XREF OUT: 0x00011C1D:byte_11C1D
  FFF66DD4  5835              movu.b  [r3], r5
  FFF66DD6  6105              cmp     #0, r5
  FFF66DD8  1F                bne.s   loc_FFF66DDF  ; XREF OUT: 0xFFF66DDF:loc_FFF66DDF
  FFF66DD9  6106              cmp     #0, r6
  FFF66DDB  2017              beq.b   loc_FFF66DF2  ; XREF OUT: 0xFFF66DF2:loc_FFF66DF2
  FFF66DDD  2E22              bra.b   loc_FFF66DFF  ; XREF OUT: 0xFFF66DFF:loc_FFF66DFF
loc_FFF66DDF:
  ; XREF IN: 0xFFF66DD8(Code_Near_Jump)
  FFF66DDF  6106              cmp     #0, r6
  FFF66DE1  200E              beq.b   loc_FFF66DEF  ; XREF OUT: 0xFFF66DEF:loc_FFF66DEF
  FFF66DE3  FB42D01A0100      mov.l   #byte_11AD0, r4  ; XREF OUT: 0x00011AD0:byte_11AD0
  FFF66DE9  B04D              movu.b  1[r4], r5
  FFF66DEB  6215              add     #1, r5
  FFF66DED  804D              mov.b   r5, 1[r4]
loc_FFF66DEF:
  ; XREF IN: 0xFFF66DE1(Code_Near_Jump)
  FFF66DEF  F83400            mov.b   #0, [r3]
loc_FFF66DF2:
  ; XREF IN: 0xFFF66DDB(Code_Near_Jump)
  FFF66DF2  FB42D01A0100      mov.l   #byte_11AD0, r4  ; XREF OUT: 0x00011AD0:byte_11AD0
  FFF66DF8  B049              movu.b  1[r4], r1
  FFF66DFA  5B72              movu.b  r7, r2
  FFF66DFC  39BAF9            bsr.w   sub_FFF667B6  ; XREF OUT: 0xFFF667B6:sub_FFF667B6
loc_FFF66DFF:
  ; XREF IN: 0xFFF66DDD(Code_Near_Jump)
  FFF66DFF  FBF21B1C0100      mov.l   #byte_11C1B, r15  ; XREF OUT: 0x00011C1B:byte_11C1B
  FFF66E05  F8F401            mov.b   #1, [r15]
  FFF66E08  6621              mov.l   #2, r1
  FFF66E0A  3F6702            rtsd    #8, r6-r7
