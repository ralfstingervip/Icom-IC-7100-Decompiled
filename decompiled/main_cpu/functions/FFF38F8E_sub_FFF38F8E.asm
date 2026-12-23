; ============================================================================
; Function: sub_FFF38F8E
; Address:  0xFFF38F8E - 0xFFF38FFA (size=108 bytes, chunks=1)
; Callees (4):
;   -> 0xFFF373DE (sub_FFF373DE) [Code_Near_Call]
;   -> 0xFFF659E5 (sub_FFF659E5) [Code_Near_Call]
;   -> 0xFFF10FAE (sub_FFF10FAE) [Code_Near_Jump]
;   -> 0xFFF10F6D (sub_FFF10F6D) [Code_Near_Jump]
; ============================================================================

sub_FFF38F8E:
  ; XREF IN: 0xFFF38FFE(Data_Offset)
  FFF38F8E  3950E4            bsr.w   sub_FFF373DE  ; XREF OUT: 0xFFF373DE:sub_FFF373DE
  FFF38F91  0554CA02          bsr.a   sub_FFF659E5  ; XREF OUT: 0xFFF659E5:sub_FFF659E5
  FFF38F95  6101              cmp     #0, r1
  FFF38F97  12                beq.s   loc_FFF38FA1  ; XREF OUT: 0xFFF38FA1:loc_FFF38FA1
  FFF38F98  6603              mov.l   #0, r3
  FFF38F9A  6612              mov.l   #1, r2
  FFF38F9C  75413E            mov.l   #3Eh, r1 ; '>'
  FFF38F9F  2E45              bra.b   loc_FFF38FE4  ; XREF OUT: 0xFFF38FE4:loc_FFF38FE4
loc_FFF38FA1:
  ; XREF IN: 0xFFF38F97(Code_Near_Jump)
  FFF38FA1  FB42CFC00000      mov.l   #byte_C0CF, r4  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF38FA7  B94D              movu.w  0Ah[r4], r5
  FFF38FA9  755534            cmp     #34h, r5 ; '4'
  FFF38FAC  2111              bne.b   loc_FFF38FBD  ; XREF OUT: 0xFFF38FBD:loc_FFF38FBD
  FFF38FAE  6603              mov.l   #0, r3
  FFF38FB0  EF34              mov.l   r3, r4
  FFF38FB2  FB22378FF3FF      mov.l   #sub_FFF38F37, r2  ; XREF OUT: 0xFFF38F37:sub_FFF38F37
  FFF38FB8  754118            mov.l   #18h, r1
  FFF38FBB  2E3A              bra.b   loc_FFF38FF5  ; XREF OUT: 0xFFF38FF5:loc_FFF38FF5
loc_FFF38FBD:
  ; XREF IN: 0xFFF38FAC(Code_Near_Jump)
  FFF38FBD  755535            cmp     #35h, r5 ; '5'
  FFF38FC0  2028              beq.b   loc_FFF38FE8  ; XREF OUT: 0xFFF38FE8:loc_FFF38FE8
  FFF38FC2  755572            cmp     #72h, r5 ; 'r'
  FFF38FC5  2023              beq.b   loc_FFF38FE8  ; XREF OUT: 0xFFF38FE8:loc_FFF38FE8
  FFF38FC7  755573            cmp     #73h, r5 ; 's'
  FFF38FCA  201E              beq.b   loc_FFF38FE8  ; XREF OUT: 0xFFF38FE8:loc_FFF38FE8
  FFF38FCC  755536            cmp     #36h, r5 ; '6'
  FFF38FCF  212A              bne.b   loc_FFF38FF9  ; XREF OUT: 0xFFF38FF9:loc_FFF38FF9
  FFF38FD1  FB42B81A0000      mov.l   #byte_1AB8, r4  ; XREF OUT: 0x00001AB8:byte_1AB8
  FFF38FD7  B04D              movu.b  1[r4], r5
  FFF38FD9  6115              cmp     #1, r5
  FFF38FDB  210D              bne.b   loc_FFF38FE8  ; XREF OUT: 0xFFF38FE8:loc_FFF38FE8
  FFF38FDD  6603              mov.l   #0, r3
  FFF38FDF  6612              mov.l   #1, r2
  FFF38FE1  75412F            mov.l   #2Fh, r1 ; '/'
loc_FFF38FE4:
  ; XREF IN: 0xFFF38F9F(Code_Near_Jump)
  FFF38FE4  04CA7FFD          bra.a   sub_FFF10FAE  ; XREF OUT: 0xFFF10FAE:sub_FFF10FAE
loc_FFF38FE8:
  ; XREF IN: 0xFFF38FC0(Code_Near_Jump), 0xFFF38FC5(Code_Near_Jump), 0xFFF38FCA(Code_Near_Jump), 0xFFF38FDB(Code_Near_Jump)
  FFF38FE8  6603              mov.l   #0, r3
  FFF38FEA  EF34              mov.l   r3, r4
  FFF38FEC  FB22578FF3FF      mov.l   #sub_FFF38F57, r2  ; XREF OUT: 0xFFF38F57:sub_FFF38F57
  FFF38FF2  754116            mov.l   #16h, r1
loc_FFF38FF5:
  ; XREF IN: 0xFFF38FBB(Code_Near_Jump)
  FFF38FF5  04787FFD          bra.a   sub_FFF10F6D  ; XREF OUT: 0xFFF10F6D:sub_FFF10F6D
loc_FFF38FF9:
  ; XREF IN: 0xFFF38FCF(Code_Near_Jump)
  FFF38FF9  02                rts
