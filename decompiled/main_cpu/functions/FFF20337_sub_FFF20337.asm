; ============================================================================
; Function: sub_FFF20337
; Address:  0xFFF20337 - 0xFFF203D9 (size=162 bytes, chunks=1)
; Callees (5):
;   -> 0xFFF5A82B (sub_FFF5A82B) [Code_Near_Call]
;   -> 0xFFF56CD2 (sub_FFF56CD2) [Code_Near_Call]
;   -> 0xFFF4CB27 (sub_FFF4CB27) [Code_Near_Call]
;   -> 0xFFF4CB2B (sub_FFF4CB2B) [Code_Near_Call]
;   -> 0xFFF1EC50 (sub_FFF1EC50) [Code_Near_Call]
; ============================================================================

sub_FFF20337:
  ; XREF IN: 0xFFF7F88C(Data_Offset)
  FFF20337  6E69              pushm   r6-r9
  FFF20339  6607              mov.l   #0, r7
  FFF2033B  05F0A403          bsr.a   sub_FFF5A82B  ; XREF OUT: 0xFFF5A82B:sub_FFF5A82B
  FFF2033F  FB52A8D50000      mov.l   #byte_D5A8, r5  ; XREF OUT: 0x0000D5A8:byte_D5A8
  FFF20345  6619              mov.l   #1, r9
  FFF20347  EF78              mov.l   r7, r8
  FFF20349  EF76              mov.l   r7, r6
  FFF2034B  F456              btst    #6, [r5].b
  FFF2034D  2114              bne.b   loc_FFF20361  ; XREF OUT: 0xFFF20361:loc_FFF20361
  FFF2034F  F457              btst    #7, [r5].b
  FFF20351  FCDB52            scgeu.l r5
  FFF20354  14                beq.s   loc_FFF20358  ; XREF OUT: 0xFFF20358:loc_FFF20358
  FFF20355  6101              cmp     #0, r1
  FFF20357  1A                bne.s   loc_FFF20361  ; XREF OUT: 0xFFF20361:loc_FFF20361
loc_FFF20358:
  ; XREF IN: 0xFFF20354(Code_Near_Jump)
  FFF20358  6617              mov.l   #1, r7
  FFF2035A  6105              cmp     #0, r5
  FFF2035C  1D                bne.s   loc_FFF20361  ; XREF OUT: 0xFFF20361:loc_FFF20361
  FFF2035D  6618              mov.l   #1, r8
  FFF2035F  EF86              mov.l   r8, r6
loc_FFF20361:
  ; XREF IN: 0xFFF2034D(Code_Near_Jump), 0xFFF20357(Code_Near_Jump), 0xFFF2035C(Code_Near_Jump)
  FFF20361  6101              cmp     #0, r1
  FFF20363  2023              beq.b   loc_FFF20386  ; XREF OUT: 0xFFF20386:loc_FFF20386
  FFF20365  6106              cmp     #0, r6
  FFF20367  11                beq.s   loc_FFF20370  ; XREF OUT: 0xFFF20370:loc_FFF20370
  FFF20368  056A6903          bsr.a   sub_FFF56CD2  ; XREF OUT: 0xFFF56CD2:sub_FFF56CD2
  FFF2036C  6649              mov.l   #4, r9
  FFF2036E  2E66              bra.b   loc_FFF203D4  ; XREF OUT: 0xFFF203D4:loc_FFF203D4
loc_FFF20370:
  ; XREF IN: 0xFFF20367(Code_Near_Jump)
  FFF20370  05B7C702          bsr.a   sub_FFF4CB27  ; XREF OUT: 0xFFF4CB27:sub_FFF4CB27
  FFF20374  6101              cmp     #0, r1
  FFF20376  215C              bne.b   loc_FFF203D2  ; XREF OUT: 0xFFF203D2:loc_FFF203D2
  FFF20378  FB22E303F2FF      mov.l   #sub_FFF203E3, r2  ; XREF OUT: 0xFFF203E3:sub_FFF203E3
  FFF2037E  FB120BEDF1FF      mov.l   #sub_FFF1ED0B, r1  ; XREF OUT: 0xFFF1ED0B:sub_FFF1ED0B
  FFF20384  2E31              bra.b   loc_FFF203B5  ; XREF OUT: 0xFFF203B5:loc_FFF203B5
loc_FFF20386:
  ; XREF IN: 0xFFF20363(Code_Near_Jump)
  FFF20386  05A1C702          bsr.a   sub_FFF4CB27  ; XREF OUT: 0xFFF4CB27:sub_FFF4CB27
  FFF2038A  6101              cmp     #0, r1
  FFF2038C  2133              bne.b   loc_FFF203BF  ; XREF OUT: 0xFFF203BF:loc_FFF203BF
  FFF2038E  6107              cmp     #0, r7
  FFF20390  2010              beq.b   loc_FFF203A0  ; XREF OUT: 0xFFF203A0:loc_FFF203A0
  FFF20392  6601              mov.l   #0, r1
  FFF20394  0597C702          bsr.a   sub_FFF4CB2B  ; XREF OUT: 0xFFF4CB2B:sub_FFF4CB2B
  FFF20398  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF2039E  F054              bset    #4, [r5].b
loc_FFF203A0:
  ; XREF IN: 0xFFF20390(Code_Near_Jump)
  FFF203A0  FB120BEDF1FF      mov.l   #sub_FFF1ED0B, r1  ; XREF OUT: 0xFFF1ED0B:sub_FFF1ED0B
  FFF203A6  6108              cmp     #0, r8
  FFF203A8  17                beq.s   loc_FFF203AF  ; XREF OUT: 0xFFF203AF:loc_FFF203AF
  FFF203A9  FB12D903F2FF      mov.l   #sub_FFF203D9, r1  ; XREF OUT: 0xFFF203D9:sub_FFF203D9
loc_FFF203AF:
  ; XREF IN: 0xFFF203A8(Code_Near_Jump)
  FFF203AF  FB22E303F2FF      mov.l   #sub_FFF203E3, r2  ; XREF OUT: 0xFFF203E3:sub_FFF203E3
loc_FFF203B5:
  ; XREF IN: 0xFFF20384(Code_Near_Jump)
  FFF203B5  6604              mov.l   #0, r4
  FFF203B7  7543C8            mov.l   #-38h, r3
  FFF203BA  3996E8            bsr.w   sub_FFF1EC50  ; XREF OUT: 0xFFF1EC50:sub_FFF1EC50
  FFF203BD  2E17              bra.b   loc_FFF203D4  ; XREF OUT: 0xFFF203D4:loc_FFF203D4
loc_FFF203BF:
  ; XREF IN: 0xFFF2038C(Code_Near_Jump)
  FFF203BF  6107              cmp     #0, r7
  FFF203C1  2011              beq.b   loc_FFF203D2  ; XREF OUT: 0xFFF203D2:loc_FFF203D2
  FFF203C3  6601              mov.l   #0, r1
  FFF203C5  0566C702          bsr.a   sub_FFF4CB2B  ; XREF OUT: 0xFFF4CB2B:sub_FFF4CB2B
  FFF203C9  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF203CF  F054              bset    #4, [r5].b
  FFF203D1  0B                bra.s   loc_FFF203D4  ; XREF OUT: 0xFFF203D4:loc_FFF203D4
loc_FFF203D2:
  ; XREF IN: 0xFFF20376(Code_Near_Jump), 0xFFF203C1(Code_Near_Jump)
  FFF203D2  6629              mov.l   #2, r9
loc_FFF203D4:
  ; XREF IN: 0xFFF2036E(Code_Near_Jump), 0xFFF203BD(Code_Near_Jump), 0xFFF203D1(Code_Near_Jump)
  FFF203D4  EF91              mov.l   r9, r1
  FFF203D6  3F6904            rtsd    #10h, r6-r9
