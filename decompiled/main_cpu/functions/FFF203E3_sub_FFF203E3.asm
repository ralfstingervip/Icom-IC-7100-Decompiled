; ============================================================================
; Function: sub_FFF203E3
; Address:  0xFFF203E3 - 0xFFF203EA (size=207 bytes, chunks=2)
; Callees (1):
;   -> 0xFFF1F84C (sub_FFF239AC) [Code_Near_Jump]
; ============================================================================

; --- Chunk 0xFFF203E3..0xFFF203EA ---
sub_FFF203E3:
  ; XREF IN: 0xFFF20378(Data_Offset), 0xFFF203AF(Data_Offset)
  FFF203E3  6602              mov.l   #0, r2
  FFF203E5  EF21              mov.l   r2, r1
  FFF203E7  3865F4            bra.w   loc_FFF1F84C  ; XREF OUT: 0xFFF1F84C:loc_FFF1F84C
; --- Chunk 0xFFF1F84C..0xFFF1F914 ---
loc_FFF1F84C:
  ; XREF IN: 0xFFF1F9AB(Code_Near_Jump), 0xFFF1F9C9(Code_Near_Jump), 0xFFF1FA80(Code_Near_Jump), 0xFFF1FB30(Code_Near_Jump), 0xFFF1FB9D(Code_Near_Jump), 0xFFF1FC43(Code_Near_Jump), 0xFFF1FC61(Code_Near_Jump), 0xFFF1FD6F(Code_Near_Jump), ... (+7)
  FFF1F84C  6E6C              pushm   r6-r12
  FFF1F84E  FB52CFC00000      mov.l   #byte_C0CF, r5  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF1F854  5B1A              movu.b  r1, r10
  FFF1F856  5B29              movu.b  r2, r9
  FFF1F858  FBC220340000      mov.l   #byte_3420, r12  ; XREF OUT: 0x00003420:byte_3420
  FFF1F85E  FB2222340000      mov.l   #byte_3422, r2  ; XREF OUT: 0x00003422:byte_3422
  FFF1F864  B959              movu.w  0Ah[r5], r1
  FFF1F866  5CC6              movu.w  [r12], r6
  FFF1F868  5C27              movu.w  [r2], r7
  FFF1F86A  05BBC501          bsr.a   sub_FFF3BE25  ; XREF OUT: 0xFFF3BE25:sub_FFF3BE25
  FFF1F86E  6628              mov.l   #2, r8
  FFF1F870  6A26              shar    #2, r6
  FFF1F872  6A27              shar    #2, r7
  FFF1F874  EF1B              mov.l   r1, r11
  FFF1F876  610A              cmp     #0, r10
  FFF1F878  200E              beq.b   loc_FFF1F886  ; XREF OUT: 0xFFF1F886:loc_FFF1F886
  FFF1F87A  610B              cmp     #0, r11
  FFF1F87C  12                beq.s   loc_FFF1F886  ; XREF OUT: 0xFFF1F886:loc_FFF1F886
  FFF1F87D  5F64              movu.w  r6, r4
  FFF1F87F  5F75              movu.w  r7, r5
  FFF1F881  4754              cmp     r5, r4
  FFF1F883  3B8C00            bne.w   loc_FFF1F90F  ; XREF OUT: 0xFFF1F90F:loc_FFF1F90F
loc_FFF1F886:
  ; XREF IN: 0xFFF1F878(Code_Near_Jump), 0xFFF1F87C(Code_Near_Jump)
  FFF1F886  5CC6              movu.w  [r12], r6
  FFF1F888  610A              cmp     #0, r10
  FFF1F88A  2133              bne.b   loc_FFF1F8BD  ; XREF OUT: 0xFFF1F8BD:loc_FFF1F8BD
  FFF1F88C  6129              cmp     #2, r9
  FFF1F88E  202F              beq.b   loc_FFF1F8BD  ; XREF OUT: 0xFFF1F8BD:loc_FFF1F8BD
  FFF1F890  FB32A8360000      mov.l   #byte_36A8, r3  ; XREF OUT: 0x000036A8:byte_36A8
  FFF1F896  B13D              movu.b  5[r3], r5
  FFF1F898  7555FF            cmp     #-1, r5
  FFF1F89B  2010              beq.b   loc_FFF1F8AB  ; XREF OUT: 0xFFF1F8AB:loc_FFF1F8AB
  FFF1F89D  FB32FBAA0000      mov.l   #byte_AAFB, r3  ; XREF OUT: 0x0000AAFB:byte_AAFB
  FFF1F8A3  5831              movu.b  [r3], r1
  FFF1F8A5  053AC900          bsr.a   sub_FFF2C1DF  ; XREF OUT: 0xFFF2C1DF:sub_FFF2C1DF
  FFF1F8A9  2E14              bra.b   loc_FFF1F8BD  ; XREF OUT: 0xFFF1F8BD:loc_FFF1F8BD
loc_FFF1F8AB:
  ; XREF IN: 0xFFF1F89B(Code_Near_Jump)
  FFF1F8AB  FB2222340000      mov.l   #byte_3422, r2  ; XREF OUT: 0x00003422:byte_3422
  FFF1F8B1  5C25              movu.w  [r2], r5
  FFF1F8B3  FB32FBAA0000      mov.l   #byte_AAFB, r3  ; XREF OUT: 0x0000AAFB:byte_AAFB
  FFF1F8B9  4835              add     [r3], r5
  FFF1F8BB  D3C5              mov.w   r5, [r12]
loc_FFF1F8BD:
  ; XREF IN: 0xFFF1F88A(Code_Near_Jump), 0xFFF1F88E(Code_Near_Jump), 0xFFF1F8A9(Code_Near_Jump)
  FFF1F8BD  05D77801          bsr.a   sub_FFF37194  ; XREF OUT: 0xFFF37194:sub_FFF37194
  FFF1F8C1  6101              cmp     #0, r1
  FFF1F8C3  16                beq.s   loc_FFF1F8C9  ; XREF OUT: 0xFFF1F8C9:loc_FFF1F8C9
  FFF1F8C4  7551FF            cmp     #-1, r1
  FFF1F8C7  16                beq.s   loc_FFF1F8CD  ; XREF OUT: 0xFFF1F8CD:loc_FFF1F8CD
  FFF1F8C8  09                bra.s   loc_FFF1F8D1  ; XREF OUT: 0xFFF1F8D1:loc_FFF1F8D1
loc_FFF1F8C9:
  ; XREF IN: 0xFFF1F8C3(Code_Near_Jump)
  FFF1F8C9  6628              mov.l   #2, r8
  FFF1F8CB  2E26              bra.b   loc_FFF1F8F1  ; XREF OUT: 0xFFF1F8F1:loc_FFF1F8F1
loc_FFF1F8CD:
  ; XREF IN: 0xFFF1F8C7(Code_Near_Jump)
  FFF1F8CD  6608              mov.l   #0, r8
  FFF1F8CF  2E22              bra.b   loc_FFF1F8F1  ; XREF OUT: 0xFFF1F8F1:loc_FFF1F8F1
loc_FFF1F8D1:
  ; XREF IN: 0xFFF1F8C8(Code_Near_Jump)
  FFF1F8D1  FB2EFFFF00        mov.l   #byte_FFFF, r2  ; XREF OUT: 0x0000FFFF:byte_FFFF
  FFF1F8D6  6119              cmp     #1, r9
  FFF1F8D8  1B                bne.s   loc_FFF1F8DB  ; XREF OUT: 0xFFF1F8DB:loc_FFF1F8DB
  FFF1F8D9  EF62              mov.l   r6, r2
loc_FFF1F8DB:
  ; XREF IN: 0xFFF1F8D8(Code_Near_Jump)
  FFF1F8DB  5F22              movu.w  r2, r2
  FFF1F8DD  05CB7901          bsr.a   sub_FFF372A8  ; XREF OUT: 0xFFF372A8:sub_FFF372A8
  FFF1F8E1  05EC7501          bsr.a   sub_FFF36ECD  ; XREF OUT: 0xFFF36ECD:sub_FFF36ECD
  FFF1F8E5  6101              cmp     #0, r1
  FFF1F8E7  12                beq.s   loc_FFF1F8F1  ; XREF OUT: 0xFFF1F8F1:loc_FFF1F8F1
  FFF1F8E8  6645              mov.l   #4, r5
  FFF1F8EA  610A              cmp     #0, r10
  FFF1F8EC  13                beq.s   loc_FFF1F8EF  ; XREF OUT: 0xFFF1F8EF:loc_FFF1F8EF
  FFF1F8ED  6615              mov.l   #1, r5
loc_FFF1F8EF:
  ; XREF IN: 0xFFF1F8EC(Code_Near_Jump)
  FFF1F8EF  EF58              mov.l   r5, r8
loc_FFF1F8F1:
  ; XREF IN: 0xFFF1F8CB(Code_Near_Jump), 0xFFF1F8CF(Code_Near_Jump), 0xFFF1F8E7(Code_Near_Jump)
  FFF1F8F1  05DC7501          bsr.a   sub_FFF36ECD  ; XREF OUT: 0xFFF36ECD:sub_FFF36ECD
  FFF1F8F5  6101              cmp     #0, r1
  FFF1F8F7  2118              bne.b   loc_FFF1F90F  ; XREF OUT: 0xFFF1F90F:loc_FFF1F90F
  FFF1F8F9  610B              cmp     #0, r11
  FFF1F8FB  2014              beq.b   loc_FFF1F90F  ; XREF OUT: 0xFFF1F90F:loc_FFF1F90F
  FFF1F8FD  FB32A8360000      mov.l   #byte_36A8, r3  ; XREF OUT: 0x000036A8:byte_36A8
  FFF1F903  B13D              movu.b  5[r3], r5
  FFF1F905  D3C6              mov.w   r6, [r12]
  FFF1F907  7555FF            cmp     #-1, r5
  FFF1F90A  15                beq.s   loc_FFF1F90F  ; XREF OUT: 0xFFF1F90F:loc_FFF1F90F
  FFF1F90B  05FDBE00          bsr.a   sub_FFF2B808  ; XREF OUT: 0xFFF2B808:sub_FFF2B808
loc_FFF1F90F:
  ; XREF IN: 0xFFF1F883(Code_Near_Jump), 0xFFF1F8F7(Code_Near_Jump), 0xFFF1F8FB(Code_Near_Jump), 0xFFF1F90A(Code_Near_Jump)
  FFF1F90F  5B81              movu.b  r8, r1
  FFF1F911  3F6C07            rtsd    #1Ch, r6-r12
