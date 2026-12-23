; ============================================================================
; Function: sub_FFF253DE
; Address:  0xFFF253DE - 0xFFF25502 (size=292 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF26615 (sub_FFF2652E) [Code_Near_Call]
; Callees (5):
;   -> 0xFFF2AF57 (sub_FFF2AF57) [Code_Near_Call]
;   -> 0xFFF2AF85 (sub_FFF2AF85) [Code_Near_Call]
;   -> 0xFFF2B194 (sub_FFF2B194) [Code_Near_Call]
;   -> 0xFFF1A9C9 (sub_FFF1A9C9) [Code_Near_Call]
;   -> 0xFFF2507E (sub_FFF2507E) [Code_Near_Call]
; Strings referenced (1):
;   0xFFF9B69D: '1A1B2A2B3A3BC1C2C1C2CALL1CALL2CALL1CALL2'
; ============================================================================

sub_FFF253DE:
  ; XREF IN: 0xFFF26615(Code_Near_Call)
  FFF253DE  6E68              pushm   r6-r8
  FFF253E0  6040              sub     #4, sp
  FFF253E2  FB8209D40000      mov.l   #byte_D409, r8  ; XREF OUT: 0x0000D409:byte_D409
  FFF253E8  5881              movu.b  [r8], r1
  FFF253EA  056D5B00          bsr.a   sub_FFF2AF57  ; XREF OUT: 0xFFF2AF57:sub_FFF2AF57
  FFF253EE  6101              cmp     #0, r1
  FFF253F0  2016              beq.b   loc_FFF25406  ; XREF OUT: 0xFFF25406:loc_FFF25406
  FFF253F2  FB32F0B10000      mov.l   #byte_B1F0, r3  ; XREF OUT: 0x0000B1F0:byte_B1F0
  FFF253F8  59353A            movu.b  3Ah[r3], r5
  FFF253FB  7625F900          and     #0F9h, r5
  FFF253FF  7825              bset    #2, r5
  FFF25401  C7353A            mov.b   r5, 3Ah[r3]
  FFF25404  2E1E              bra.b   loc_FFF25422  ; XREF OUT: 0xFFF25422:loc_FFF25422
loc_FFF25406:
  ; XREF IN: 0xFFF253F0(Code_Near_Jump)
  FFF25406  5881              movu.b  [r8], r1
  FFF25408  057D5B00          bsr.a   sub_FFF2AF85  ; XREF OUT: 0xFFF2AF85:sub_FFF2AF85
  FFF2540C  6101              cmp     #0, r1
  FFF2540E  2014              beq.b   loc_FFF25422  ; XREF OUT: 0xFFF25422:loc_FFF25422
  FFF25410  FB32F0B10000      mov.l   #byte_B1F0, r3  ; XREF OUT: 0x0000B1F0:byte_B1F0
  FFF25416  59343A            movu.b  3Ah[r3], r4
  FFF25419  7624F900          and     #0F9h, r4
  FFF2541D  7814              bset    #1, r4
  FFF2541F  C7343A            mov.b   r4, 3Ah[r3]
loc_FFF25422:
  ; XREF IN: 0xFFF25404(Code_Near_Jump), 0xFFF2540E(Code_Near_Jump)
  FFF25422  FB42BED30000      mov.l   #byte_D3BE, r4  ; XREF OUT: 0x0000D3BE:byte_D3BE
  FFF25428  6642              mov.l   #4, r2
  FFF2542A  F5474A            btst    #7, 4Ah[r4].b
  FFF2542D  211E              bne.b   loc_FFF2544B  ; XREF OUT: 0xFFF2544B:loc_FFF2544B
  FFF2542F  6632              mov.l   #3, r2
  FFF25431  F5464A            btst    #6, 4Ah[r4].b
  FFF25434  2117              bne.b   loc_FFF2544B  ; XREF OUT: 0xFFF2544B:loc_FFF2544B
  FFF25436  FB52ADD50000      mov.l   #byte_D5AD, r5  ; XREF OUT: 0x0000D5AD:byte_D5AD
  FFF2543C  5853              movu.b  [r5], r3
  FFF2543E  F5454A            btst    #5, 4Ah[r4].b
  FFF25441  FCDB52            scgeu.l r5
  FFF25444  6612              mov.l   #1, r2
  FFF25446  4753              cmp     r5, r3
  FFF25448  13                beq.s   loc_FFF2544B  ; XREF OUT: 0xFFF2544B:loc_FFF2544B
  FFF25449  6622              mov.l   #2, r2
loc_FFF2544B:
  ; XREF IN: 0xFFF2542D(Code_Near_Jump), 0xFFF25434(Code_Near_Jump), 0xFFF25448(Code_Near_Jump)
  FFF2544B  FB62F0B10000      mov.l   #byte_B1F0, r6  ; XREF OUT: 0x0000B1F0:byte_B1F0
  FFF25451  59633B            movu.b  3Bh[r6], r3
  FFF25454  6472              and     #7, r2
  FFF25456  75231F            and     #1Fh, r3
  FFF25459  6C52              shll    #5, r2
  FFF2545B  5723              or      r2, r3
  FFF2545D  FB722CB20000      mov.l   #byte_B22C, r7  ; XREF OUT: 0x0000B22C:byte_B22C
  FFF25463  C7633B            mov.b   r3, 3Bh[r6]
  FFF25466  EF71              mov.l   r7, r1
  FFF25468  6653              mov.l   #5, r3
  FFF2546A  754220            mov.l   #20h, r2 ; ' '
  FFF2546D  7F88              sstr.b
  FFF2546F  59653B            movu.b  3Bh[r6], r5
  FFF25472  7625F900          and     #0F9h, r5
  FFF25476  C7653B            mov.b   r5, 3Bh[r6]
  FFF25479  051B5D00          bsr.a   sub_FFF2B194  ; XREF OUT: 0xFFF2B194:sub_FFF2B194
  FFF2547D  FB42BED30000      mov.l   #byte_D3BE, r4  ; XREF OUT: 0x0000D3BE:byte_D3BE
  FFF25483  C301              mov.b   r1, 4+var_4[sp]
  FFF25485  F5474A            btst    #7, 4Ah[r4].b
  FFF25488  2164              bne.b   loc_FFF254EC  ; XREF OUT: 0xFFF254EC:loc_FFF254EC
  FFF2548A  755164            cmp     #64h, r1 ; 'd'
  FFF2548D  2827              bge.b   loc_FFF254B4  ; XREF OUT: 0xFFF254B4:loc_FFF254B4
  FFF2548F  053A55FF          bsr.a   sub_FFF1A9C9  ; XREF OUT: 0xFFF1A9C9:sub_FFF1A9C9
  FFF25493  598401            movu.b  1[r8], r4
  FFF25496  C301              mov.b   r1, 4+var_4[sp]
  FFF25498  714541            add     #41h, r4, r5 ; 'A'
  FFF2549B  C375              mov.b   r5, [r7]
  FFF2549D  6040              sub     #4, sp
  FFF2549F  F80502            mov.w   #2, 8+var_8[sp]
  FFF254A2  717201            add     #1, r7, r2
  FFF254A5  710104            add     #8+var_4, sp, r1
  FFF254A8  6624              mov.l   #2, r4
  FFF254AA  6613              mov.l   #1, r3
  FFF254AC  39D2FB            bsr.w   sub_FFF2507E  ; XREF OUT: 0xFFF2507E:sub_FFF2507E
  FFF254AF  6240              add     #4, sp
  FFF254B1  3F6804            rtsd    #10h, r6-r8
loc_FFF254B4:
  ; XREF IN: 0xFFF2548D(Code_Near_Jump)
  FFF254B4  75516C            cmp     #6Ch, r1 ; 'l'
  FFF254B7  2910              blt.b   loc_FFF254C7  ; XREF OUT: 0xFFF254C7:loc_FFF254C7
  FFF254B9  59643B            movu.b  3Bh[r6], r4
  FFF254BC  7624F900          and     #0F9h, r4
  FFF254C0  7824              bset    #2, r4
  FFF254C2  C7643B            mov.b   r4, 3Bh[r6]
  FFF254C5  2E13              bra.b   loc_FFF254D8  ; XREF OUT: 0xFFF254D8:loc_FFF254D8
loc_FFF254C7:
  ; XREF IN: 0xFFF254B7(Code_Near_Jump)
  FFF254C7  75516A            cmp     #6Ah, r1 ; 'j'
  FFF254CA  290E              blt.b   loc_FFF254D8  ; XREF OUT: 0xFFF254D8:loc_FFF254D8
  FFF254CC  59653B            movu.b  3Bh[r6], r5
  FFF254CF  7625F900          and     #0F9h, r5
  FFF254D3  7815              bset    #1, r5
  FFF254D5  C7653B            mov.b   r5, 3Bh[r6]
loc_FFF254D8:
  ; XREF IN: 0xFFF254C5(Code_Near_Jump), 0xFFF254CA(Code_Near_Jump)
  FFF254D8  71159C            add     #-64h, r1, r5
  FFF254DB  FB429DB6F9FF      mov.l   #unk_FFF9B69D, r4  ; XREF OUT: 0xFFF9B69D:unk_FFF9B69D
  FFF254E1  6C15              shll    #1, r5
  FFF254E3  6217              add     #1, r7
  FFF254E5  4B54              add     r5, r4
  FFF254E7  D047              mov.w   [r4], [r7]
  FFF254E9  3F6804            rtsd    #10h, r6-r8
loc_FFF254EC:
  ; XREF IN: 0xFFF25488(Code_Near_Jump)
  FFF254EC  711596            add     #-6Ah, r1, r5
  FFF254EF  FB22B1B6F9FF      mov.l   #unk_FFF9B6B1, r2  ; XREF OUT: 0xFFF9B6B1:unk_FFF9B6B1
  FFF254F5  6355              mul     #5, r5
  FFF254F7  EF71              mov.l   r7, r1
  FFF254F9  4B52              add     r5, r2
  FFF254FB  6653              mov.l   #5, r3
  FFF254FD  7F8F              smovf
  FFF254FF  3F6804            rtsd    #10h, r6-r8
