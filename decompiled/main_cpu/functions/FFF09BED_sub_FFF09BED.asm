; ============================================================================
; Function: sub_FFF09BED
; Address:  0xFFF09BED - 0xFFF09C29 (size=60 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF7B5FB (sub_FFF7B5FB) [Code_Near_Call]
; Strings referenced (1):
;   0xFFF98169: 'SX-3393 DV CheckSX-3393 Adjust'
; ============================================================================

sub_FFF09BED:
  ; XREF IN: 0xFFF7DB84(Data_Offset)
  FFF09BED  7EA6              push.l  r6
  FFF09BEF  FB226981F9FF      mov.l   #aSx3393DvChecks, r2; "SX-3393 DV CheckSX-3393 Adjust"  ; XREF OUT: 0xFFF98169:aSx3393DvChecks
  FFF09BF5  FB12C6890000      mov.l   #byte_89C6, r1  ; XREF OUT: 0x000089C6:byte_89C6
  FFF09BFB  754310            mov.l   #10h, r3
  FFF09BFE  05FD1907          bsr.a   sub_FFF7B5FB  ; XREF OUT: 0xFFF7B5FB:sub_FFF7B5FB
  FFF09C02  6626              mov.l   #2, r6
  FFF09C04  6101              cmp     #0, r1
  FFF09C06  211E              bne.b   loc_FFF09C24  ; XREF OUT: 0xFFF09C24:loc_FFF09C24
  FFF09C08  FB32F5AA0000      mov.l   #byte_AAF5, r3  ; XREF OUT: 0x0000AAF5:byte_AAF5
  FFF09C0E  5835              movu.b  [r3], r5
  FFF09C10  6105              cmp     #0, r5
  FFF09C12  2112              bne.b   loc_FFF09C24  ; XREF OUT: 0xFFF09C24:loc_FFF09C24
  FFF09C14  FB42DFE90000      mov.l   #byte_E9DF, r4  ; XREF OUT: 0x0000E9DF:byte_E9DF
  FFF09C1A  5845              movu.b  [r4], r5
  FFF09C1C  6105              cmp     #0, r5
  FFF09C1E  16                beq.s   loc_FFF09C24  ; XREF OUT: 0xFFF09C24:loc_FFF09C24
  FFF09C1F  F83401            mov.b   #1, [r3]
  FFF09C22  6606              mov.l   #0, r6
loc_FFF09C24:
  ; XREF IN: 0xFFF09C06(Code_Near_Jump), 0xFFF09C12(Code_Near_Jump), 0xFFF09C1E(Code_Near_Jump)
  FFF09C24  EF61              mov.l   r6, r1
  FFF09C26  3F6601            rtsd    #4, r6-r6
