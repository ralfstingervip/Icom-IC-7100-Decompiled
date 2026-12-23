; ============================================================================
; Function: sub_FFF22CAB
; Address:  0xFFF22CAB - 0xFFF22CEA (size=63 bytes, chunks=1)
; Callees (2):
;   -> 0xFFF6B3C0 (sub_FFF6B3C0) [Code_Near_Call]
;   -> 0xFFF1EC50 (sub_FFF1EC50) [Code_Near_Call]
; ============================================================================

sub_FFF22CAB:
  ; XREF IN: 0xFFF7F5C4(Data_Offset)
  FFF22CAB  7EA6              push.l  r6
  FFF22CAD  FB42B3C20000      mov.l   #byte_C2B3, r4  ; XREF OUT: 0x0000C2B3:byte_C2B3
  FFF22CB3  594521            movu.b  21h[r4], r5
  FFF22CB6  6105              cmp     #0, r5
  FFF22CB8  201B              beq.b   loc_FFF22CD3  ; XREF OUT: 0xFFF22CD3:loc_FFF22CD3
  FFF22CBA  66E1              mov.l   #0Eh, r1
  FFF22CBC  05048704          bsr.a   sub_FFF6B3C0  ; XREF OUT: 0xFFF6B3C0:sub_FFF6B3C0
  FFF22CC0  FB22EA2CF2FF      mov.l   #sub_FFF22CEA, r2  ; XREF OUT: 0xFFF22CEA:sub_FFF22CEA
  FFF22CC6  6101              cmp     #0, r1
  FFF22CC8  2011              beq.b   loc_FFF22CD9  ; XREF OUT: 0xFFF22CD9:loc_FFF22CD9
  FFF22CCA  FB22FC2CF2FF      mov.l   #sub_FFF22CFC, r2  ; XREF OUT: 0xFFF22CFC:sub_FFF22CFC
  FFF22CD0  6626              mov.l   #2, r6
  FFF22CD2  09                bra.s   loc_FFF22CDB  ; XREF OUT: 0xFFF22CDB:loc_FFF22CDB
loc_FFF22CD3:
  ; XREF IN: 0xFFF22CB8(Code_Near_Jump)
  FFF22CD3  FB22F32CF2FF      mov.l   #sub_FFF22CF3, r2  ; XREF OUT: 0xFFF22CF3:sub_FFF22CF3
loc_FFF22CD9:
  ; XREF IN: 0xFFF22CC8(Code_Near_Jump)
  FFF22CD9  6616              mov.l   #1, r6
loc_FFF22CDB:
  ; XREF IN: 0xFFF22CD2(Code_Near_Jump)
  FFF22CDB  6604              mov.l   #0, r4
  FFF22CDD  754325            mov.l   #25h, r3 ; '%'
  FFF22CE0  EF21              mov.l   r2, r1
  FFF22CE2  396EBF            bsr.w   sub_FFF1EC50  ; XREF OUT: 0xFFF1EC50:sub_FFF1EC50
  FFF22CE5  EF61              mov.l   r6, r1
  FFF22CE7  3F6601            rtsd    #4, r6-r6
