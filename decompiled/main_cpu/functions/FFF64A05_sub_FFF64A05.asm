; ============================================================================
; Function: sub_FFF64A05
; Address:  0xFFF64A05 - 0xFFF64AAD (size=168 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF1BE89 (sub_FFF1B9B1) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF64ADB (sub_FFF64ADB) [Code_Near_Call]
;   -> 0xFFF64AAD (sub_FFF64AAD) [Code_Near_Call]
; ============================================================================

sub_FFF64A05:
  ; XREF IN: 0xFFF1BE89(Code_Near_Call)
  FFF64A05  6605              mov.l   #0, r5
  FFF64A07  FB42A9160100      mov.l   #byte_116A9, r4  ; XREF OUT: 0x000116A9:byte_116A9
  FFF64A0D  C345              mov.b   r5, [r4]
  FFF64A0F  FB42AA160100      mov.l   #byte_116AA, r4  ; XREF OUT: 0x000116AA:byte_116AA
  FFF64A15  C345              mov.b   r5, [r4]
  FFF64A17  FB420B1A0100      mov.l   #byte_11A0B, r4  ; XREF OUT: 0x00011A0B:byte_11A0B
  FFF64A1D  C345              mov.b   r5, [r4]
  FFF64A1F  FB420C1A0100      mov.l   #byte_11A0C, r4  ; XREF OUT: 0x00011A0C:byte_11A0C
  FFF64A25  C345              mov.b   r5, [r4]
  FFF64A27  FB42B6CB0107      mov.l   #701CBB6h, r4
  FFF64A2D  E345              mov.l   r5, [r4]
  FFF64A2F  FB4226EE0307      mov.l   #703EE26h, r4
  FFF64A35  E345              mov.l   r5, [r4]
  FFF64A37  8145              mov.b   r5, 4[r4]
  FFF64A39  FB56FF            mov.l   #-1, r5
  FFF64A3C  FB4208180000      mov.l   #byte_1808, r4  ; XREF OUT: 0x00001808:byte_1808
  FFF64A42  E345              mov.l   r5, [r4]
  FFF64A44  FB420C180000      mov.l   #byte_180C, r4  ; XREF OUT: 0x0000180C:byte_180C
  FFF64A4A  E345              mov.l   r5, [r4]
  FFF64A4C  6601              mov.l   #0, r1
  FFF64A4E  FB4230190000      mov.l   #byte_1930, r4  ; XREF OUT: 0x00001930:byte_1930
  FFF64A54  E341              mov.l   r1, [r4]
  FFF64A56  398500            bsr.w   sub_FFF64ADB  ; XREF OUT: 0xFFF64ADB:sub_FFF64ADB
  FFF64A59  6601              mov.l   #0, r1
  FFF64A5B  395200            bsr.w   sub_FFF64AAD  ; XREF OUT: 0xFFF64AAD:sub_FFF64AAD
  FFF64A5E  6631              mov.l   #3, r1
  FFF64A60  397B00            bsr.w   sub_FFF64ADB  ; XREF OUT: 0xFFF64ADB:sub_FFF64ADB
  FFF64A63  6631              mov.l   #3, r1
  FFF64A65  394800            bsr.w   sub_FFF64AAD  ; XREF OUT: 0xFFF64AAD:sub_FFF64AAD
  FFF64A68  6605              mov.l   #0, r5
  FFF64A6A  FB4210180000      mov.l   #byte_1810, r4  ; XREF OUT: 0x00001810:byte_1810
  FFF64A70  E345              mov.l   r5, [r4]
  FFF64A72  FB422C190000      mov.l   #byte_192C, r4  ; XREF OUT: 0x0000192C:byte_192C
  FFF64A78  E345              mov.l   r5, [r4]
  FFF64A7A  FB420D1A0100      mov.l   #byte_11A0D, r4  ; XREF OUT: 0x00011A0D:byte_11A0D
  FFF64A80  C345              mov.b   r5, [r4]
  FFF64A82  FB42A7160100      mov.l   #byte_116A7, r4  ; XREF OUT: 0x000116A7:byte_116A7
  FFF64A88  C345              mov.b   r5, [r4]
  FFF64A8A  FB42A8160100      mov.l   #byte_116A8, r4  ; XREF OUT: 0x000116A8:byte_116A8
  FFF64A90  C345              mov.b   r5, [r4]
  FFF64A92  FB4286180100      mov.l   #byte_11886, r4  ; XREF OUT: 0x00011886:byte_11886
  FFF64A98  C345              mov.b   r5, [r4]
  FFF64A9A  FB52A8170000      mov.l   #byte_17A8, r5  ; XREF OUT: 0x000017A8:byte_17A8
  FFF64AA0  6644              mov.l   #4, r4
loc_FFF64AA2:
  ; XREF IN: 0xFFF64AAA(Code_Near_Jump)
  FFF64AA2  F85400            mov.b   #0, [r5]
  FFF64AA5  715518            add     #18h, r5, r5
  FFF64AA8  6014              sub     #1, r4
  FFF64AAA  21F8              bne.b   loc_FFF64AA2  ; XREF OUT: 0xFFF64AA2:loc_FFF64AA2
  FFF64AAC  02                rts
